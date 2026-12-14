package com.doubao.usbprobe;

import android.app.Activity;
import android.app.PendingIntent;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.hardware.usb.UsbConstants;
import android.hardware.usb.UsbDevice;
import android.hardware.usb.UsbDeviceConnection;
import android.hardware.usb.UsbEndpoint;
import android.hardware.usb.UsbInterface;
import android.hardware.usb.UsbManager;
import android.os.Bundle;
import android.util.Log;
import android.widget.Toast;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileWriter;
import java.net.DatagramPacket;
import java.net.DatagramSocket;
import java.net.InetAddress;
import java.util.ArrayList;

public class MainActivity extends Activity {
    private static final String TAG = "UsbProbe";
    private static final String ACT = "com.doubao.usbprobe.USB_PERMISSION";
    private static final int SILENCE_RMS = 350;
    private static final int SPEECH_RMS = 700;
    private static final int MIN_SPEECH_FRAMES = 12;
    private static final int SILENCE_LIMIT = 60;

    private UsbManager um;
    private UsbDevice dev;
    private FileWriter logFile;

    private final ArrayList<short[]> audioBuf = new ArrayList<short[]>();
    private final G7221Decoder liveDec = new G7221Decoder();
    private int silenceFrames = 0;
    private int spokeFrames = 0;
    private String lastHdr = "";
    private DatagramSocket liveSock;
    private InetAddress loopAddr;
    private int liveSent = 0;
    private boolean warmed = false;
    private long keyDownAt = 0;
    private long lastDur = 0;

    /** Realtime session: arm the ASR pipe on key-down so the panel appears before speaking.
     *  Set RT_MODE to false to fall back to the old "buffer whole take, push after release". */
    private static final boolean RT_MODE = true;
    private volatile boolean rtArmed = false;
    private volatile boolean rtClosed = true;
    private volatile boolean rtAsrStarted = false;

    /** Idle auto-shutdown: 3.5 hours without any key press, with a cancel window. */
    private static final long IDLE_LIMIT_MS = 210L * 60L * 1000L;    // 3h30m idle -> power off
    private static final long CANCEL_WINDOW_MS = 30L * 1000L;       // 30s to press any key
    private volatile long lastInputAt = android.os.SystemClock.elapsedRealtime();
    private volatile boolean shutdownPending = false;

    public static class PermReceiver extends BroadcastReceiver {
        private final MainActivity host;
        public PermReceiver(MainActivity a) { this.host = a; }
        @Override public void onReceive(Context c, Intent i) {
            if (ACT.equals(i.getAction())) {
                boolean ok = i.getBooleanExtra(UsbManager.EXTRA_PERMISSION_GRANTED, false);
                host.log("permission granted=" + ok);
                if (ok) {
                    host.startProbe();
                    new android.os.Handler(host.getMainLooper()).postDelayed(new ToBack(host), 120);
                }
                // 授权期间直播 App 被让出过前台，这里负责把它拉回来，避免用户停在桌面
                host.restorePlayer();
            }
        }
    }

    public static class ProbeRunner implements Runnable {
        private final MainActivity host;
        public ProbeRunner(MainActivity a) { this.host = a; }
        @Override public void run() { host.probe(); }
    }

    public static class RecogRunner implements Runnable {
        private final MainActivity host;
        private final ArrayList<short[]> frames;
        public RecogRunner(MainActivity a, ArrayList<short[]> f) { this.host = a; this.frames = f; }
        @Override public void run() { host.runRecognition(frames); }
    }

    public static class SuCheck implements Runnable {
        private final MainActivity host;
        public SuCheck(MainActivity a) { this.host = a; }
        @Override public void run() {
            try {
                Process p = Runtime.getRuntime().exec(new String[] { "su", "-c", "id" });
                java.io.BufferedReader r = new java.io.BufferedReader(new java.io.InputStreamReader(p.getInputStream()));
                String line = r.readLine();
                host.log("SUCHECK " + line);
            } catch (Throwable t) {
                host.log("SUCHECK err " + t);
            }
        }
    }

    /** Root-assisted auto-confirm of the system USB permission dialog (tick "always" + OK). */
    public static class AutoUsbGrant implements Runnable {
        private final MainActivity host;
        public AutoUsbGrant(MainActivity a) { this.host = a; }
        @Override public void run() {
            for (int i = 0; i < 30; i++) {
                try { Thread.sleep(700); } catch (Exception ignored) { }
                host.suCmdOut("uiautomator dump /data/local/tmp/ui_auto.xml");
                String dump = host.suCmdOut("cat /data/local/tmp/ui_auto.xml");
                if (dump == null || dump.length() < 100) continue;
                if (dump.indexOf("访问该USB设备") < 0 && dump.indexOf("alwaysUse") < 0) continue;
                int[] chk = boundsOf(dump, "android:id/alwaysUse");
                int[] ok = boundsOf(dump, "android:id/button1");
                if (ok == null) continue;
                if (chk != null) {
                    host.suCmdOut("input tap " + ((chk[0] + chk[2]) / 2) + " " + ((chk[1] + chk[3]) / 2));
                    try { Thread.sleep(350); } catch (Exception ignored) { }
                }
                host.suCmdOut("input tap " + ((ok[0] + ok[2]) / 2) + " " + ((ok[1] + ok[3]) / 2));
                host.log("AUTOUSB tapped ok (try " + i + ")");
                return;
            }
            host.log("AUTOUSB dialog not seen");
            host.restorePlayer();
        }
        private static int[] boundsOf(String xml, String id) {
            int p = xml.indexOf("resource-id=\"" + id + "\"");
            if (p < 0) return null;
            java.util.regex.Matcher m = java.util.regex.Pattern
                    .compile("\\[(\\d+),(\\d+)\\]\\[(\\d+),(\\d+)\\]")
                    .matcher(xml.substring(p));
            if (!m.find()) return null;
            return new int[] { Integer.parseInt(m.group(1)), Integer.parseInt(m.group(2)),
                               Integer.parseInt(m.group(3)), Integer.parseInt(m.group(4)) };
        }
    }

    public static class ToastShow implements Runnable {
        private final MainActivity host;
        private final String msg;
        public ToastShow(MainActivity a, String m) { this.host = a; this.msg = m; }
        @Override public void run() {
            try { Toast.makeText(host, msg, Toast.LENGTH_LONG).show(); } catch (Throwable ignored) { }
        }
    }

    /** Any physical key press (via root read of the remote's input node) counts as activity. */
    public static class InputWatcher implements Runnable {
        private final MainActivity host;
        public InputWatcher(MainActivity a) { this.host = a; }
        @Override public void run() {
            while (true) {
                try {
                    Process p = Runtime.getRuntime().exec(new String[] { "su", "-c", "getevent -q /dev/input/event4" });
                    java.io.InputStream is = p.getInputStream();
                    byte[] buf = new byte[128];
                    int n;
                    while ((n = is.read(buf)) >= 0) {
                        if (n > 0) host.lastInputAt = android.os.SystemClock.elapsedRealtime();
                    }
                    p.waitFor();
                } catch (Throwable ignored) { }
                try { Thread.sleep(8000); } catch (Exception ignored) { }
            }
        }
    }

    public static class IdleWatch implements Runnable {
        private final MainActivity host;
        public IdleWatch(MainActivity a) { this.host = a; }
        @Override public void run() {
            while (true) {
                try { Thread.sleep(60000); } catch (Exception ignored) { }
                long idle = android.os.SystemClock.elapsedRealtime() - host.lastInputAt;
                if (idle >= IDLE_LIMIT_MS && !host.shutdownPending) {
                    host.shutdownPending = true;
                    host.log("IDLE " + (idle / 60000) + "min -> countdown");
                    host.toast("" + (IDLE_LIMIT_MS / 60000) + "分钟无操作，30秒后自动关机，按遥控任意键取消");
                    new Thread(new Countdown(host, android.os.SystemClock.elapsedRealtime())).start();
                }
            }
        }
    }

    public static class Countdown implements Runnable {
        private final MainActivity host;
        private final long startedAt;
        public Countdown(MainActivity a, long t) { this.host = a; this.startedAt = t; }
        @Override public void run() {
            try { Thread.sleep(CANCEL_WINDOW_MS); } catch (Exception ignored) { }
            if (host.lastInputAt > startedAt) {
                host.shutdownPending = false;
                host.log("IDLE cancelled by key press");
                host.toast("已取消自动关机");
                return;
            }
            host.log("IDLE -> power off");
            host.doShutdown();
        }
    }

    public static class ToBack implements Runnable {
        private final MainActivity host;
        public ToBack(MainActivity a) { this.host = a; }
        @Override public void run() { host.moveTaskToBack(true); }
    }

    public static class DelayedAsr implements Runnable {
        private final MainActivity host;
        public DelayedAsr(MainActivity a) { this.host = a; }
        @Override public void run() {
            try { Thread.sleep(600); } catch (Exception ignored) { }
            host.startAsr();
        }
    }

    /** Realtime arm: bring AIMic up first, then start ASR — panel appears while the user is still speaking. */
    public static class RtArmer implements Runnable {
        private final MainActivity host;
        public RtArmer(MainActivity a) { this.host = a; }
        @Override public void run() {
            try {
                Intent mic = new Intent();
                mic.setClassName("com.peasun.aispeech", "com.peasun.aispeech.aimic.AIMicService");
                mic.setAction("asr.aimic.local.start");
                host.startService(mic);
                Thread.sleep(220);
                if (host.rtClosed) return;
                host.startAsr();
                host.rtAsrStarted = true;
                host.log("RT pipeline armed (key-down)");
            } catch (Throwable t) { host.log("RT arm failed " + t); }
        }
    }

    /** Realtime close: tail silence + forced final; if the pipe never came up, batch fallback. */
    public static class RtCloser implements Runnable {
        private final MainActivity host;
        private final DatagramSocket sock;
        private final String why;
        public RtCloser(MainActivity a, DatagramSocket s, String w) {
            this.host = a; this.sock = s; this.why = w;
        }
        @Override public void run() {
            try {
                if (sock != null && host.loopAddr != null) {
                    byte[] tail = new byte[640];
                    for (int i = 0; i < 12; i++) {
                        sock.send(new DatagramPacket(tail, 640, host.loopAddr, 50860));
                        Thread.sleep(15);
                    }
                }
                if (sock != null) sock.close();
            } catch (Throwable ignored) { }
            try { Thread.sleep(150); } catch (Exception ignored) { }
            host.stopAsr();
            host.log("RT closed (" + why + ") live=" + host.liveSent);
        }
    }

    @Override
    protected void onCreate(Bundle saved) {
        super.onCreate(saved);
        um = (UsbManager) getSystemService(Context.USB_SERVICE);
        // Run headless: leave the screen to the TV app right away.
        android.os.Handler h = new android.os.Handler(getMainLooper());
        h.postDelayed(new ToBack(this), 120);
        try { startService(new Intent(this, KeepService.class)); } catch (Throwable ignored) { }
        new Thread(new SuCheck(this)).start();
        try {
            File f = new File(getExternalFilesDir(null), "usbprobe.log");
            logFile = new FileWriter(f, false);
            log("log file: " + f.getAbsolutePath());
        } catch (Exception e) {
            Log.i(TAG, "logfile err " + e);
        }

        StringBuilder sb = new StringBuilder();
        for (UsbDevice d : um.getDeviceList().values()) {
            sb.append("dev ").append(Integer.toHexString(d.getVendorId())).append(":")
              .append(Integer.toHexString(d.getProductId()))
              .append(" ifaces=").append(d.getInterfaceCount())
              .append(" name=").append(d.getDeviceName()).append("\n");
            if (d.getVendorId() == 0x0416 && d.getProductId() == 0x0602) dev = d;
        }
        log(sb.toString());
        if (dev == null) { log("NO DEVICE"); return; }

        registerReceiver(new PermReceiver(this), new IntentFilter(ACT));
        if (um.hasPermission(dev) || hasManageUsb()) {
            log("already has permission");
            prewarm();
            startProbe();
        } else {
            PendingIntent pi = PendingIntent.getBroadcast(this, 0, new Intent(ACT), 0);
            log("requesting permission");
            // 电视直播自启后是满屏 SurfaceView，会盖住系统 USB 授权框，
            // 这里先让它让出屏幕，授权完成后再由 restorePlayer() 拉回来
            yieldScreenToDialog();
            new Thread(new AutoUsbGrant(this)).start();
            um.requestPermission(dev, pi);
        }
    }

    /** 授权框需要干净的 z-order：把正在播的直播 App 顶掉，回到桌面。 */
    private void yieldScreenToDialog() {
        try { suCmdOut("am force-stop com.iptv.tvplayer"); } catch (Throwable ignored) { }
    }

    /** 授权结束后把直播 App 拉回前台（无论授权成功与否，否则用户停在桌面）。 */
    public void restorePlayer() {
        try {
            log("restore player");
            suCmdOut("am start -n com.iptv.tvplayer/com.iptv.tvplayer.MainActivity");
        } catch (Throwable t) { log("restore failed " + t); }
    }

    /** True only if this build runs as a system app carrying the MANAGE_USB grant. */
    private boolean hasManageUsb() {
        try {
            return checkSelfPermission("android.permission.MANAGE_USB")
                    == android.content.pm.PackageManager.PERMISSION_GRANTED;
        } catch (Throwable t) {
            return false;
        }
    }

    /** Sharjeck resolves the spoken channel and normally hands it to the player by itself
     *  (OpenLive -> LiveVoiceService). This relay only fills the gap when that hand-off never
     *  happens: no "OpenLive" line shows up within GRACE_MS after "openByChannelName:", or
     *  Sharjeck explicitly announces "no_live_tv_available". The name it passes on is Sharjeck's
     *  own parse result, so the box never listens to the user a second time. */
    public static class ChanRelay implements Runnable {
        static final long GRACE_MS = 1300L;
        static final long STALE_MS = 4000L;
        final MainActivity host;
        final java.util.concurrent.atomic.AtomicReference<String> pending =
                new java.util.concurrent.atomic.AtomicReference<String>();
        volatile long pendingAt = 0L;

        public ChanRelay(MainActivity a) { this.host = a; }

        /** Fires the hand-off when Sharjeck resolved a name but never reached OpenLive. */
        public static class GraceWatch implements Runnable {
            private final ChanRelay relay;
            public GraceWatch(ChanRelay r) { this.relay = r; }
            @Override public void run() {
                while (true) {
                    String name = relay.pending.get();
                    if (name != null
                            && android.os.SystemClock.elapsedRealtime() - relay.pendingAt >= GRACE_MS
                            && relay.pending.compareAndSet(name, null)) {
                        relay.host.relayChannel(name, "grace");
                    }
                    try { Thread.sleep(100L); } catch (Exception ignored) { }
                }
            }
        }

        @Override public void run() {
            while (true) {
                try {
                    Process p = Runtime.getRuntime().exec(new String[] { "su", "-c", "logcat -v brief" });
                    java.io.BufferedReader r = new java.io.BufferedReader(
                            new java.io.InputStreamReader(p.getInputStream(), "UTF-8"));
                    String line;
                    while ((line = r.readLine()) != null) {
                        int k = line.indexOf("openByChannelName:");
                        if (k >= 0) {
                            pending.set(line.substring(k + 18).trim());
                            pendingAt = android.os.SystemClock.elapsedRealtime();
                            continue;
                        }
                        if (line.indexOf("OpenLive") >= 0 || line.indexOf("open live, package") >= 0) {
                            pending.set(null);
                            continue;
                        }
                        if (line.contains("no_live_tv_available")) {
                            String name = pending.getAndSet(null);
                            if (name != null
                                    && android.os.SystemClock.elapsedRealtime() - pendingAt < STALE_MS) {
                                host.relayChannel(name, "no_live");
                            }
                        }
                    }
                    p.waitFor();
                } catch (Throwable t) {
                    host.log("CHANRELAY err " + t);
                }
                try { Thread.sleep(5000); } catch (Exception ignored) { }
            }
        }
    }

    /** Push a resolved channel name into the player's own voice handler. */
    private void relayChannel(String name, String why) {
        if (name == null) return;
        String n = name.trim();
        if (n.isEmpty()) return;
        log("CHANRELAY handing '" + n + "' to player (" + why + ")");
        try {
            Intent i = new Intent("com.peasun.aispeech.action.live");
            i.setClassName("com.iptv.tvplayer", "com.iptv.tvplayer.LiveVoiceService");
            i.putExtra("channel", n);
            startService(i);
            log("CHANRELAY service sent");
        } catch (Throwable t) {
            log("CHANRELAY send failed " + t);
        }
    }

    public void startProbe() {
        new Thread(new ProbeRunner(this)).start();
        new Thread(new InputWatcher(this)).start();
        new Thread(new IdleWatch(this)).start();
        ChanRelay relay = new ChanRelay(this);
        new Thread(relay).start();
        new Thread(new ChanRelay.GraceWatch(relay)).start();
    }

    private void toast(String s) {
        runOnUiThread(new ToastShow(this, s));
    }

    private void doShutdown() {
        try {
            Runtime.getRuntime().exec(new String[] { "su", "-c", "reboot -p" });
        } catch (Throwable t) {
            Log.i(TAG, "shutdown err " + t);
        }
    }

    public static class KeepAlive implements Runnable {
        private final UsbDeviceConnection conn;
        private final UsbEndpoint out;
        public volatile boolean running = true;
        public KeepAlive(UsbDeviceConnection c, UsbEndpoint e) { this.conn = c; this.out = e; }
        @Override public void run() {
            byte[] ka = { 0x01, 0x0a, 0x54, 0x45 };
            while (running) {
                try {
                    conn.bulkTransfer(out, ka, ka.length, 100);
                    Thread.sleep(120);
                } catch (Exception e) { break; }
            }
        }
    }

    /** Push buffered frames to the recognition pipeline (as if the key was released). */
    private void flushRecog(String why) {
        int n = audioBuf.size();
        if (n > 5) {
            ArrayList<short[]> snap = new ArrayList<short[]>(audioBuf);
            audioBuf.clear();
            log("RECOG queue " + snap.size() + " frames (" + why + ")");
            new Thread(new RecogRunner(this, snap)).start();
        } else {
            audioBuf.clear();
            log("RECOG skip (" + why + ") frames=" + n);
        }
    }

    private void probe() {
        try {
            String devName = dev.getDeviceName();
            String[] parts = devName.split("/");
            String busNum = parts[parts.length - 2];
            String devNum = parts[parts.length - 1];
            String sysfs = findSysfs(busNum, devNum);
            if (sysfs == null) sysfs = String.valueOf(Integer.parseInt(busNum)) + "-" + String.valueOf(Integer.parseInt(devNum));
            log("sysfs resolved: " + sysfs + "  devName=" + devName);

            // 只有接口 3 还挂在 usbhid 上时才需要解绑；本机它是 usbfs，跳过可避免日志报错
            String drv = suCmdOut("readlink /sys/bus/usb/devices/" + sysfs + ":1.3/driver");
            if (drv != null && drv.indexOf("usbhid") >= 0) {
                log("su unbind 1.3: " + runSu("echo -n '" + sysfs + ":1.3' > /sys/bus/usb/drivers/usbhid/unbind"));
                Thread.sleep(500);
            } else {
                log("iface 1.3 not on usbhid, skip unbind");
            }

            UsbInterface target = null;
            for (int i = 0; i < dev.getInterfaceCount(); i++) {
                UsbInterface it = dev.getInterface(i);
                log("iface id=" + it.getId() + " alt=" + it.getAlternateSetting() + " eps=" + it.getEndpointCount());
                if (it.getId() == 3) target = it;
            }
            if (target == null) { log("iface 3 NOT FOUND"); return; }

            UsbDeviceConnection conn = um.openDevice(dev);
            if (conn == null) { log("openDevice NULL"); return; }
            boolean claimed = conn.claimInterface(target, true);
            log("claim force=true -> " + claimed);
            if (!claimed) claimed = conn.claimInterface(target, false);
            log("claim retry force=false -> " + claimed);
            if (!claimed) { log("CLAIM FAILED"); return; }

            UsbEndpoint epOut = null, epIn = null;
            for (int i = 0; i < target.getEndpointCount(); i++) {
                UsbEndpoint e = target.getEndpoint(i);
                log("ep addr=0x" + Integer.toHexString(e.getAddress())
                        + " type=" + e.getType() + " dir=" + e.getDirection()
                        + " max=" + e.getMaxPacketSize() + " intv=" + e.getInterval());
                if (e.getDirection() == UsbConstants.USB_DIR_OUT) epOut = e;
                else epIn = e;
            }

            boolean hasOut = epOut != null;
            if (hasOut) {
                KeepAlive ka = new KeepAlive(conn, epOut);
                Thread t = new Thread(ka);
                t.start();
                log("keepalive started, waiting for voice key");
            } else {
                log("no OUT endpoint");
            }
            if (epIn == null) { log("NO IN ENDPOINT"); return; }

            byte[] fReq = new byte[64];  fReq[0] = 0x01;  fReq[1] = (byte) 0x82; fReq[2] = 0x01; fReq[3] = 0x00;
            byte[] fHs  = new byte[64];  fHs[0]  = 0x01;  fHs[1]  = 0x08; fHs[2]  = 0x01; fHs[3]  = 0x00;
            byte[] fOpen = new byte[64]; fOpen[0] = 0x01; fOpen[1] = 0x01; fOpen[2] = 0x01; fOpen[3] = 0x00;
            byte[] fStop = new byte[64]; fStop[0] = 0x01; fStop[1] = 0x01;
            byte[] fKa   = new byte[64]; fKa[0]   = 0x01; fKa[1]  = 0x0A; fKa[2] = 0x54; fKa[3] = 0x45;

            int phase = 0;
            int audioFrames = 0;
            long lastAudioAt = System.currentTimeMillis();
            long lastIdleSyncAt = 0L;
            long lastKeepaliveAt = 0L;
            int packets = 0, fails = 0;

            for (int i = 0; i < 2000000; i++) {
                byte[] pkt = new byte[64];
                int len = conn.bulkTransfer(epIn, pkt, 64, 250);
                if (len < 0) {
                    fails++;
                    if (fails % 500 == 1) log("read timeout #" + fails + " at " + i + " phase=" + phase);
                    if (fails > 20000) { log("too many timeouts, reopen socket"); break; }
                    // handshake accepted but no audio ever arrived -> re-arm instead of hanging
                    if ((phase == 1 || phase == 2) && System.currentTimeMillis() - lastAudioAt > 2500) {
                        if (hasOut) conn.bulkTransfer(epOut, fStop, 64, 300);
                        log("handshake no-audio 2500ms -> reset");
                        phase = 0;
                    }
                    // idle watchdog: audio stopped -> treat as key release
                    if (phase == 3 && System.currentTimeMillis() - lastAudioAt > 1800) {
                        long idle = System.currentTimeMillis() - lastAudioAt;
                        if (hasOut) conn.bulkTransfer(epOut, fStop, 64, 300);
                        lastDur = System.currentTimeMillis() - keyDownAt;
                        log("idle " + idle + "ms in phase=3 -> stop sent, buf=" + audioBuf.size() + " liveSent=" + liveSent);
                        phase = 0;
                        audioFrames = 0;
                        silenceFrames = 0;
                        spokeFrames = 0;
                        closeStream();
                        flushRecog("idle");
                    }
                    try { Thread.sleep(5); } catch (Exception ignore) { }
                    continue;
                }
                fails = 0;
                packets++;
                long nowMs = System.currentTimeMillis();
                // Keep the receiver ready while idle, so the first audio frame after a press
                // arrives sooner (the receiver otherwise needs a fresh handshake each time).
                if (hasOut && phase == 0 && nowMs - lastIdleSyncAt > 8000L) {
                    lastIdleSyncAt = nowMs;
                    conn.bulkTransfer(epOut, fHs, 64, 300);
                }
                // In-stream keepalive taken from 10RemoteHub's 0416:0602 session machine.
                if (hasOut && phase == 3 && nowMs - lastKeepaliveAt > 1500L) {
                    lastKeepaliveAt = nowMs;
                    conn.bulkTransfer(epOut, fKa, 64, 300);
                }
                int b0 = pkt[0] & 0xFF, b1 = pkt[1] & 0xFF, b2 = pkt[2] & 0xFF;

                if (!(b0 == 0x01 && b1 == 0x81)) {
                    String hx = hexHead(pkt, Math.min(len, 12));
                    if (!hx.equals(lastHdr)) { lastHdr = hx; log("PKT len=" + len + " | " + hx); }
                }

                if (b0 == 0x01 && b1 == 0x81) {
                    if (phase == 1 || phase == 2) {
                        if (phase == 1 && hasOut) conn.bulkTransfer(epOut, fOpen, 64, 300);
                        phase = 3;
                        log("audio arrived mid-handshake -> streaming");
                    }
                    if (phase == 3) {
                        audioFrames++;
                        lastAudioAt = System.currentTimeMillis();
                        if (len >= 46) {
                            // Filler frame emitted by XFDA400_B receivers (counter 0xFFFFFFFF, no audio)
                            boolean filler = len >= 50 && (pkt[46] & 0xFF) == 0xFF && (pkt[47] & 0xFF) == 0xFF
                                    && (pkt[48] & 0xFF) == 0xFF && (pkt[49] & 0xFF) == 0xFF;
                            byte[] f = new byte[40];
                            if (filler) {
                                // nothing to decode
                            } else {
                            System.arraycopy(pkt, 6, f, 0, 40);
                            short[] s = liveDec.decodeSamples(f);
                            if (s != null) {
                                audioBuf.add(s);
                                if (rtArmed) pushLive(s);
                                int r = rms(s);
                                if (audioFrames <= 10) log("frame#" + audioFrames + " rms=" + r);
                                if (r >= SPEECH_RMS) spokeFrames++;
                                if (r >= SILENCE_RMS) {
                                    silenceFrames = 0;
                                } else if (spokeFrames >= MIN_SPEECH_FRAMES) {
                                    silenceFrames++;
                                }
                                if (spokeFrames >= MIN_SPEECH_FRAMES && silenceFrames >= SILENCE_LIMIT) {
                                    if (hasOut) conn.bulkTransfer(epOut, fStop, 64, 300);
                                    lastDur = System.currentTimeMillis() - keyDownAt;
                                    log("VAD silence " + (silenceFrames * 20) + "ms -> stop sent, frames=" + audioBuf.size()
                                            + " spoke=" + spokeFrames);
                                    phase = 0;
                                    audioFrames = 0;
                                    silenceFrames = 0;
                                    spokeFrames = 0;
                                    if (rtArmed) rtClose("vad");
                                    else { closeStream(); flushRecog("vad"); }
                                }
                            }
                            }
                        }
                    }
                } else if (b0 == 0x01 && b1 == 0x82 && b2 == 0x03 && !(len >= 7 && pkt[6] == 0)) {
                    if (hasOut) {
                        if (phase != 0) log("KEY-DOWN while phase=" + phase + " -> reset");
                        audioBuf.clear();
                        audioFrames = 0;
                        silenceFrames = 0;
                        spokeFrames = 0;
                        keyDownAt = System.currentTimeMillis();
                        conn.bulkTransfer(epOut, fReq, 64, 300);
                        try { Thread.sleep(30); } catch (Exception ignore) { }
                        conn.bulkTransfer(epOut, fHs, 64, 300);
                        phase = 1;
                        lastAudioAt = System.currentTimeMillis();
                        log("VOICE-KEY-DOWN -> request-start + handshake sent");
                        if (RT_MODE) rtArm();
                    }
                } else if (b0 == 0x01 && b1 == 0x82 && b2 == 0x03 && len >= 7 && (pkt[6] & 0xFF) == 0) {
                    if (phase != 0 && hasOut) {
                        conn.bulkTransfer(epOut, fStop, 64, 300);
                        lastDur = System.currentTimeMillis() - keyDownAt;
                        log("VOICE-KEY-UP -> stop sent, frames=" + audioBuf.size() + " dur=" + lastDur);
                        phase = 0;
                        audioFrames = 0;
                        silenceFrames = 0;
                        spokeFrames = 0;
                        if (rtArmed) rtClose("key-up");
                        else flushRecog("key-up");
                    }
                } else if (b0 == 0x01 && b1 == 0x86 && b2 == 0x00) {
                    if (phase != 0 && hasOut) {
                        conn.bulkTransfer(epOut, fStop, 64, 300);
                        log("VOICE-KEY-UP -> stop sent, frames=" + audioBuf.size());
                        phase = 0;
                        audioFrames = 0;
                        if (rtArmed) rtClose("key-up2");
                        else flushRecog("key-up");
                    }
                } else if (b0 == 0x01 && b1 == 0x08 && b2 == 0x01 && len >= 4 && (pkt[3] & 0xFF) == 0x00) {
                    if (phase == 1 && hasOut) {
                        try { Thread.sleep(40); } catch (Exception ignore) { }
                        conn.bulkTransfer(epOut, fOpen, 64, 300);
                        phase = 2;
                        log("handshake ACK -> open-stream sent");
                    }
                } else if (b0 == 0x01 && b1 == 0x86 && b2 != 0) {
                    if (hasOut) {
                        byte[] ack = new byte[64];
                        ack[0] = 0x05; ack[1] = 0x00; ack[2] = 0x01; ack[3] = 0x01;
                        conn.bulkTransfer(epOut, ack, 64, 300);
                        log("announce-ack sent");
                    }
                }
            }
            log("probe loop ended packets=" + packets);
        } catch (Throwable t) {
            log("EXCEPTION " + t);
        }
    }

    /** Wake the ASR pipe up as soon as the key goes down, so releasing it only needs a push. */
    private void prewarm() {
                try {
            Intent mic = new Intent();
            mic.setClassName("com.peasun.aispeech", "com.peasun.aispeech.aimic.AIMicService");
            mic.setAction("asr.aimic.local.start");
            startService(mic);
        } catch (Throwable ignored) { }
    }

    private void startAsr() {
        try {
            Intent asr = new Intent();
            asr.setClassName("com.peasun.aispeech", "com.peasun.aispeech.sharjeck.AsrRecogService");
            asr.putExtra("asr.action", "asr.start");
            asr.putExtra("asr.voice.input.source", "asr.voice.input.aimic.local");
            asr.putExtra("asr.lang.locale", "zh-CN");
            asr.putExtra("asr.wakeup", 0);
            startService(asr);
        } catch (Throwable ignored) { }
    }

    /** Ask Sharjeck to wrap up now instead of waiting out its 4s recording window. */
    private void stopAsr() {
        try {
            Intent asr = new Intent();
            asr.setClassName("com.peasun.aispeech", "com.peasun.aispeech.sharjeck.AsrRecogService");
            asr.putExtra("asr.action", "asr.stop");
            startService(asr);
        } catch (Throwable ignored) { }
    }

    private void openStream() {
        try {
            liveSock = new DatagramSocket();
            loopAddr = InetAddress.getByName("127.0.0.1");
            liveSent = 0;
        } catch (Throwable t) {
            log("openStream failed " + t);
            liveSock = null;
        }
    }

    /** Arm the ASR pipe while the key is still held: panel comes up first, audio streams live. */
    private void rtArm() {
        if (!rtClosed) {
            // 连按：上一句还没收尾，先硬掐旧会话，避免两套流互相干扰
            rtClosed = true;
            rtArmed = false;
            rtAsrStarted = false;
            closeStream();
            try { stopAsr(); } catch (Throwable ignored) { }
        }
        rtClosed = false;
        rtArmed = true;
        rtAsrStarted = false;
        liveSent = 0;
        openStream();
        new Thread(new RtArmer(this)).start();
    }

    /** Close the realtime session once; if the pipe never came up, fall back to batch push. */
    private void rtClose(String why) {
        if (rtClosed) return;
        rtClosed = true;
        rtArmed = false;
        boolean asrUp = rtAsrStarted;
        rtAsrStarted = false;
        DatagramSocket sock = liveSock;
        liveSock = null;
        if (!asrUp) {
            if (sock != null) { try { sock.close(); } catch (Throwable ignored) { } }
            log("RT not armed -> batch fallback (" + why + ")");
            flushRecog(why);
            return;
        }
        new Thread(new RtCloser(this, sock, why)).start();
    }

    private void pushLive(short[] s) {
        if (liveSock == null || loopAddr == null) return;
        if (System.currentTimeMillis() - keyDownAt < 300) return;
        byte[] b = new byte[640];
        for (int i = 0; i < s.length && i < 320; i++) {
            b[2 * i] = (byte) (s[i] & 0xFF);
            b[2 * i + 1] = (byte) ((s[i] >> 8) & 0xFF);
        }
        try {
            liveSock.send(new DatagramPacket(b, 640, loopAddr, 50860));
            liveSent++;
        } catch (Throwable t) { }
    }

    private void closeStream() {
        try { if (liveSock != null) liveSock.close(); } catch (Throwable ignored) { }
        liveSock = null;
    }

    /** Pack already-decoded PCM frames and drive Sharjeck ASR through the AIMic UDP pipe. */
    private void runRecognition(ArrayList<short[]> frames) {
        long t0 = System.currentTimeMillis();
        try {
            ByteArrayOutputStream pcm = new ByteArrayOutputStream(frames.size() * 640);
            // Loudness normalisation: Sharjeck's VAD threshold is fixed, so lift quiet takes
            // toward ~27% full scale instead of dropping them as "no voice detect".
            int peak = 0;
            for (int i = 0; i < frames.size(); i++) {
                short[] s = frames.get(i);
                for (int k = 0; k < s.length; k++) {
                    int a = s[k];
                    if (a < 0) a = -a;
                    if (a > peak) peak = a;
                }
            }
            double gain = 1.0;
            if (peak > 200 && peak < 9000) gain = Math.min(4.0, 9000.0 / peak);
            log("AUDIO peak=" + peak + " gain=" + Math.round(gain * 100) / 100.0);
            for (int i = 0; i < frames.size(); i++) {
                short[] s = frames.get(i);
                for (int k = 0; k < s.length; k++) {
                    int v = s[k];
                    if (gain != 1.0) {
                        v = (int) Math.round(v * gain);
                        if (v > 32767) v = 32767;
                        if (v < -32768) v = -32768;
                    }
                    pcm.write(v & 0xFF);
                    pcm.write((v >> 8) & 0xFF);
                }
            }
            byte[] data = pcm.toByteArray();
            log("RECOG pack frames=" + frames.size() + " pcmBytes=" + data.length
                    + " cost=" + (System.currentTimeMillis() - t0) + "ms");
            if (data.length < 640 * 10) { log("RECOG too short, abort"); return; }

            int limit = Math.min(data.length, 450 * 640);

            log("RECOG start pipeline, dur=" + lastDur);
            Intent mic = new Intent();
            mic.setClassName("com.peasun.aispeech", "com.peasun.aispeech.aimic.AIMicService");
            mic.setAction("asr.aimic.local.start");
            startService(mic);
            Thread.sleep(250);

            startAsr();
            log("RECOG pipeline armed");
            Thread.sleep(250);

            DatagramSocket sock = new DatagramSocket();
            InetAddress loop = InetAddress.getByName("127.0.0.1");
            byte[] lead = new byte[640];
            for (int i = 0; i < 12; i++) {
                sock.send(new DatagramPacket(lead, 640, loop, 50860));
                Thread.sleep(20);
            }
            long st = System.nanoTime();
            int sent = 0;
            for (int off = 0; off + 640 <= limit; off += 640) {
                sock.send(new DatagramPacket(data, off, 640, loop, 50860));
                sent++;
                long el = System.nanoTime() - st;
                long should = sent * 5000000L;
                if (should > el) {
                    long ms = (should - el) / 1000000L;
                    if (ms > 0) Thread.sleep(ms);
                }
            }
            // tail silence: gives the VAD room to close out speech before we force stop
            byte[] tail = new byte[640];
            for (int i = 0; i < 12; i++) {
                sock.send(new DatagramPacket(tail, 640, loop, 50860));
                Thread.sleep(20);
            }
            Thread.sleep(200);
            sock.close();
            stopAsr();
            log("RECOG pushed " + sent + " packets (" + (sent * 40) + "ms audio)");
        } catch (Throwable t) {
            log("RECOG EXCEPTION " + t);
        }
    }

    private String hexHead(byte[] p, int n) {
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < n; i++) {
            int v = p[i] & 0xFF;
            if (v < 16) sb.append('0');
            sb.append(Integer.toHexString(v)).append(' ');
        }
        return sb.toString().trim();
    }

    private int rms(short[] s) {
        long sum = 0;
        for (int i = 0; i < s.length; i++) {
            long v = s[i];
            sum += v * v;
        }
        return (int) Math.sqrt((double) sum / s.length);
    }

    /** Resolve the real sysfs port name (e.g. 1-2) by matching busnum/devnum under /sys/bus/usb/devices. */
    private String findSysfs(String busNum, String devNum) {
        try {
            File[] fs = new File("/sys/bus/usb/devices").listFiles();
            if (fs == null) return null;
            for (File f : fs) {
                if (f.getName().indexOf(':') >= 0) continue;
                if (busNum.equals(readOne(f, "busnum")) && devNum.equals(readOne(f, "devnum"))) return f.getName();
            }
        } catch (Throwable ignored) { }
        // 普通 App 读不到 sysfs 的 busnum/devnum（SELinux 拒绝），退回用 root 查
        try {
            int b = Integer.parseInt(busNum);
            int d = Integer.parseInt(devNum);
            String cmd = "for x in /sys/bus/usb/devices/*; do n=${x##*/}; case $n in *:*) continue;; esac;"
                    + " if [ \"$(cat $x/busnum 2>/dev/null)\" = \"" + b + "\" ] && [ \"$(cat $x/devnum 2>/dev/null)\" = \""
                    + d + "\" ]; then echo $n; break; fi; done";
            String out = suCmdOut(cmd);
            if (out != null) {
                String s = out.trim();
                if (s.length() > 0 && !s.contains(" ") && s.contains("-")) return s.split("\n")[0].trim();
            }
        } catch (Throwable ignored) { }
        return null;
    }

    private String readOne(File dir, String name) {
        try {
            java.io.BufferedReader br = new java.io.BufferedReader(new java.io.FileReader(new File(dir, name)));
            String s = br.readLine();
            br.close();
            return s == null ? "" : s.trim();
        } catch (Exception e) { return ""; }
    }

    public String runSu(String cmd) {
        try {
            Process p = Runtime.getRuntime().exec(new String[] { "su", "-c", cmd });
            java.io.BufferedReader br = new java.io.BufferedReader(new java.io.InputStreamReader(p.getInputStream()));
            String line = br.readLine();
            int code = p.waitFor();
            return "code=" + code + " out=" + (line == null ? "" : line);
        } catch (Exception e) {
            return "su err " + e;
        }
    }

    /** Runs a shell command as root and returns its stdout (null on failure). */
    public String suCmdOut(String cmdline) {
        try {
            Process p = Runtime.getRuntime().exec(new String[] { "su", "-c", cmdline });
            java.io.InputStream is = p.getInputStream();
            ByteArrayOutputStream bo = new ByteArrayOutputStream();
            byte[] buf = new byte[8192];
            int n;
            while ((n = is.read(buf)) >= 0) bo.write(buf, 0, n);
            p.waitFor();
            return new String(bo.toByteArray(), "UTF-8");
        } catch (Throwable t) {
            return null;
        }
    }

    public void log(String s) {
        Log.i(TAG, s);
        try {
            if (logFile != null) { logFile.write(s + "\n"); logFile.flush(); }
        } catch (Exception ignored) { }
    }
}

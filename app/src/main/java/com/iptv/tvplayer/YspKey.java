package com.iptv.tvplayer;

import android.util.Base64;

import java.nio.charset.Charset;
import java.security.SecureRandom;
import java.util.Locale;
import java.util.UUID;

/**
 * 央视频（yangshipin）cKey 纯算法实现。
 * <p>
 * 和 PC 上已经跑通的 ysp_ckey_probe.py 一一对应：_tea_blk / _cksum / _tea_pkt /
 * _ck_guard / _ckey。全部是本地整数位运算，不需要 libysp_keygen.so，也不需要
 * DRM 库、不需要路由器上跑 docker。
 * <p>
 * 常量是写死的：上游一改版就会签不出地址，那时直连拿不到流，播放器会自动退回
 * 官网页（和以前一样），不会把台卡死。
 */
public final class YspKey {

    /** 平台号，写进 cKey 明文、也写进 query 的 platform/newplatform */
    public static final int PLATFORM = 4330403;
    /** appVer，两端都得对得上，写错直接 iretcode != 0 */
    public static final String APPVER = "V8.22.1035.3031";

    private static final byte[] TEA = hex("59b2f7cf725ef43c34fdd7c123411ed3");
    private static final byte[] GTEA = hex("110DBEC10C23E7D2E56A1CAD6914EF1B");
    private static final byte[] XOR = {
            (byte) 132, 46, (byte) 237, 8, (byte) 240, 102, (byte) 230, (byte) 234,
            72, (byte) 180, (byte) 202, (byte) 169, (byte) 145, (byte) 237, 111, (byte) 243};
    private static final byte[] GXOR = {
            (byte) 179, (byte) 201, 83, (byte) 160, 105, 19, (byte) 173, 77};

    private static final Charset UTF8 = Charset.forName("UTF-8");
    /** 明文头：00000042 00000004 000004d2 */
    private static final byte[] HDR = hex("0000004200000004000004d2");
    private static final SecureRandom RND = new SecureRandom();

    /** spvcode：H(30:1080,60:1080|30:1080,60:1080) 的 base64，声明支持 1080p60 */
    public static final String SPVCODE =
            Base64.encodeToString("H(30:1080,60:1080|30:1080,60:1080)".getBytes(UTF8),
                    Base64.NO_WRAP);

    private YspKey() {
    }

    /** 一次签名的产物：cKey 串、guid、时间戳、flowId */
    public static final class Ticket {
        public final String cKey;
        public final String guid;
        public final int ts;
        public final String flowId;

        Ticket(String cKey, String guid, int ts, String flowId) {
            this.cKey = cKey;
            this.guid = guid;
            this.ts = ts;
            this.flowId = flowId;
        }
    }

    /** 对应 python 的 _ckey(channel_id)，channel_id 就是 cnlid（如 2024078201） */
    public static Ticket ckey(String channelId) {
        int ts = (int) (System.currentTimeMillis() / 1000L);
        String guid = hexLower(random(16));      // 32 位小写，和 python 的 os.urandom(16).hex() 一致
        String guard = ckGuard(ts, guid);
        String uid = hexUpper(random(4));

        byte[] body = concat(HDR,
                be32(PLATFORM), be32(0), be32(ts),
                lp("dcgh"), lp("_zj1A5Gh6QYcxWjIUGos2w=="), lp(APPVER),
                lp(channelId), lp(guid),
                be32(1), be32(1),
                lp(uid), lp("nil"), lp("57eab0c4-2c58-44c6-8ae9-dd2757525dc5"),
                lp("nil"), lp("v0.1.000"), lp("com.cctv.yangshipin.app.iphone"),
                lp(String.valueOf(PLATFORM)), lp("ex_json_bus"), lp("ex_json_vs"), lp(guard));

        byte[] pkt = concat(be16(body.length), body);
        // 校验和落在整包第 18..21 字节（body 第 16..19），写回去之前先对「全 0」的包算
        System.arraycopy(be32(cksum(pkt)), 0, pkt, 18, 4);
        byte[] enc = concat(teaPkt(pkt, TEA), be32(cksum(pkt)));
        xorCycle(enc, XOR);

        String flow = UUID.randomUUID().toString().replace("-", "").toUpperCase(Locale.US)
                + "_" + PLATFORM;
        return new Ticket("--01" + b64Url(enc), guid, ts, flow);
    }

    /* ---------------- 以下逐条对应 python ---------------- */

    /** _tea_blk：标准 TEA 加密一个 8 字节块，大端 */
    private static byte[] teaBlk(byte[] blk, byte[] key) {
        int y = beRead(blk, 0);
        int z = beRead(blk, 4);
        int k0 = beRead(key, 0);
        int k1 = beRead(key, 4);
        int k2 = beRead(key, 8);
        int k3 = beRead(key, 12);
        int s = 0;
        for (int i = 0; i < 16; i++) {
            s += 0x9E3779B9;
            y += ((z << 4) + k0) ^ (z + s) ^ ((z >>> 5) + k1);
            z += ((y << 4) + k2) ^ (y + s) ^ ((y >>> 5) + k3);
        }
        return concat(be32(y), be32(z));
    }

    /** _cksum：131 进制累加，取低 31 位 */
    private static int cksum(byte[] buf) {
        int v = 0;
        for (byte b : buf) {
            v = (int) ((131L * v + (b & 0xff)) & 0x7fffffffL);
        }
        return v;
    }

    /** _tea_pkt：PKCS 变体填充 + CBC 式的链式异或 */
    private static byte[] teaPkt(byte[] data, byte[] key) {
        int pad = (8 - (data.length + 10) % 8) % 8;
        byte[] plain = concat(
                new byte[]{(byte) ((RND.nextInt(256) & 0xf8) | pad)},
                random(pad), random(2), data, new byte[7]);
        byte[] out = new byte[plain.length];
        byte[] pp = new byte[8];
        byte[] pc = new byte[8];
        for (int off = 0; off < plain.length; off += 8) {
            byte[] mixed = new byte[8];
            for (int i = 0; i < 8; i++) {
                mixed[i] = (byte) (plain[off + i] ^ pc[i]);
            }
            byte[] enc = teaBlk(mixed, key);
            for (int i = 0; i < 8; i++) {
                out[off + i] = (byte) (enc[i] ^ pp[i]);
            }
            pp = mixed;
            pc = new byte[8];
            System.arraycopy(out, off, pc, 0, 8);
        }
        return out;
    }

    /** _ck_guard：把 ts、guid 尾巴、几个 null 占位和 -1 打成一个加密串 */
    private static String ckGuard(int ts, String guid) {
        byte[] body = concat(be32(ts),
                lp(tail(guid)), lp(tail("null")), lp(tail("null")), lp("-1"));
        byte[] plain = lp(body);
        byte[] enc = concat(teaPkt(plain, GTEA), be32(cksum(plain)));
        xorCycle(enc, GXOR);
        return hexUpper(enc);
    }

    /** python 的 tail()：取末 5 位，不足 5 位给空串 */
    private static String tail(String v) {
        return v.length() >= 5 ? v.substring(v.length() - 5) : "";
    }

    private static byte[] lp(String s) {
        byte[] d = s.getBytes(UTF8);
        return concat(be16(d.length), d);
    }

    /** 同 _lp，但吃的是字节串（guard 里那一层要把整段 body 再套一次长度前缀） */
    private static byte[] lp(byte[] d) {
        return concat(be16(d.length), d);
    }

    /* ---------------- 字节工具 ---------------- */

    private static byte[] random(int n) {
        byte[] b = new byte[n];
        RND.nextBytes(b);
        return b;
    }

    private static byte[] hex(String s) {
        int n = s.length() / 2;
        byte[] r = new byte[n];
        for (int i = 0; i < n; i++) {
            r[i] = (byte) Integer.parseInt(s.substring(i * 2, i * 2 + 2), 16);
        }
        return r;
    }

    private static String hexLower(byte[] b) {
        StringBuilder sb = new StringBuilder(b.length * 2);
        for (byte x : b) {
            sb.append(String.format(Locale.US, "%02x", x & 0xff));
        }
        return sb.toString();
    }

    private static String hexUpper(byte[] b) {
        return hexLower(b).toUpperCase(Locale.US);
    }

    private static byte[] be16(int v) {
        return new byte[]{(byte) (v >>> 8), (byte) v};
    }

    private static byte[] be32(int v) {
        return new byte[]{(byte) (v >>> 24), (byte) (v >>> 16), (byte) (v >>> 8), (byte) v};
    }

    private static int beRead(byte[] b, int off) {
        return ((b[off] & 0xff) << 24) | ((b[off + 1] & 0xff) << 16)
                | ((b[off + 2] & 0xff) << 8) | (b[off + 3] & 0xff);
    }

    private static void xorCycle(byte[] data, byte[] key) {
        for (int i = 0; i < data.length; i++) {
            data[i] = (byte) (data[i] ^ key[i % key.length]);
        }
    }

    private static byte[] concat(byte[]... parts) {
        int n = 0;
        for (byte[] p : parts) {
            n += p.length;
        }
        byte[] r = new byte[n];
        int off = 0;
        for (byte[] p : parts) {
            System.arraycopy(p, 0, r, off, p.length);
            off += p.length;
        }
        return r;
    }

    /** python：base64 之后 + 换 _、/ 换 -、去掉 = */
    private static String b64Url(byte[] b) {
        String s = Base64.encodeToString(b, Base64.NO_WRAP);
        StringBuilder sb = new StringBuilder(s.length());
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            if (c == '=') {
                continue;
            }
            sb.append(c == '+' ? '_' : (c == '/' ? '-' : c));
        }
        return sb.toString();
    }
}

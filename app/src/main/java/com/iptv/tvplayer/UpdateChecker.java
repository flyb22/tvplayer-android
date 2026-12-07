package com.iptv.tvplayer;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.PackageInfo;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.widget.Toast;

import org.json.JSONObject;

import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;

/**
 * 检测升级。
 * <p>
 * 检查地址两种填法都能用：
 * 1) 直接填 apk 的地址（http://192.168.2.1:8082/tvplayer.apk）——最省事，
 * App 把 apk 下到缓存里读出版本号，比自己大就提示安装；
 * 2) 填一个 version.json：{"versionCode":317,"versionName":"28.26","apk":"...","note":"改了什么"}
 */
public final class UpdateChecker {

    public static final String KEY_URL = "updUrl";

    private static final Handler UI = new Handler(Looper.getMainLooper());

    private UpdateChecker() {
    }

    public static String url(SharedPreferences sp) {
        String u = sp.getString(KEY_URL, "");
        return u == null ? "" : u.trim();
    }

    /** 当前装着的版本号 */
    public static int localVersionCode(Activity a) {
        try {
            PackageInfo pi = a.getPackageManager().getPackageInfo(a.getPackageName(), 0);
            return pi.versionCode;
        } catch (Throwable t) {
            return 0;
        }
    }

    public static String localVersionName(Activity a) {
        try {
            PackageInfo pi = a.getPackageManager().getPackageInfo(a.getPackageName(), 0);
            return pi.versionName == null ? "" : pi.versionName;
        } catch (Throwable t) {
            return "";
        }
    }

    public static void check(final Activity act, final SharedPreferences sp) {
        final String url = url(sp);
        if (url.isEmpty()) {
            Toast.makeText(act, "先填一下检查地址（apk 或 version.json 的地址）", Toast.LENGTH_LONG).show();
            return;
        }
        Toast.makeText(act, "正在检查升级…", Toast.LENGTH_SHORT).show();
        new Thread(new Runnable() {
            @Override
            public void run() {
                try {
                    if (isGithubRepo(url)) {
                        checkGithub(act, url);
                    } else if (url.toLowerCase().endsWith(".json")) {
                        checkJson(act, url);
                    } else {
                        checkApk(act, url);
                    }
                } catch (final Throwable e) {
                    post(act, "检查失败：" + e.getMessage());
                }
            }
        }, "upd-check").start();
    }

    /**
     * 地址填的是 GitHub 仓库页（https://github.com/用户名/仓库）时，
     * 走 releases/latest 接口，拿最新一次发布里的 apk 附件。
     * <p>
     * 国内直连下载很慢（实测几十 KB/s），所以还额外认这种写法：
     * https://镜像前缀/https://github.com/用户名/仓库
     * 接口还是走官方 api，只有 apk 文件改从镜像下。
     */
    private static int ghIndex(String url) {
        return url == null ? -1 : url.toLowerCase().indexOf("github.com/");
    }

    /** 地址里 github.com 前面那一段就是镜像前缀，没有就返回空 */
    private static String mirrorOf(String url) {
        int i = ghIndex(url);
        return i <= 0 ? "" : url.substring(0, i);
    }

    private static boolean isGithubRepo(String url) {
        int i = ghIndex(url);
        if (i < 0) {
            return false;
        }
        String rest = url.substring(i + "github.com/".length());
        rest = rest.replaceAll("^/+", "").replaceAll("/+$", "");
        String[] p = rest.split("/");
        if (p.length < 2 || p[0].isEmpty() || p[1].isEmpty()) {
            return false;
        }
        // 仓库名后面跟了 /releases、/tree/... 这种也认，取前两段
        return !p[1].endsWith(".apk") && !p[1].endsWith(".json");
    }

    private static String githubRepoPath(String url) {
        int i = ghIndex(url);
        String rest = url.substring(i + "github.com/".length());
        rest = rest.replaceAll("^/+", "").replaceAll("/+$", "");
        String[] p = rest.split("/");
        String repo = p[1];
        if (repo.endsWith(".git")) {
            repo = repo.substring(0, repo.length() - 4);
        }
        return p[0] + "/" + repo;
    }

    private static void checkGithub(final Activity act, String url) throws Exception {
        String repo = githubRepoPath(url);
        String api = "https://api.github.com/repos/" + repo + "/releases/latest";
        JSONObject o = new JSONObject(fetchText(api));
        final String tag = o.optString("tag_name", "");
        final String name = o.optString("name", tag);
        final String body = o.optString("body", "");
        String apkUrl = null;
        String apkName = null;
        org.json.JSONArray assets = o.optJSONArray("assets");
        if (assets != null) {
            for (int i = 0; i < assets.length(); i++) {
                JSONObject a = assets.optJSONObject(i);
                if (a == null) {
                    continue;
                }
                String an = a.optString("name", "");
                if (an.toLowerCase().endsWith(".apk")) {
                    apkUrl = a.optString("browser_download_url", "");
                    apkName = an;
                    break;
                }
            }
        }
        if (apkUrl == null || apkUrl.isEmpty()) {
            post(act, "这个仓库最新发布里没有 apk 附件（tag " + tag + "）");
            return;
        }
        final String url2 = mirrorOf(url) + apkUrl;
        // 仓库只给 tag，真实版本号得下下来读 apk 才知道
        final File f = apkFile(act);
        download(url2, f, null);
        android.content.pm.PackageInfo pi = act.getPackageManager()
                .getPackageArchiveInfo(f.getAbsolutePath(), 0);
        int vc = pi == null ? 0 : pi.versionCode;
        final int local = localVersionCode(act);
        if (vc <= local) {
            post(act, "已是最新版本（GitHub 最新 " + (pi == null ? tag : pi.versionName)
                    + "，本机 " + localVersionName(act) + "）");
            return;
        }
        final int newVc = vc;
        final String newVn = pi == null ? tag : pi.versionName;
        final String note = body.length() > 400 ? body.substring(0, 400) + "…" : body;
        UI.post(new Runnable() {
            @Override
            public void run() {
                new AlertDialog.Builder(act)
                        .setTitle("发现新版本 " + newVn)
                        .setMessage("仓库 " + repo + "  最新发布 " + (name.isEmpty() ? tag : name)
                                + "\n当前 " + localVersionName(act) + "（" + local + "）"
                                + " → 新版 " + newVn + "（" + newVc + "）"
                                + (note.isEmpty() ? "" : "\n\n" + note))
                        .setPositiveButton("安装", (d, w) -> install(act, f))
                        .setNegativeButton("以后再说", null)
                        .show();
            }
        });
    }

    /** 地址是 version.json：读版本号和 apk 链接 */
    private static void checkJson(final Activity act, String url) throws Exception {
        JSONObject o = new JSONObject(fetchText(url));
        final int vc = o.optInt("versionCode", 0);
        final String vn = o.optString("versionName", "");
        String apk = o.optString("apk", "");
        final String note = o.optString("note", "");
        if (apk.isEmpty()) {
            post(act, "version.json 里没有 apk 地址");
            return;
        }
        if (!apk.startsWith("http")) {
            // 允许写相对路径，按 json 所在目录补全
            String base = url.substring(0, url.lastIndexOf('/') + 1);
            apk = base + (apk.startsWith("/") ? apk.substring(1) : apk);
        }
        final String apkUrl = apk;
        final int local = localVersionCode(act);
        if (vc <= local) {
            post(act, "已是最新版本" + (vn.isEmpty() ? "" : "（" + vn + "）"));
            return;
        }
        UI.post(new Runnable() {
            @Override
            public void run() {
                new AlertDialog.Builder(act)
                        .setTitle("发现新版本 " + (vn.isEmpty() ? ("#" + vc) : vn))
                        .setMessage("当前版本 " + localVersionName(act) + "（" + local + "）"
                                + "\n新版本 " + (vn.isEmpty() ? ("#" + vc) : vn) + "（" + vc + "）"
                                + (note.isEmpty() ? "" : "\n\n" + note))
                        .setPositiveButton("下载并安装", (d, w) -> downloadAndInstall(act, apkUrl))
                        .setNegativeButton("以后再说", null)
                        .show();
            }
        });
    }

    /** 地址直接是 apk：先下到缓存读版本号，比当前新才提示安装 */
    private static void checkApk(final Activity act, String url) throws Exception {
        final File f = apkFile(act);
        download(url, f, null);
        PackageInfo pi = act.getPackageManager()
                .getPackageArchiveInfo(f.getAbsolutePath(), 0);
        if (pi == null) {
            post(act, "下载下来的文件不是可安装的 apk");
            return;
        }
        final int local = localVersionCode(act);
        if (pi.versionCode <= local) {
            post(act, "已是最新版本（线上 " + pi.versionName + "，本机 "
                    + localVersionName(act) + "）");
            return;
        }
        UI.post(new Runnable() {
            @Override
            public void run() {
                new AlertDialog.Builder(act)
                        .setTitle("发现新版本 " + pi.versionName)
                        .setMessage("当前 " + localVersionName(act) + "（" + local + "）"
                                + " → 新版 " + pi.versionName + "（" + pi.versionCode + "）\n\n"
                                + "已经下载好，点「安装」直接装。")
                        .setPositiveButton("安装", (d, w) -> install(act, f))
                        .setNegativeButton("以后再说", null)
                        .show();
            }
        });
    }

    private static void downloadAndInstall(final Activity act, final String url) {
        Toast.makeText(act, "开始下载…", Toast.LENGTH_SHORT).show();
        new Thread(new Runnable() {
            @Override
            public void run() {
                try {
                    File f = apkFile(act);
                    download(url, f, null);
                    final File ff = f;
                    UI.post(new Runnable() {
                        @Override
                        public void run() {
                            install(act, ff);
                        }
                    });
                } catch (final Throwable e) {
                    post(act, "下载失败：" + e.getMessage());
                }
            }
        }, "upd-dl").start();
    }

    /** 调系统安装器装缓存里的 apk */
    public static void install(Activity act, File apk) {
        try {
            Uri uri = androidx.core.content.FileProvider.getUriForFile(act,
                    act.getPackageName() + ".fileprovider", apk);
            Intent i = new Intent(Intent.ACTION_VIEW);
            i.setDataAndType(uri, "application/vnd.android.package-archive");
            i.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION
                    | Intent.FLAG_ACTIVITY_NEW_TASK);
            act.startActivity(i);
        } catch (Throwable e) {
            Toast.makeText(act, "打不开安装器：" + e.getMessage(), Toast.LENGTH_LONG).show();
        }
    }

    private static File apkFile(Activity act) {
        File dir = new File(act.getCacheDir(), "upd");
        if (!dir.exists()) {
            dir.mkdirs();
        }
        return new File(dir, "tvplayer-new.apk");
    }

    private static String fetchText(String url) throws Exception {
        HttpURLConnection c = (HttpURLConnection) new URL(url).openConnection();
        c.setConnectTimeout(8000);
        c.setReadTimeout(10000);
        // GitHub 的 api 不带 UA 会直接 403
        c.setRequestProperty("User-Agent", "tvplayer-updater");
        c.setRequestProperty("Accept", "application/vnd.github+json");
        try {
            InputStream in = c.getInputStream();
            java.io.ByteArrayOutputStream bo = new java.io.ByteArrayOutputStream();
            byte[] buf = new byte[4096];
            int n;
            while ((n = in.read(buf)) > 0) {
                bo.write(buf, 0, n);
                if (bo.size() > 256 * 1024) {
                    break;
                }
            }
            in.close();
            return new String(bo.toByteArray(), "UTF-8");
        } finally {
            c.disconnect();
        }
    }

    private static void download(String url, File out, String[] progress) throws Exception {
        HttpURLConnection c = (HttpURLConnection) new URL(url).openConnection();
        c.setConnectTimeout(8000);
        c.setReadTimeout(30000);
        c.setInstanceFollowRedirects(true);
        c.setRequestProperty("User-Agent", "tvplayer-updater");
        try {
            int code = c.getResponseCode();
            if (code != 200) {
                throw new Exception("HTTP " + code);
            }
            InputStream in = c.getInputStream();
            FileOutputStream fo = new FileOutputStream(out);
            byte[] buf = new byte[8192];
            int n;
            while ((n = in.read(buf)) > 0) {
                fo.write(buf, 0, n);
            }
            fo.flush();
            fo.close();
            in.close();
        } finally {
            c.disconnect();
        }
    }

    private static void post(final Activity act, final String msg) {
        UI.post(new Runnable() {
            @Override
            public void run() {
                Toast.makeText(act, msg, Toast.LENGTH_LONG).show();
            }
        });
    }
}

package com.iptv.tvplayer;

import android.content.Context;
import android.content.res.AssetManager;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;

/**
 * 把 assets 里的语音模型复制到应用私有目录。
 * <p>
 * Vosk 自带的 StorageService 用的是相对路径，在部分盒子上会报 “model/uuid”
 * 然后加载失败，所以这里自己复制，路径全部用绝对路径，成败可控，
 * 出错时还能把剩余空间带出来给用户看。
 */
public final class ModelInstaller {

    private ModelInstaller() {
    }

    /** 已装好就直接返回，没装好就复制一份，返回模型目录 */
    public static File install(Context ctx, String assetDir, String destName) throws IOException {
        File dest = new File(ctx.getFilesDir(), destName);
        File stamp = new File(dest, "uuid");
        if (stamp.exists() && stamp.length() > 0) {
            return dest;
        }
        if (dest.exists()) {
            deleteTree(dest);
        }
        if (!dest.exists() && !dest.mkdirs()) {
            throw new IOException("无法创建模型目录：" + dest.getAbsolutePath());
        }
        copyDir(ctx.getAssets(), assetDir, dest);
        OutputStream out = null;
        try {
            out = new FileOutputStream(stamp);
            out.write(String.valueOf(System.currentTimeMillis()).getBytes("UTF-8"));
        } finally {
            if (out != null) {
                try {
                    out.close();
                } catch (IOException ignored) {
                }
            }
        }
        return dest;
    }

    private static void copyDir(AssetManager am, String path, File dest) throws IOException {
        String[] children = am.list(path);
        if (children == null || children.length == 0) {
            copyFile(am, path, dest);
            return;
        }
        if (!dest.exists() && !dest.mkdirs()) {
            throw new IOException("无法创建目录：" + dest.getAbsolutePath());
        }
        for (String c : children) {
            copyDir(am, path + "/" + c, new File(dest, c));
        }
    }

    private static void copyFile(AssetManager am, String src, File dst) throws IOException {
        InputStream in = null;
        OutputStream out = null;
        try {
            in = am.open(src);
            out = new FileOutputStream(dst);
            byte[] buf = new byte[64 * 1024];
            int n;
            while ((n = in.read(buf)) > 0) {
                out.write(buf, 0, n);
            }
        } catch (IOException e) {
            throw new IOException("复制 " + src + " 失败：" + e.getMessage(), e);
        } finally {
            if (in != null) {
                try {
                    in.close();
                } catch (IOException ignored) {
                }
            }
            if (out != null) {
                try {
                    out.close();
                } catch (IOException ignored) {
                }
            }
        }
    }

    private static void deleteTree(File f) {
        if (f.isDirectory()) {
            File[] cs = f.listFiles();
            if (cs != null) {
                for (File c : cs) {
                    deleteTree(c);
                }
            }
        }
        //noinspection ResultOfMethodCallIgnored
        f.delete();
    }
}

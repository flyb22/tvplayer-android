package com.iptv.tvplayer;

import java.net.Inet4Address;
import java.net.InetAddress;
import java.net.UnknownHostException;
import java.security.cert.CertificateException;
import java.security.cert.X509Certificate;
import java.util.ArrayList;
import java.util.List;

import javax.net.ssl.SSLContext;
import javax.net.ssl.TrustManager;
import javax.net.ssl.X509TrustManager;

import okhttp3.Dns;
import okhttp3.OkHttpClient;

/**
 * 播放流专用的 HTTP 客户端。
 * <p>
 * 1) 央视的流分片是 https 的公网 CDN，安卓 7 这类老系统经常因为证书链
 * （交叉签名缺失、新根证书、TLS 套件）握手失败，表现就是"信号中断"。
 * 这里只针对媒体播放放宽证书校验，其它任何网络请求仍走系统默认策略。
 * <p>
 * 2) 不少 CDN 同时有 A 和 AAAA 记录，但家宽的 IPv6 到 CDN 经常是不通的。
 * 系统默认会 IPv6 优先，一卡就是十几秒。这里改成 IPv4 优先、IPv6 兜底，
 * 纯 IPv6 的域名仍然正常工作。
 */
public final class HttpUtil {

    private static OkHttpClient client;

    private HttpUtil() {
    }

    /** IPv4 排前面，IPv6 排在后面当兜底 */
    private static final Dns IPV4_FIRST = new Dns() {
        @Override
        public List<InetAddress> lookup(String hostname) throws UnknownHostException {
            List<InetAddress> all = Dns.SYSTEM.lookup(hostname);
            if (all == null || all.size() < 2) {
                return all;
            }
            List<InetAddress> v4 = new ArrayList<>(all.size());
            List<InetAddress> v6 = new ArrayList<>(all.size());
            for (InetAddress a : all) {
                if (a instanceof Inet4Address) {
                    v4.add(a);
                } else {
                    v6.add(a);
                }
            }
            v4.addAll(v6);
            return v4;
        }
    };

    /**
     * 拉流用的 UA。
     * <p>
     * OkHttp 默认会带「okhttp/4.x」，不少直播 CDN（芒果 hlsal-*.qing.mgtv.com 就是）
     * 直接按 UA 拉黑，回 403。实测同一个地址换 ffmpeg 的 UA 就是 200，
     * 所以统一伪装成 ffmpeg（IPTV 源最常见的放行对象），别让 UA 决定能不能播。
     */
    private static final String MEDIA_UA = "Lavf/58.29.100";

    public static synchronized OkHttpClient mediaClient() {
        if (client != null) {
            return client;
        }
        try {
            final TrustManager[] trustAll = new TrustManager[]{
                    new X509TrustManager() {
                        @Override
                        public void checkClientTrusted(X509Certificate[] chain, String authType)
                                throws CertificateException {
                        }

                        @Override
                        public void checkServerTrusted(X509Certificate[] chain, String authType)
                                throws CertificateException {
                        }

                        @Override
                        public X509Certificate[] getAcceptedIssuers() {
                            return new X509Certificate[0];
                        }
                    }
            };
            SSLContext ctx = SSLContext.getInstance("TLS");
            ctx.init(null, trustAll, new java.security.SecureRandom());
            client = new OkHttpClient.Builder()
                    .sslSocketFactory(ctx.getSocketFactory(), (X509TrustManager) trustAll[0])
                    .hostnameVerifier((hostname, session) -> true)
                    .dns(IPV4_FIRST)
                    // 统一改写 UA：播放器自己不设时是 okhttp/x，会被一部分 CDN 拦。
                    // 例外是央视频直连——那边必须原样带 qqlive，改了就拿不到分片
                    .addInterceptor(chain -> {
                        okhttp3.Request rq = chain.request();
                        if (!YspSource.UA.equals(rq.header("User-Agent"))) {
                            rq = rq.newBuilder().header("User-Agent", MEDIA_UA).build();
                        }
                        return chain.proceed(rq);
                    })
                    // 直播分片卡住时，20 秒才断太长了：观众看到的是一直黑着不动。
                    // 但也不能太短，部分 CDN 首包就要好几秒，掐早了反而全失败
                    .connectTimeout(10, java.util.concurrent.TimeUnit.SECONDS)
                    .readTimeout(12, java.util.concurrent.TimeUnit.SECONDS)
                    .retryOnConnectionFailure(true)
                    .build();
        } catch (Throwable t) {
            client = new OkHttpClient();
        }
        return client;
    }
}

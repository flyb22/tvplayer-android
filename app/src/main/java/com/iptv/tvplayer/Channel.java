package com.iptv.tvplayer;

/** 一个频道条目 */
public class Channel {
    public final String name;
    public final String logo;
    public final String group;
    /** 播放地址会在载入清单后做一次规范化，所以这里不能是 final */
    public String url;

    public Channel(String name, String logo, String group, String url) {
        this.name = name == null ? "" : name;
        this.logo = logo == null ? "" : logo;
        this.group = group == null || group.isEmpty() ? "其他" : group;
        this.url = url == null ? "" : url;
    }

    @Override
    public String toString() {
        return name;
    }
}

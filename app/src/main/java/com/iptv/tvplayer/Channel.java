package com.iptv.tvplayer;

/** 一个频道条目 */
public class Channel {
    public final String name;
    public final String logo;
    public final String group;
    /** 播放地址会在载入清单后做一次规范化，所以这里不能是 final */
    public String url;

    /**
     * 全局频道号：跨分组连续编排，从 1 开始，切分组不变。
     * 数字键换台、列表左侧显示的序号、OSD 上的台号都用这个值。
     */
    public int no;

    /**
     * 这条是「央视频直连」临时造出来的播放对象（url 已经是签好名的 m3u8）。
     * 只在本进程里有效，不写进清单、不记忆线路——地址带时效，存下来下次就不能用了。
     */
    public boolean ysp;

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

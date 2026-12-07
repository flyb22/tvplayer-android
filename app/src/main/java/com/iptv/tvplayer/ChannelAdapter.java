package com.iptv.tvplayer;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;

import androidx.annotation.NonNull;
import androidx.recyclerview.widget.RecyclerView;

import com.bumptech.glide.Glide;

import java.util.ArrayList;
import java.util.List;

public class ChannelAdapter extends RecyclerView.Adapter<ChannelAdapter.VH> {

    public interface OnPick {
        void onPick(Channel ch);

        /** 长按确认键（遥控器按住 OK 不放）：收藏 / 取消收藏 */
        void onLongPick(Channel ch);
    }

    /** 收藏的台名，条目上显示 ★ */
    private java.util.Set<String> favs = new java.util.LinkedHashSet<>();

    public void setFavs(java.util.Set<String> f) {
        favs = f == null ? new java.util.LinkedHashSet<String>() : f;
        notifyDataSetChanged();
    }

    /** 列表第二行要不要显示「当前节目」，由外面查节目单 */
    public interface EpgLookup {
        /** 返回该频道正在播的节目名，没有就返回 null */
        String now(String channelName);
    }

    private final List<Channel> data = new ArrayList<>();

    /** onCreateViewHolder 里记下的频道列表，用来在首尾之间跳转 */
    private RecyclerView rv;
    private final OnPick listener;
    private int playingIndex = -1;
    private EpgLookup epgLookup;
    private boolean showEpg;
    /** 频道名字号（sp）：屏幕窄、名字长时外面会把它调小，避免全是「…」 */
    private float nameSp = 15f;

    public void setNameSp(float sp) {
        if (Math.abs(sp - nameSp) < 0.2f) {
            return;
        }
        nameSp = sp;
        notifyDataSetChanged();
    }

    public float getNameSp() {
        return nameSp;
    }

    /** 窄屏上藏掉台标，腾出 44dp 给频道名 */
    private boolean showLogo = true;

    /** 更窄的时候连台号列都收起来：名字优先，号可以在换台提示里看 */
    private boolean showNo = true;

    public void setShowNo(boolean on) {
        if (showNo == on) {
            return;
        }
        showNo = on;
        notifyDataSetChanged();
    }

    /** 窄屏上名字允许折成两行，免得长台名又变成「CCTV…」 */
    private int nameLines = 1;

    /** 台号字号（sp）：窄屏调小，否则「8888」能吃掉三分之一屏宽 */
    private float noSp = 18f;

    public void setNoSp(float sp) {
        if (Math.abs(sp - noSp) < 0.2f) {
            return;
        }
        noSp = sp;
        notifyDataSetChanged();
    }

    public void setNameLines(int n) {
        int v = Math.max(1, Math.min(2, n));
        if (v == nameLines) {
            return;
        }
        nameLines = v;
        notifyDataSetChanged();
    }

    public int getNameLines() {
        return nameLines;
    }

    public void setShowLogo(boolean on) {
        if (showLogo == on) {
            return;
        }
        showLogo = on;
        notifyDataSetChanged();
    }

    public void setEpg(EpgLookup lookup, boolean show) {
        epgLookup = lookup;
        showEpg = show;
        notifyDataSetChanged();
    }

    public ChannelAdapter(OnPick listener) {
        this.listener = listener;
    }

    public void submit(List<Channel> list) {
        data.clear();
        if (list != null) {
            data.addAll(list);
        }
        playingIndex = -1;
        navPos = -1;
        notifyDataSetChanged();
    }

    public List<Channel> getData() {
        return data;
    }

    public void setPlaying(Channel ch) {
        int idx = -1;
        if (ch != null) {
            idx = data.indexOf(ch);
            // 列表里同名只留一行，切到第 2、3 条线路时按名字认回那一行
            if (idx < 0 && ch.name != null) {
                for (int i = 0; i < data.size(); i++) {
                    if (ch.name.equals(data.get(i).name)) {
                        idx = i;
                        break;
                    }
                }
            }
        }
        int old = playingIndex;
        playingIndex = idx;
        navPos = idx;
        if (old >= 0 && old < data.size()) {
            notifyItemChanged(old);
        }
        if (idx >= 0) {
            notifyItemChanged(idx);
        }
    }

    @NonNull
    @Override
    public VH onCreateViewHolder(@NonNull ViewGroup parent, int viewType) {
        rv = (androidx.recyclerview.widget.RecyclerView) parent;
        View v = LayoutInflater.from(parent.getContext())
                .inflate(R.layout.item_channel, parent, false);
        return new VH(v);
    }

    @Override
    public void onBindViewHolder(@NonNull VH h, int position) {
        final Channel ch = data.get(position);
        h.name.setTextSize(android.util.TypedValue.COMPLEX_UNIT_SP, nameSp);
        h.no.setTextSize(android.util.TypedValue.COMPLEX_UNIT_SP, noSp);
        h.no.setVisibility(showNo ? View.VISIBLE : View.GONE);
        // 台号列平时最少 34dp（两位数以上不跳），窄屏上这 34dp 比名字还金贵，
        // 干脆取消最小宽度，让「1」「2」这种一位数只占自己那点地方
        if (noSp < 14f) {
            h.no.setMinWidth(0);
        } else {
            h.no.setMinWidth((int) (34 * h.no.getResources().getDisplayMetrics().density));
        }
        h.name.setMaxLines(nameLines);
        h.name.setEllipsize(nameLines > 1 ? android.text.TextUtils.TruncateAt.END
                : android.text.TextUtils.TruncateAt.END);
        h.name.setText(favs.contains(ch.name) ? "★ " + ch.name : ch.name);
        // 显示全局台号（跨分组连续），和数字键换台用的是同一个号
        h.no.setText(ch.no > 0 ? String.valueOf(ch.no) : "");
        String sub = ch.group;
        if (showEpg && epgLookup != null) {
            String now = epgLookup.now(ch.name);
            if (now != null && !now.isEmpty()) {
                sub = now;
            }
        }
        h.group.setText(sub);

        Glide.with(h.logo).clear(h.logo);
        if (!ch.logo.isEmpty() && showLogo) {
            h.logo.setVisibility(View.VISIBLE);
            Glide.with(h.logo).load(ch.logo).into(h.logo);
        } else {
            h.logo.setVisibility(showLogo ? View.VISIBLE : View.GONE);
        }

        h.itemView.setSelected(position == playingIndex);
        h.itemView.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                listener.onPick(ch);
            }
        });
        h.itemView.setOnLongClickListener(new View.OnLongClickListener() {
            @Override
            public boolean onLongClick(View v) {
                listener.onLongPick(ch);
                return true;
            }
        });
        // 频道列表也是同一套：最后一条再按下回第一条，第一条再按上回最后一条，
        // 免得按到头上把焦点甩去左边的分组栏
        h.itemView.setOnKeyListener(new View.OnKeyListener() {
            @Override
            public boolean onKey(View v, int keyCode, android.view.KeyEvent e) {
                if (e.getAction() != android.view.KeyEvent.ACTION_DOWN) {
                    return false;
                }
                int pos = h.getAdapterPosition();
                if (pos < 0 || data.isEmpty()) {
                    return false;
                }
                if (keyCode == android.view.KeyEvent.KEYCODE_DPAD_DOWN && pos == data.size() - 1) {
                    focusAt(0);
                    return true;
                }
                if (keyCode == android.view.KeyEvent.KEYCODE_DPAD_UP && pos == 0) {
                    // 第一条再往上：出到顶栏（搜索框/设置齿轮），不再原地绕回最后一条，
                    // 否则侧栏里的设置齿轮永远进不去
                    if (onTopEdge != null) {
                        onTopEdge.run();
                        return true;
                    }
                    focusAt(data.size() - 1);
                    return true;
                }
                return false;
            }
        });
        h.itemView.setOnFocusChangeListener(new View.OnFocusChangeListener() {
            @Override
            public void onFocusChange(View v, boolean hasFocus) {
                float s = hasFocus ? 1.04f : 1f;
                v.animate().scaleX(s).scaleY(s).setDuration(120).start();
                if (hasFocus) {
                    // 焦点真落到哪一行，就连走的起点也跟着挪过去
                    int p = h.getAdapterPosition();
                    if (p >= 0) {
                        navPos = p;
                    }
                }
            }
        });
    }

    /**
     * 按住上下键连走用：往上/下挪一格，到头回绕。
     * 位置自己记着（navPos），不能靠「当前焦点在哪」推——连走时上一格还没聚焦成功，
     * 焦点查询就还停在老位置，结果每次算出来都是同一行，看着就是按住不动。
     */
    private int navPos = -1;

    /** 列表第一条再按↑时回调给 Activity，把焦点送进顶栏 */
    private Runnable onTopEdge;

    public void setOnTopEdge(Runnable r) {
        onTopEdge = r;
    }

    public boolean moveFocus(int delta) {
        if (rv == null || data.isEmpty()) {
            return false;
        }
        int pos = navPos;
        if (pos < 0 || pos >= data.size()) {
            pos = playingIndex >= 0 ? playingIndex : 0;
            android.view.View f = rv.findFocus();
            if (f != null) {
                androidx.recyclerview.widget.RecyclerView.ViewHolder vh = rv.findContainingViewHolder(f);
                if (vh != null && vh.getAdapterPosition() >= 0) {
                    pos = vh.getAdapterPosition();
                }
            }
        }
        int n = data.size();
        // 走到第一条再往上 = 出到顶栏（齿轮/搜索框），不能原地绕回最后一条，
        // 否则按住↑永远进不去设置
        if (delta < 0 && pos == 0 && onTopEdge != null) {
            onTopEdge.run();
            return true;
        }
        int next = ((pos + delta) % n + n) % n;
        navPos = next;
        focusAt(next);
        return true;
    }

    /** 把焦点搬到指定位置的频道上（目标可能在屏幕外，先滚过去再等布局完，布局没完就再等一帧） */
    private void focusAt(final int pos) {
        if (rv == null || pos < 0 || pos >= data.size()) {
            return;
        }
        rv.scrollToPosition(pos);
        tryFocus(pos, 0);
    }

    private void tryFocus(final int pos, final int attempt) {
        rv.postDelayed(new Runnable() {
            @Override
            public void run() {
                RecyclerView.ViewHolder vh = rv.findViewHolderForAdapterPosition(pos);
                if (vh != null) {
                    vh.itemView.requestFocus();
                } else if (attempt < 4) {
                    tryFocus(pos, attempt + 1);
                }
            }
        }, 30);
    }

    @Override
    public int getItemCount() {
        return data.size();
    }

    static class VH extends RecyclerView.ViewHolder {
        final TextView no;
        final TextView name;
        final TextView group;
        final ImageView logo;

        VH(View v) {
            super(v);
            no = v.findViewById(R.id.ch_no);
            name = v.findViewById(R.id.ch_name);
            group = v.findViewById(R.id.ch_group);
            logo = v.findViewById(R.id.ch_logo);
        }
    }
}

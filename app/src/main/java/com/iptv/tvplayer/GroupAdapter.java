package com.iptv.tvplayer;

import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.TextView;

import androidx.annotation.NonNull;
import androidx.recyclerview.widget.RecyclerView;

import java.util.ArrayList;
import java.util.List;

/** 左侧分组栏：全部 / 央视 / 卫视 / 少儿 …… 点一下过滤右边的频道列表 */
public class GroupAdapter extends RecyclerView.Adapter<GroupAdapter.VH> {

    public interface OnPick {
        /** 焦点移到某个分组上（还没按确定）——右边先跟着切过去 */
        void onFocus(String group, int index);

        /** 按下确定 */
        void onPick(String group, int index);
    }

    private final List<String> items = new ArrayList<>();
    private final OnPick pick;
    private int selected = 0;

    public GroupAdapter(OnPick p) {
        this.pick = p;
    }

    public void submit(List<String> list, String current) {
        items.clear();
        if (list != null) {
            items.addAll(list);
        }
        int i = current == null ? 0 : items.indexOf(current);
        selected = i < 0 ? 0 : i;
        notifyDataSetChanged();
    }

    public String groupAt(int i) {
        return i >= 0 && i < items.size() ? items.get(i) : null;
    }

    public int getSelected() {
        return selected;
    }

    /**
     * 按坐标直接命中分组（供触摸兜底）。
     * 系统在进出触摸模式时会吞掉第一下点击，靠这个保证点一下就有反应。
     */
    public boolean pickByTouch(androidx.recyclerview.widget.RecyclerView rv, float x, float y) {
        View child = rv.findChildViewUnder(x, y);
        if (child == null) {
            return false;
        }
        int pos = rv.getChildAdapterPosition(child);
        if (pos < 0 || pos >= items.size()) {
            return false;
        }
        return pickAt(pos);
    }

    /** 直接按位置选中某个分组 */
    public boolean pickAt(int pos) {
        if (pos < 0 || pos >= items.size()) {
            return false;
        }
        if (pos == selected) {
            // 已经是这组也要回调一次，右侧可能是刚重建过的空列表
            if (pick != null) {
                pick.onPick(items.get(pos), pos);
            }
            return true;
        }
        android.util.Log.i("GRP", "touch pos=" + pos + " name=" + items.get(pos));
        int old = selected;
        selected = pos;
        if (old >= 0) {
            notifyItemChanged(old);
        }
        notifyItemChanged(pos);
        if (pick != null) {
            pick.onPick(items.get(pos), pos);
        }
        return true;
    }

    @Override
    public int getItemCount() {
        return items.size();
    }

    @NonNull
    @Override
    public VH onCreateViewHolder(@NonNull ViewGroup parent, int viewType) {
        TextView tv = new TextView(parent.getContext());
        tv.setLayoutParams(new RecyclerView.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(parent, 46)));
        tv.setGravity(Gravity.CENTER_VERTICAL);
        tv.setPadding(dp(parent, 10), 0, dp(parent, 6), 0);
        tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 15);
        tv.setSingleLine(true);
        tv.setFocusable(true);
        tv.setFocusableInTouchMode(false);
        tv.setClickable(true);
        return new VH(tv);
    }

    @Override
    public void onBindViewHolder(@NonNull final VH h, int position) {
        final String g = items.get(position);
        h.tv.setText(g);
        style(h.tv, position == selected, h.tv.hasFocus());
        h.tv.setOnFocusChangeListener(new View.OnFocusChangeListener() {
            @Override
            public void onFocusChange(View v, boolean hasFocus) {
                int pos = h.getAdapterPosition();
                if (pos < 0) {
                    return;
                }
                if (hasFocus) {
                    int old = selected;
                    selected = pos;
                    style(h.tv, true, true);
                    // 把上一个选中项的样式刷回灰色，否则会一片都是蓝的
                    if (old != pos && old >= 0) {
                        final int oldPos = old;
                        h.tv.post(new Runnable() {
                            @Override
                            public void run() {
                                notifyItemChanged(oldPos);
                            }
                        });
                    }
                    if (pick != null) {
                        pick.onFocus(items.get(pos), pos);
                    }
                } else {
                    style(h.tv, pos == selected, false);
                }
            }
        });
        h.tv.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                int pos = h.getAdapterPosition();
                android.util.Log.i("GRP", "click pos=" + pos
                        + " name=" + (pos >= 0 && pos < items.size() ? items.get(pos) : "?")
                        + " total=" + items.size());
                if (pos < 0) {
                    return;
                }
                int old = selected;
                selected = pos;
                style(h.tv, true, h.tv.hasFocus());
                if (old != pos && old >= 0) {
                    final int oldPos = old;
                    h.tv.post(new Runnable() {
                        @Override
                        public void run() {
                            notifyItemChanged(oldPos);
                        }
                    });
                }
                if (pick != null) {
                    pick.onPick(items.get(pos), pos);
                }
            }
        });
    }

    private void style(TextView tv, boolean isSelected, boolean focused) {
        if (isSelected) {
            tv.setTextColor(0xFF4FA3FF);
            tv.setTypeface(null, android.graphics.Typeface.BOLD);
        } else {
            tv.setTextColor(focused ? Color.WHITE : 0xFFC8C8C8);
            tv.setTypeface(null, android.graphics.Typeface.NORMAL);
        }
        if (focused) {
            GradientDrawable bg = new GradientDrawable();
            bg.setColor(0x33FFFFFF);
            bg.setCornerRadius(dp(tv, 6));
            tv.setBackground(bg);
        } else if (isSelected) {
            GradientDrawable bg = new GradientDrawable();
            bg.setColor(0x1A4FA3FF);
            bg.setCornerRadius(dp(tv, 6));
            tv.setBackground(bg);
        } else {
            tv.setBackground(null);
        }
    }

    private static int dp(View v, int value) {
        return (int) (value * v.getResources().getDisplayMetrics().density + 0.5f);
    }

    static class VH extends RecyclerView.ViewHolder {
        final TextView tv;

        VH(TextView v) {
            super(v);
            tv = v;
        }
    }
}

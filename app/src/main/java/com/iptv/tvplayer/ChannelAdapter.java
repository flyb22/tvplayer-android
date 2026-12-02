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
    }

    /** 列表第二行要不要显示「当前节目」，由外面查节目单 */
    public interface EpgLookup {
        /** 返回该频道正在播的节目名，没有就返回 null */
        String now(String channelName);
    }

    private final List<Channel> data = new ArrayList<>();
    private final OnPick listener;
    private int playingIndex = -1;
    private EpgLookup epgLookup;
    private boolean showEpg;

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
        View v = LayoutInflater.from(parent.getContext())
                .inflate(R.layout.item_channel, parent, false);
        return new VH(v);
    }

    @Override
    public void onBindViewHolder(@NonNull VH h, int position) {
        final Channel ch = data.get(position);
        h.name.setText(ch.name);
        String sub = ch.group;
        if (showEpg && epgLookup != null) {
            String now = epgLookup.now(ch.name);
            if (now != null && !now.isEmpty()) {
                sub = now;
            }
        }
        h.group.setText(sub);

        Glide.with(h.logo).clear(h.logo);
        if (!ch.logo.isEmpty()) {
            Glide.with(h.logo).load(ch.logo).into(h.logo);
        }

        h.itemView.setSelected(position == playingIndex);
        h.itemView.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                listener.onPick(ch);
            }
        });
        h.itemView.setOnFocusChangeListener(new View.OnFocusChangeListener() {
            @Override
            public void onFocusChange(View v, boolean hasFocus) {
                float s = hasFocus ? 1.04f : 1f;
                v.animate().scaleX(s).scaleY(s).setDuration(120).start();
            }
        });
    }

    @Override
    public int getItemCount() {
        return data.size();
    }

    static class VH extends RecyclerView.ViewHolder {
        final TextView name;
        final TextView group;
        final ImageView logo;

        VH(View v) {
            super(v);
            name = v.findViewById(R.id.ch_name);
            group = v.findViewById(R.id.ch_group);
            logo = v.findViewById(R.id.ch_logo);
        }
    }
}

package com.iptv.tvplayer;

import android.app.Activity;
import android.graphics.Color;
import android.text.TextUtils;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import java.util.ArrayList;
import java.util.List;

/**
 * 返回键弹出的设置菜单，照 主流播放器 做成两列级联：
 * 右列是一级项（线路选择/画面比例/…），左列跟着右列的光标显示这一项的子项，
 * 当前生效的值用蓝色『』标出来。
 */
public class MenuOverlay {

    /** 菜单要执行的动作，全部由 MainActivity 实现 */
    public interface Host {
        void openSettings();

        /** 接口设置里显示的 EPG 摘要（未设置 / 域名…） */
        String epgLabel();

        void reloadPlaylist();

        List<String> lineLabels();

        int lineIndex();

        void chooseLine(int index);

        List<String> ratioLabels();

        int ratioIndex();

        void chooseRatio(int index);

        List<String> decoderLabels();

        int decoderIndex();

        void chooseDecoder(int index);

        List<String> timeoutLabels();

        int timeoutIndex();

        void chooseTimeout(int index);

        List<String> groupLabels();

        /** 多源线路口径：true=整个清单同名都算，false=只算同一分组内的同名 */
        boolean mergeAllLines();

        void toggleMergeAllLines();

        boolean isGroupHidden(int index);

        void toggleGroup(int index);

        List<String> displayLabels();

        int displayIndex();

        void chooseDisplay(int index);

        List<String> prefLabels();

        int prefIndex();

        void choosePref(int index);

        /** 菜单展开或收起，通知外部放行/收回焦点 */
        void onShown(boolean shown);

        /** 菜单开着时点了面板以外的地方：外部负责把频道菜单叫出来 */
        void onBackgroundTap();
    }

    private static final String[] TITLES = {
            "线路选择", "画面比例", "解码方式", "超时换源",
            "频道管理", "接口设置", "显示设置", "偏好设置"
    };

    private static final int LV_LINE = 0;
    private static final int LV_RATIO = 1;
    private static final int LV_DECODER = 2;
    private static final int LV_TIMEOUT = 3;
    private static final int LV_GROUP = 4;
    private static final int LV_API = 5;
    private static final int LV_DISPLAY = 6;
    private static final int LV_PREF = 7;

    private final Activity act;
    private final Host host;
    private final FrameLayout root;
    private final LinearLayout panel;
    private final LinearLayout subCol;
    private ScrollView subScroll;
    private final LinearLayout mainCol;
    private final List<TextView> mainViews = new ArrayList<>();

    private boolean showing;
    private int curLevel = LV_LINE;
    private boolean focusInSub;

    private static final long AUTO_HIDE_MS = 10000L;
    private final Runnable autoHideTask = new Runnable() {
        @Override
        public void run() {
            hide();
        }
    };

    public MenuOverlay(Activity act, Host host) {
        this.act = act;
        this.host = host;

        root = new FrameLayout(act);
        // 面板后面压一层很淡的暗色，让面板浮起来，画面还能看见
        root.setBackgroundColor(0x40000000);
        root.setVisibility(View.GONE);
        root.setFocusable(false);
        root.setClickable(true);

        panel = new LinearLayout(act);
        panel.setOrientation(LinearLayout.HORIZONTAL);
        panel.setBackgroundResource(R.drawable.panel_bg);
        panel.setPadding(dp(10), dp(12), dp(10), dp(12));
        FrameLayout.LayoutParams plp = new FrameLayout.LayoutParams(
                dp(460), ViewGroup.LayoutParams.WRAP_CONTENT,
                Gravity.END | Gravity.CENTER_VERTICAL);
        plp.rightMargin = dp(20);
        panel.setLayoutParams(plp);
        if (android.os.Build.VERSION.SDK_INT >= 21) {
            panel.setElevation(dp(14));
        }

        subCol = new LinearLayout(act);
        subCol.setOrientation(LinearLayout.VERTICAL);
        subCol.setLayoutParams(new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        // 左列内容可能很长（比如频道管理里几十个分组），套一层滚动，光标走到哪就滚到哪
        subScroll = new ScrollView(act);
        subScroll.setLayoutParams(new LinearLayout.LayoutParams(dp(200), dp(432)));
        subScroll.setVerticalScrollBarEnabled(true);
        subScroll.setScrollBarStyle(View.SCROLLBARS_INSIDE_INSET);
        subScroll.setFocusable(false);
        subScroll.setBackgroundResource(R.drawable.panel_col_bg);
        subScroll.setPadding(dp(4), dp(6), dp(4), dp(6));
        subScroll.addView(subCol);
        // 滚动本身也算“有人在用”，不然翻着翻着就被 10 秒计时收掉了
        if (android.os.Build.VERSION.SDK_INT >= 23) {
            subScroll.setOnScrollChangeListener(new View.OnScrollChangeListener() {
                @Override
                public void onScrollChange(View v, int x, int oldX, int y, int oldY) {
                    resetAutoHide();
                }
            });
        }

        View divider = new View(act);
        divider.setBackgroundColor(0x22FFFFFF);
        LinearLayout.LayoutParams dlp = new LinearLayout.LayoutParams(
                Math.max(1, (int) act.getResources().getDisplayMetrics().density),
                ViewGroup.LayoutParams.MATCH_PARENT);
        dlp.setMargins(dp(8), dp(8), dp(8), dp(8));
        divider.setLayoutParams(dlp);

        mainCol = new LinearLayout(act);
        mainCol.setOrientation(LinearLayout.VERTICAL);
        mainCol.setLayoutParams(new LinearLayout.LayoutParams(dp(220),
                ViewGroup.LayoutParams.WRAP_CONTENT));

        panel.addView(subScroll);
        panel.addView(divider);
        panel.addView(mainCol);
        root.addView(panel);

        buildMain();

        // 点面板以外的地方：先关设置菜单，再把频道菜单叫出来
        root.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                hide();
                host.onBackgroundTap();
            }
        });

        ((ViewGroup) act.findViewById(android.R.id.content)).addView(root);
    }

    public boolean isShowing() {
        return showing;
    }

    public void show() {
        if (showing) {
            return;
        }
        showing = true;
        root.setVisibility(View.VISIBLE);
        host.onShown(true);
        curLevel = LV_LINE;
        buildSub(curLevel);
        focusInSub = false;
        focusMain(curLevel);
        resetAutoHide();
    }

    public void hide() {
        if (!showing) {
            return;
        }
        showing = false;
        root.removeCallbacks(autoHideTask);
        root.setVisibility(View.GONE);
        host.onShown(false);
    }

    public void toggle() {
        if (showing) {
            hide();
        } else {
            show();
        }
    }

    /** 返回键：不管光标在右列还是左列，一次返回就把整个设置菜单收起 */
    public boolean handleBack() {
        if (!showing) {
            return false;
        }
        hide();
        return true;
    }

    /** 左右键：右列 → 子列，子列 → 右列 */
    public boolean handleKey(int keyCode) {
        if (!showing) {
            return false;
        }
        resetAutoHide();
        if (keyCode == KeyEvent.KEYCODE_DPAD_LEFT) {
            focusSub();
            return true;
        }
        if (keyCode == KeyEvent.KEYCODE_DPAD_RIGHT) {
            focusMain(curLevel);
            return true;
        }
        return false;
    }

    /* ---------------- 视图 ---------------- */

    private void buildMain() {
        mainCol.removeAllViews();
        mainViews.clear();
        for (int i = 0; i < TITLES.length; i++) {
            final int lv = i;
            TextView tv = makeItem(TITLES[i]);
            tv.setTextColor(0xFFF2F4F8);
            tv.setOnFocusChangeListener(new View.OnFocusChangeListener() {
                @Override
                public void onFocusChange(View v, boolean hasFocus) {
                    ((TextView) v).setTextColor(hasFocus ? 0xFFFFFFFF : 0xFFF2F4F8);
                    if (hasFocus) {
                        focusInSub = false;
                        curLevel = lv;
                        buildSub(lv);
                        resetAutoHide();
                    }
                }
            });
            tv.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    curLevel = lv;
                    buildSub(lv);
                    focusSub();
                }
            });
            mainViews.add(tv);
            mainCol.addView(tv);
        }
    }

    private void buildSub(int lv) {
        subCol.removeAllViews();
        List<String> labels = subLabels(lv);
        int sel = subSelected(lv);
        if (labels == null || labels.isEmpty()) {
            TextView tv = makeItem("（无）");
            tv.setFocusable(false);
            tv.setTextColor(0xFF888888);
            subCol.addView(tv);
            fitSubHeight();
            return;
        }
        for (int i = 0; i < labels.size(); i++) {
            final int idx = i;
            String text = labels.get(i);
            final boolean current = idx == sel;
            TextView tv = makeItem(current ? "『" + text + "』" : text);
            // 当前生效值的『』用浅蓝标出来；焦点压在它身上时仍要能被蓝底衬白，不然看不清
            tv.setTextColor(current ? 0xFF6FB4FF : 0xFFF2F4F8);
            tv.setOnFocusChangeListener(new View.OnFocusChangeListener() {
                @Override
                public void onFocusChange(View v, boolean hasFocus) {
                    ((TextView) v).setTextColor(hasFocus ? 0xFFFFFFFF
                            : (current ? 0xFF6FB4FF : 0xFFF2F4F8));
                    if (hasFocus) {
                        focusInSub = true;
                        resetAutoHide();
                    }
                }
            });
            tv.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    onSubPick(lv, idx);
                    // 选完刷新左列（『』跟着变），光标留在左列
                    buildSub(lv);
                    focusSubItem(IdxOf(lv));
                }
            });
            subCol.addView(tv);
            if (current) {
                // 记一下，供选完后把焦点放回去
            }
        }
        fitSubHeight();
    }

    /** 左列卡片跟着内容伸缩：项少时不留一大片空黑，项多时封顶 432dp 照旧滚动 */
    private void fitSubHeight() {
        subCol.post(new Runnable() {
            @Override
            public void run() {
                if (subScroll == null || subCol.getHeight() <= 0) {
                    return;
                }
                int max = dp(432);
                int want = Math.min(max, subCol.getHeight() + dp(14));
                ViewGroup.LayoutParams lp = subScroll.getLayoutParams();
                if (lp.height != want) {
                    lp.height = want;
                    subScroll.setLayoutParams(lp);
                }
            }
        });
    }

    private int IdxOf(int lv) {
        int s = subSelected(lv);
        return s < 0 ? 0 : s;
    }

    private List<String> subLabels(int lv) {
        switch (lv) {
            case LV_LINE:
                return host.lineLabels();
            case LV_RATIO:
                return host.ratioLabels();
            case LV_DECODER:
                return host.decoderLabels();
            case LV_TIMEOUT:
                return host.timeoutLabels();
            case LV_GROUP: {
                // 同名台合并那个开关已经挪到「偏好设置」里了，这里只管分组的显示/隐藏
                List<String> out = new ArrayList<>();
                List<String> base = host.groupLabels();
                for (int i = 0; i < base.size(); i++) {
                    out.add((host.isGroupHidden(i) ? "✕ " : "✓ ") + base.get(i));
                }
                return out;
            }
            case LV_API: {
                List<String> out = new ArrayList<>();
                out.add("节目地址（主源 / 备用源）");
                out.add("EPG 接口：" + host.epgLabel());
                out.add("UserAgent / 语音 / 其他");
                out.add("打开完整设置页");
                return out;
            }
            case LV_DISPLAY:
                return host.displayLabels();
            case LV_PREF:
                return host.prefLabels();
            default:
                return null;
        }
    }

    private int subSelected(int lv) {
        switch (lv) {
            case LV_LINE:
                return host.lineIndex();
            case LV_RATIO:
                return host.ratioIndex();
            case LV_DECODER:
                return host.decoderIndex();
            case LV_TIMEOUT:
                return host.timeoutIndex();
            default:
                return -1;
        }
    }

    private void onSubPick(int lv, int idx) {
        resetAutoHide();
        switch (lv) {
            case LV_LINE:
                host.chooseLine(idx);
                break;
            case LV_RATIO:
                host.chooseRatio(idx);
                break;
            case LV_DECODER:
                host.chooseDecoder(idx);
                break;
            case LV_TIMEOUT:
                host.chooseTimeout(idx);
                break;
            case LV_GROUP:
                host.toggleGroup(idx);
                break;
            case LV_API:
                hide();
                host.openSettings();
                break;
            case LV_DISPLAY:
                host.chooseDisplay(idx);
                break;
            case LV_PREF:
                host.choosePref(idx);
                break;
            default:
                break;
        }
    }

    private void focusMain(int lv) {
        if (lv >= 0 && lv < mainViews.size()) {
            final TextView tv = mainViews.get(lv);
            tv.post(new Runnable() {
                @Override
                public void run() {
                    if (showing) {
                        tv.requestFocus();
                    }
                }
            });
        }
    }

    private void focusSub() {
        focusSubItem(IdxOf(curLevel));
    }

    private void focusSubItem(final int pos) {
        if (subCol.getChildCount() == 0) {
            return;
        }
        final View v = subCol.getChildAt(Math.min(Math.max(pos, 0), subCol.getChildCount() - 1));
        v.post(new Runnable() {
            @Override
            public void run() {
                if (showing) {
                    v.requestFocus();
                    focusInSub = true;
                }
            }
        });
    }

    /** 外部按任意键时叫一下，重新数 10 秒 */
    public void noteActivity() {
        if (showing) {
            resetAutoHide();
        }
    }

    /**
     * 菜单开着时，把鼠标滚轮/短促上下轻扫转成左列滚动。
     * dy＞0 表示往下看后面的项（手指往上划、滚轮向下都归到这里）。
     * 返回 true 表示确实滚动过，调用方就不该再拿这次手势去调音量。
     */
    public boolean scrollPanel(int dy) {
        if (!showing || subScroll == null || dy == 0) {
            return false;
        }
        resetAutoHide();
        int before = subScroll.getScrollY();
        subScroll.scrollBy(0, dy);
        return subScroll.getScrollY() != before;
    }

    private void resetAutoHide() {
        root.removeCallbacks(autoHideTask);
        if (showing) {
            root.postDelayed(autoHideTask, AUTO_HIDE_MS);
        }
    }

    private TextView makeItem(String text) {
        TextView tv = new TextView(act);
        tv.setText(text);
        tv.setTextSize(19);
        tv.setTextColor(0xFFF2F4F8);
        tv.setGravity(Gravity.CENTER_VERTICAL);
        tv.setPadding(dp(14), 0, dp(12), 0);
        tv.setSingleLine(true);
        tv.setEllipsize(TextUtils.TruncateAt.END);
        tv.setFocusable(true);
        tv.setBackgroundResource(R.drawable.menu_item);
        LinearLayout.LayoutParams ilp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(50));
        ilp.setMargins(dp(2), dp(1), dp(2), dp(1));
        tv.setLayoutParams(ilp);
        // 鼠标点菜单项也算「有人在用」，10 秒计时从这里重新数
        tv.setOnTouchListener(new View.OnTouchListener() {
            @Override
            public boolean onTouch(View v, android.view.MotionEvent e) {
                if (e.getActionMasked() == android.view.MotionEvent.ACTION_DOWN) {
                    noteActivity();
                }
                return false;
            }
        });
        return tv;
    }

    private int dp(int v) {
        return (int) (v * act.getResources().getDisplayMetrics().density + 0.5f);
    }
}

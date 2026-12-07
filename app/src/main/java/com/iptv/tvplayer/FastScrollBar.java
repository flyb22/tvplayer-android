package com.iptv.tvplayer;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewParent;

import androidx.annotation.Nullable;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;

/**
 * 频道列表右侧的竖向滑块。
 * 手指 / 鼠标按住可以直接拖到任意位置，列表滚动时滑块跟着走。
 */
public class FastScrollBar extends View {

    private RecyclerView target;

    private final Paint trackPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint thumbPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final RectF thumbRect = new RectF();

    private float thumbH = 0f;
    private boolean dragging = false;
    private float dragOffset = 0f;

    private final RecyclerView.OnScrollListener scrollListener = new RecyclerView.OnScrollListener() {
        @Override
        public void onScrolled(RecyclerView rv, int dx, int dy) {
            updateThumb();
        }

        @Override
        public void onScrollStateChanged(RecyclerView rv, int newState) {
            updateThumb();
        }
    };

    public FastScrollBar(Context context) {
        this(context, null);
    }

    public FastScrollBar(Context context, @Nullable AttributeSet attrs) {
        super(context, attrs);
        trackPaint.setColor(0x2EFFFFFF);
        thumbPaint.setColor(0xB36FA8FF);
        setClickable(true);
    }

    public void attach(RecyclerView rv) {
        if (target != null) {
            target.removeOnScrollListener(scrollListener);
        }
        target = rv;
        if (target != null) {
            target.addOnScrollListener(scrollListener);
            target.post(new Runnable() {
                @Override
                public void run() {
                    updateThumb();
                }
            });
        }
    }

    @Override
    protected void onSizeChanged(int w, int h, int oldw, int oldh) {
        super.onSizeChanged(w, h, oldw, oldh);
        updateThumb();
    }

    private float trackTop() {
        return getPaddingTop();
    }

    private float trackBottom() {
        return getHeight() - getPaddingBottom();
    }

    private void updateThumb() {
        if (target == null) {
            return;
        }
        RecyclerView.Adapter<?> a = target.getAdapter();
        int total = a == null ? 0 : a.getItemCount();
        float top = trackTop();
        float usable = trackBottom() - top;
        if (total <= 0 || usable <= 0) {
            thumbH = 0f;
            invalidate();
            return;
        }
        RecyclerView.LayoutManager lm = target.getLayoutManager();
        int first = 0;
        int visible = total;
        if (lm instanceof LinearLayoutManager) {
            LinearLayoutManager llm = (LinearLayoutManager) lm;
            int f = llm.findFirstVisibleItemPosition();
            int l = llm.findLastVisibleItemPosition();
            if (f >= 0) {
                first = f;
                visible = Math.max(1, l - f + 1);
            }
        }
        float ratio = Math.min(1f, (float) visible / (float) total);
        float minH = dp(40);
        thumbH = Math.max(minH, usable * ratio);
        if (thumbH > usable) {
            thumbH = usable;
        }
        float maxTop = usable - thumbH;
        float scrollRatio = total <= 1 ? 0f : (float) first / (float) (total - 1);
        if (scrollRatio < 0f) scrollRatio = 0f;
        if (scrollRatio > 1f) scrollRatio = 1f;
        float y = top + maxTop * scrollRatio;
        float w = Math.min(dp(6), getWidth());
        float cx = getWidth() / 2f;
        thumbRect.set(cx - w / 2f, y, cx + w / 2f, y + thumbH);
        invalidate();
    }

    @Override
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        if (target == null) {
            return;
        }
        float top = trackTop();
        float bottom = trackBottom();
        float cx = getWidth() / 2f;
        canvas.drawRoundRect(new RectF(cx - dp(1), top, cx + dp(1), bottom), dp(1), dp(1), trackPaint);
        if (thumbH <= 0f) {
            return;
        }
        canvas.drawRoundRect(thumbRect, dp(3), dp(3), thumbPaint);
    }

    @Override
    public boolean onTouchEvent(MotionEvent e) {
        if (target == null) {
            return false;
        }
        switch (e.getActionMasked()) {
            case MotionEvent.ACTION_DOWN: {
                dragging = true;
                ViewParent p = getParent();
                if (p != null) {
                    p.requestDisallowInterceptTouchEvent(true);
                }
                if (e.getY() >= thumbRect.top && e.getY() <= thumbRect.bottom) {
                    // 按在滑块上，保持相对位置
                    dragOffset = e.getY() - thumbRect.top;
                } else {
                    // 按在轨道空白处，滑块中心直接过来
                    dragOffset = thumbH / 2f;
                    scrollToY(e.getY());
                }
                setAlpha(1f);
                return true;
            }
            case MotionEvent.ACTION_MOVE: {
                if (dragging) {
                    scrollToY(e.getY() - dragOffset + thumbH / 2f);
                }
                return true;
            }
            case MotionEvent.ACTION_UP:
            case MotionEvent.ACTION_CANCEL: {
                dragging = false;
                return true;
            }
            default:
                return super.onTouchEvent(e);
        }
    }

    /** 把滑块中心挪到 y，换算成列表位置 */
    private void scrollToY(float y) {
        if (target == null) {
            return;
        }
        RecyclerView.Adapter<?> a = target.getAdapter();
        int total = a == null ? 0 : a.getItemCount();
        if (total <= 0) {
            return;
        }
        RecyclerView.LayoutManager lm = target.getLayoutManager();
        if (!(lm instanceof LinearLayoutManager)) {
            return;
        }
        float top = trackTop();
        float usable = trackBottom() - top - thumbH;
        if (usable <= 0f) {
            return;
        }
        float center = y - top - thumbH / 2f;
        float r = center / usable;
        if (r < 0f) r = 0f;
        if (r > 1f) r = 1f;
        int pos = Math.round(r * (total - 1));
        ((LinearLayoutManager) lm).scrollToPositionWithOffset(pos, 0);
        updateThumb();
    }

    private int dp(float v) {
        return (int) (v * getResources().getDisplayMetrics().density + 0.5f);
    }
}

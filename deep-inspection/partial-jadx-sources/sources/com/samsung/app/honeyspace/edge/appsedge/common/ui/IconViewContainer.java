package com.samsung.app.honeyspace.edge.appsedge.common.ui;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Point;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.Rect;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import android.widget.FrameLayout;
import com.honeyspace.ui.common.iconview.IconView;
import com.sec.android.app.launcher.R;
import gi.k;
import n0.g;
import o0.c;

/* JADX INFO: loaded from: classes2.dex */
public final class IconViewContainer extends FrameLayout {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Point f7737e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Bitmap f7738h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Rect f7739i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final Paint f7740j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public IconViewContainer(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, 0);
        k.m(context, "context");
        this.f7737e = new Point();
        Paint paint = new Paint();
        this.f7740j = paint;
        Object obj = g.f17990a;
        paint.setColorFilter(new PorterDuffColorFilter(c.a(context, R.color.edge_panel_drag_outline_color), PorterDuff.Mode.MULTIPLY));
        paint.setAlpha(76);
    }

    public final IconView getIconView() {
        View childAt = getChildAt(0);
        if (childAt instanceof IconView) {
            return (IconView) childAt;
        }
        return null;
    }

    public final Point getLastTouchPoint() {
        return this.f7737e;
    }

    @Override // android.view.View
    public final void onDraw(Canvas canvas) {
        k.m(canvas, "canvas");
        super.onDraw(canvas);
        Bitmap bitmap = this.f7738h;
        if (bitmap == null || bitmap.isRecycled()) {
            return;
        }
        Rect rect = this.f7739i;
        if (rect != null) {
            canvas.drawBitmap(bitmap, (Rect) null, rect, this.f7740j);
        } else {
            k.Z("outlineRect");
            throw null;
        }
    }

    @Override // android.view.ViewGroup
    public final boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        if (motionEvent != null) {
            if (motionEvent.getPointerCount() > 1) {
                return true;
            }
            int action = motionEvent.getAction();
            if (action == 0 || action == 2) {
                Point point = this.f7737e;
                point.x = (int) motionEvent.getX();
                point.y = (int) motionEvent.getY();
            }
        }
        return super.onInterceptTouchEvent(motionEvent);
    }
}

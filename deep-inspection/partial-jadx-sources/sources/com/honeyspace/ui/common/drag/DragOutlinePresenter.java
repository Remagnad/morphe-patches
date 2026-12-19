package com.honeyspace.ui.common.drag;

import android.animation.ValueAnimator;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Point;
import android.graphics.Rect;
import com.honeyspace.common.utils.ExtensionFloat;
import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class DragOutlinePresenter {
    public static final Companion Companion = new Companion(null);
    private static final long DRAG_OUTLINE_FADE_IN_OUT_DURATION_MS = 200;
    private static final float HIDE_ALPHA = 0.0f;
    private static final int MAX_OPAQUE = 255;
    private static final float SHOW_ALPHA = 1.0f;
    private ValueAnimator animator;
    private float bgAlpha;
    private Bitmap outlineBitmap;
    private Point outlineCenter;
    private Paint outlinePaint;
    private Rect outlineRect;
    private final um.a updateCallback;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    public DragOutlinePresenter(um.a aVar, Bitmap bitmap) {
        k.m(aVar, "updateCallback");
        this.updateCallback = aVar;
        this.outlineBitmap = bitmap;
        this.outlineCenter = new Point(0, 0);
        this.outlineRect = new Rect(0, 0, 0, 0);
        this.outlinePaint = new Paint();
        this.animator = new ValueAnimator();
    }

    private final void animate(float f10, float f11, boolean z2) {
        if (this.animator.isRunning()) {
            this.animator.cancel();
        }
        if (!z2) {
            this.bgAlpha = f11;
            this.updateCallback.mo181invoke();
            return;
        }
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        valueAnimatorOfFloat.setDuration(getFadeInOutRemainedPlayTime(f10, f11));
        valueAnimatorOfFloat.addUpdateListener(new a(this, f11, f10, 0));
        valueAnimatorOfFloat.start();
        this.animator = valueAnimatorOfFloat;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void animate$lambda$1$lambda$0(DragOutlinePresenter dragOutlinePresenter, float f10, float f11, ValueAnimator valueAnimator) {
        k.m(dragOutlinePresenter, "this$0");
        dragOutlinePresenter.bgAlpha = (ExtensionFloat.INSTANCE.comp(valueAnimator.getAnimatedFraction()) * f11) + (valueAnimator.getAnimatedFraction() * f10);
        dragOutlinePresenter.updateCallback.mo181invoke();
    }

    private final long getFadeInOutRemainedPlayTime(float f10, float f11) {
        if (f11 == 1.0f) {
            f10 = ExtensionFloat.INSTANCE.comp(f10);
        }
        return (long) (200 * f10);
    }

    public static /* synthetic */ void hide$default(DragOutlinePresenter dragOutlinePresenter, boolean z2, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            z2 = true;
        }
        dragOutlinePresenter.hide(z2);
    }

    public static /* synthetic */ void show$default(DragOutlinePresenter dragOutlinePresenter, Bitmap bitmap, Point point, boolean z2, int i6, Object obj) {
        if ((i6 & 4) != 0) {
            z2 = true;
        }
        dragOutlinePresenter.show(bitmap, point, z2);
    }

    public final void clear() {
        Bitmap bitmap = this.outlineBitmap;
        if (bitmap != null) {
            bitmap.recycle();
        }
        this.outlineBitmap = null;
    }

    public final DragOutlinePresenter clone() {
        um.a aVar = this.updateCallback;
        Bitmap bitmap = this.outlineBitmap;
        DragOutlinePresenter dragOutlinePresenter = new DragOutlinePresenter(aVar, bitmap != null ? bitmap.copy(Bitmap.Config.ARGB_8888, true) : null);
        dragOutlinePresenter.bgAlpha = this.bgAlpha;
        dragOutlinePresenter.outlineCenter = this.outlineCenter;
        dragOutlinePresenter.outlineRect = this.outlineRect;
        return dragOutlinePresenter;
    }

    public final void hide(boolean z2) {
        animate(this.bgAlpha, 0.0f, z2);
    }

    public final boolean isShown() {
        return !(this.bgAlpha == 0.0f);
    }

    public final void show(Bitmap bitmap, Point point, boolean z2) {
        k.m(point, "center");
        this.outlineBitmap = bitmap;
        this.outlineCenter = point;
        int i6 = this.outlineCenter.x;
        Bitmap bitmap2 = this.outlineBitmap;
        int width = i6 - ((bitmap2 != null ? bitmap2.getWidth() : 0) / 2);
        int i10 = this.outlineCenter.y;
        Bitmap bitmap3 = this.outlineBitmap;
        int height = i10 - ((bitmap3 != null ? bitmap3.getHeight() : 0) / 2);
        int i11 = this.outlineCenter.x;
        Bitmap bitmap4 = this.outlineBitmap;
        int width2 = ((bitmap4 != null ? bitmap4.getWidth() : 0) / 2) + i11;
        int i12 = this.outlineCenter.y;
        Bitmap bitmap5 = this.outlineBitmap;
        this.outlineRect = new Rect(width, height, width2, ((bitmap5 != null ? bitmap5.getHeight() : 0) / 2) + i12);
        animate(this.bgAlpha, 1.0f, z2);
    }

    public final void update(Canvas canvas) {
        k.m(canvas, "canvas");
        Bitmap bitmap = this.outlineBitmap;
        if (bitmap == null || bitmap.isRecycled()) {
            return;
        }
        this.outlinePaint.setAlpha((int) (255 * this.bgAlpha));
        canvas.drawBitmap(bitmap, (Rect) null, this.outlineRect, this.outlinePaint);
    }
}

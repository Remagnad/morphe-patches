package com.android.systemui.shared.pip;

import android.graphics.Matrix;
import android.graphics.Rect;
import android.graphics.RectF;
import android.view.Choreographer;
import android.view.SurfaceControl;
import android.window.PictureInPictureSurfaceTransaction;

/* JADX INFO: loaded from: classes.dex */
public class PipSurfaceTransactionHelper {
    private final int mCornerRadius;
    private final int mShadowRadius;
    private final Matrix mTmpTransform = new Matrix();
    private final float[] mTmpFloat9 = new float[9];
    private final RectF mTmpSourceRectF = new RectF();
    private final RectF mTmpDestinationRectF = new RectF();
    private final Rect mTmpDestinationRect = new Rect();

    public PipSurfaceTransactionHelper(int i6, int i10) {
        this.mCornerRadius = i6;
        this.mShadowRadius = i10;
    }

    private float getScaledCornerRadius(Rect rect, Rect rect2) {
        return this.mCornerRadius * ((float) (Math.hypot(rect.width(), rect.height()) / Math.hypot(rect2.width(), rect2.height())));
    }

    private static PictureInPictureSurfaceTransaction newPipSurfaceTransaction(float f10, float f11, float[] fArr, float f12, float f13, float f14, Rect rect) {
        return new PictureInPictureSurfaceTransaction.Builder().setPosition(f10, f11).setTransform(fArr, f12).setCornerRadius(f13).setShadowRadius(f14).setWindowCrop(rect).build();
    }

    public static SurfaceControl.Transaction newSurfaceControlTransaction() {
        SurfaceControl.Transaction transaction = new SurfaceControl.Transaction();
        transaction.setFrameTimelineVsync(Choreographer.getInstance().getVsyncId());
        return transaction;
    }

    public PictureInPictureSurfaceTransaction scale(SurfaceControl.Transaction transaction, SurfaceControl surfaceControl, Rect rect, Rect rect2) {
        float f10 = rect2.left;
        float f11 = rect2.top;
        this.mTmpSourceRectF.set(rect);
        this.mTmpDestinationRectF.set(rect2);
        this.mTmpDestinationRectF.offsetTo(0.0f, 0.0f);
        this.mTmpTransform.setRectToRect(this.mTmpSourceRectF, this.mTmpDestinationRectF, Matrix.ScaleToFit.FILL);
        float scaledCornerRadius = getScaledCornerRadius(rect, rect2);
        transaction.setMatrix(surfaceControl, this.mTmpTransform, this.mTmpFloat9).setPosition(surfaceControl, f10, f11).setCornerRadius(surfaceControl, scaledCornerRadius).setShadowRadius(surfaceControl, this.mShadowRadius);
        return newPipSurfaceTransaction(f10, f11, this.mTmpFloat9, 0.0f, scaledCornerRadius, this.mShadowRadius, rect);
    }

    public PictureInPictureSurfaceTransaction scaleAndCrop(SurfaceControl.Transaction transaction, SurfaceControl surfaceControl, Rect rect, Rect rect2, Rect rect3, Rect rect4, float f10) {
        float fMax;
        float fHeight;
        int iHeight;
        float fHeight2;
        int iHeight2;
        this.mTmpSourceRectF.set(rect2);
        this.mTmpDestinationRect.set(rect2);
        this.mTmpDestinationRect.inset(rect4);
        if (rect.isEmpty() || rect.width() == rect2.width()) {
            fMax = Math.max(rect3.width() / rect2.width(), rect3.height() / rect2.height());
        } else {
            if (rect.width() <= rect.height()) {
                fHeight = rect3.width();
                iHeight = rect.width();
            } else {
                fHeight = rect3.height();
                iHeight = rect.height();
            }
            float f11 = fHeight / iHeight;
            if (rect.width() <= rect.height()) {
                fHeight2 = rect3.width();
                iHeight2 = rect2.width();
            } else {
                fHeight2 = rect3.height();
                iHeight2 = rect2.height();
            }
            fMax = (f10 * f11) + ((1.0f - f10) * (fHeight2 / iHeight2));
        }
        float f12 = rect3.left - ((rect4.left + rect2.left) * fMax);
        float f13 = rect3.top - ((rect4.top + rect2.top) * fMax);
        this.mTmpTransform.setScale(fMax, fMax);
        float scaledCornerRadius = getScaledCornerRadius(this.mTmpDestinationRect, rect3);
        transaction.setMatrix(surfaceControl, this.mTmpTransform, this.mTmpFloat9).setCrop(surfaceControl, this.mTmpDestinationRect).setPosition(surfaceControl, f12, f13).setCornerRadius(surfaceControl, scaledCornerRadius).setShadowRadius(surfaceControl, this.mShadowRadius);
        return newPipSurfaceTransaction(f12, f13, this.mTmpFloat9, 0.0f, scaledCornerRadius, this.mShadowRadius, this.mTmpDestinationRect);
    }

    public PictureInPictureSurfaceTransaction scaleAndRotate(SurfaceControl.Transaction transaction, SurfaceControl surfaceControl, Rect rect, Rect rect2, Rect rect3, float f10, float f11, float f12) {
        float fHeight;
        int iHeight;
        float f13;
        float f14;
        this.mTmpSourceRectF.set(rect);
        this.mTmpDestinationRect.set(rect);
        this.mTmpDestinationRect.inset(rect3);
        if (rect.width() <= rect.height()) {
            fHeight = rect2.width();
            iHeight = rect.width();
        } else {
            fHeight = rect2.height();
            iHeight = rect.height();
        }
        float f15 = fHeight / iHeight;
        this.mTmpTransform.setRotate(f10, 0.0f, 0.0f);
        this.mTmpTransform.postScale(f15, f15);
        float scaledCornerRadius = getScaledCornerRadius(this.mTmpDestinationRect, rect2);
        if (f10 < 0.0f) {
            f13 = (rect3.top * f15) + f11;
            f14 = (rect3.left * f15) + f12;
        } else {
            f13 = f11 - (rect3.top * f15);
            f14 = f12 - (rect3.left * f15);
        }
        transaction.setMatrix(surfaceControl, this.mTmpTransform, this.mTmpFloat9).setCrop(surfaceControl, this.mTmpDestinationRect).setPosition(surfaceControl, f13, f14).setCornerRadius(surfaceControl, scaledCornerRadius).setShadowRadius(surfaceControl, this.mShadowRadius);
        return newPipSurfaceTransaction(f13, f14, this.mTmpFloat9, f10, scaledCornerRadius, this.mShadowRadius, this.mTmpDestinationRect);
    }

    public PictureInPictureSurfaceTransaction scale(SurfaceControl.Transaction transaction, SurfaceControl surfaceControl, Rect rect, Rect rect2, float f10, float f11, float f12) {
        this.mTmpSourceRectF.set(rect);
        this.mTmpDestinationRectF.set(rect2);
        this.mTmpDestinationRectF.offsetTo(0.0f, 0.0f);
        this.mTmpTransform.setRectToRect(this.mTmpSourceRectF, this.mTmpDestinationRectF, Matrix.ScaleToFit.FILL);
        this.mTmpTransform.postRotate(f10, 0.0f, 0.0f);
        float scaledCornerRadius = getScaledCornerRadius(rect, rect2);
        transaction.setMatrix(surfaceControl, this.mTmpTransform, this.mTmpFloat9).setPosition(surfaceControl, f11, f12).setCornerRadius(surfaceControl, scaledCornerRadius).setShadowRadius(surfaceControl, this.mShadowRadius);
        return newPipSurfaceTransaction(f11, f12, this.mTmpFloat9, f10, scaledCornerRadius, this.mShadowRadius, rect);
    }
}

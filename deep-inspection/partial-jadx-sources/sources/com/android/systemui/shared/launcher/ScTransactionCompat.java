package com.android.systemui.shared.launcher;

import android.graphics.Matrix;
import android.graphics.Rect;
import android.os.IBinder;
import android.view.SurfaceControl;

/* JADX INFO: loaded from: classes.dex */
public class ScTransactionCompat {
    public final SurfaceControl.Transaction mTransaction;

    public ScTransactionCompat() {
        this.mTransaction = new SurfaceControl.Transaction();
    }

    public static IBinder getDefaultApplyToken() {
        return SurfaceControl.Transaction.getDefaultApplyToken();
    }

    public static void setDefaultApplyToken(IBinder iBinder) {
        SurfaceControl.Transaction.setDefaultApplyToken(iBinder);
    }

    public void apply() {
        this.mTransaction.apply();
    }

    public void close() {
        this.mTransaction.close();
    }

    public ScTransactionCompat hide(SurfaceControl surfaceControl) {
        this.mTransaction.hide(surfaceControl);
        return this;
    }

    public ScTransactionCompat remove(SurfaceControl surfaceControl) {
        this.mTransaction.remove(surfaceControl);
        return this;
    }

    public ScTransactionCompat reparent(SurfaceControl surfaceControl, SurfaceControl surfaceControl2) {
        this.mTransaction.reparent(surfaceControl, surfaceControl2);
        return this;
    }

    public ScTransactionCompat setAlpha(SurfaceControl surfaceControl, float f10) {
        this.mTransaction.setAlpha(surfaceControl, f10);
        return this;
    }

    public ScTransactionCompat setAnimationTransaction() {
        this.mTransaction.setAnimationTransaction();
        return this;
    }

    public ScTransactionCompat setBackgroundBlurRadius(SurfaceControl surfaceControl, int i6) {
        this.mTransaction.setBackgroundBlurRadius(surfaceControl, i6);
        return this;
    }

    public ScTransactionCompat setColor(SurfaceControl surfaceControl, float[] fArr) {
        this.mTransaction.setColor(surfaceControl, fArr);
        return this;
    }

    public ScTransactionCompat setCornerRadius(SurfaceControl surfaceControl, float f10) {
        this.mTransaction.setCornerRadius(surfaceControl, f10);
        return this;
    }

    public ScTransactionCompat setEarlyWakeupEnd() {
        this.mTransaction.setEarlyWakeupEnd();
        return this;
    }

    public ScTransactionCompat setEarlyWakeupStart() {
        this.mTransaction.setEarlyWakeupStart();
        return this;
    }

    public ScTransactionCompat setLayer(SurfaceControl surfaceControl, int i6) {
        this.mTransaction.setLayer(surfaceControl, i6);
        return this;
    }

    public ScTransactionCompat setMatrix(SurfaceControl surfaceControl, Matrix matrix, float[] fArr) {
        this.mTransaction.setMatrix(surfaceControl, matrix, fArr);
        return this;
    }

    public ScTransactionCompat setOpaque(SurfaceControl surfaceControl, boolean z2) {
        this.mTransaction.setOpaque(surfaceControl, z2);
        return this;
    }

    public ScTransactionCompat setPosition(SurfaceControl surfaceControl, float f10, float f11) {
        this.mTransaction.setPosition(surfaceControl, f10, f11);
        return this;
    }

    public ScTransactionCompat setScale(SurfaceControl surfaceControl, float f10, float f11) {
        this.mTransaction.setScale(surfaceControl, f10, f11);
        return this;
    }

    public ScTransactionCompat setShadowRadius(SurfaceControl surfaceControl, float f10) {
        this.mTransaction.setShadowRadius(surfaceControl, f10);
        return this;
    }

    public ScTransactionCompat setVisibility(SurfaceControl surfaceControl, boolean z2) {
        this.mTransaction.setVisibility(surfaceControl, z2);
        return this;
    }

    public ScTransactionCompat setWindowCrop(SurfaceControl surfaceControl, Rect rect) {
        this.mTransaction.setWindowCrop(surfaceControl, rect);
        return this;
    }

    public ScTransactionCompat show(SurfaceControl surfaceControl) {
        this.mTransaction.show(surfaceControl);
        return this;
    }

    public ScTransactionCompat(SurfaceControl.Transaction transaction) {
        this.mTransaction = transaction;
    }
}

package com.honeyspace.transition.delegate;

import android.graphics.Matrix;
import android.graphics.RectF;
import com.honeyspace.transition.floating.FloatingIconView;
import kotlin.jvm.internal.k;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public final class AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$runner$1$onUpdate$updater$1 extends k implements um.c {
    final /* synthetic */ FloatingIconView $fiv;
    final /* synthetic */ float $fivAlpha;
    final /* synthetic */ float $progress;
    final /* synthetic */ Matrix $windowToHomeMatrix;
    final /* synthetic */ AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$runner$1 this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$runner$1$onUpdate$updater$1(Matrix matrix, FloatingIconView floatingIconView, float f10, float f11, AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$runner$1 appCloseAnimationDelegate$createIconClosingWindowAnimators$3$runner$1) {
        super(1);
        this.$windowToHomeMatrix = matrix;
        this.$fiv = floatingIconView;
        this.$fivAlpha = f10;
        this.$progress = f11;
        this.this$0 = appCloseAnimationDelegate$createIconClosingWindowAnimators$3$runner$1;
    }

    @Override // um.c
    public /* bridge */ /* synthetic */ Object invoke(Object obj) {
        invoke((RectF) obj);
        return n.f17980a;
    }

    public final void invoke(RectF rectF) {
        gi.k.m(rectF, "animatedRect");
        RectF rectF2 = new RectF();
        this.$windowToHomeMatrix.mapRect(rectF2, rectF);
        FloatingIconView floatingIconView = this.$fiv;
        float f10 = this.$fivAlpha;
        float f11 = this.$progress;
        floatingIconView.update(f10, rectF2, f11, 0.9f, this.this$0.getCornerRadius(f11), false);
        super/*com.honeyspace.transition.delegate.AppCloseAnimationDelegate.SpringAnimRunner*/.onUpdate(rectF, this.$progress);
    }
}

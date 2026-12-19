package com.honeyspace.transition.delegate;

import android.graphics.Matrix;
import android.graphics.RectF;
import com.honeyspace.transition.floating.FloatingWidgetView;
import kotlin.jvm.internal.k;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public final class AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$runner$1$onUpdate$1 extends k implements um.c {
    final /* synthetic */ float $fallbackBackgroundAlpha;
    final /* synthetic */ float $floatingWidgetAlpha;
    final /* synthetic */ float $foregroundAlpha;
    final /* synthetic */ FloatingWidgetView $fwv;
    final /* synthetic */ float $progress;
    final /* synthetic */ Matrix $windowToHomeMatrix;
    final /* synthetic */ AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$runner$1 this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$runner$1$onUpdate$1(Matrix matrix, FloatingWidgetView floatingWidgetView, float f10, float f11, float f12, float f13, AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$runner$1 appCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$runner$1) {
        super(1);
        this.$windowToHomeMatrix = matrix;
        this.$fwv = floatingWidgetView;
        this.$floatingWidgetAlpha = f10;
        this.$foregroundAlpha = f11;
        this.$fallbackBackgroundAlpha = f12;
        this.$progress = f13;
        this.this$0 = appCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$runner$1;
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
        this.$fwv.update(rectF2, this.$floatingWidgetAlpha, this.$foregroundAlpha, this.$fallbackBackgroundAlpha, 1 - this.$progress);
        super/*com.honeyspace.transition.delegate.AppCloseAnimationDelegate.SpringAnimRunner*/.onUpdate(rectF, this.$progress);
    }
}

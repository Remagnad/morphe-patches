package com.honeyspace.transition.delegate;

import android.graphics.Matrix;
import android.graphics.RectF;
import android.view.RemoteAnimationTarget;
import android.view.View;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.transition.floating.FloatingWidgetView;
import com.honeyspace.transition.utils.TransitionUtils;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$runner$1 extends AppCloseAnimationDelegate.SpringAnimRunner {
    final /* synthetic */ float $floatingWidgetAlpha;
    final /* synthetic */ FloatingWidgetView $fwv;
    final /* synthetic */ Matrix $windowToHomeMatrix;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$runner$1(AppCloseAnimationDelegate appCloseAnimationDelegate, View view, RemoteAnimationTarget[] remoteAnimationTargetArr, RectF rectF, float f10, Matrix matrix, FloatingWidgetView floatingWidgetView, float f11, float f12) {
        super(appCloseAnimationDelegate, view, remoteAnimationTargetArr, null, rectF, null, f10, f12, true, 0.0f, 272, null);
        this.$windowToHomeMatrix = matrix;
        this.$fwv = floatingWidgetView;
        this.$floatingWidgetAlpha = f11;
    }

    @Override // com.honeyspace.transition.delegate.AppCloseAnimationDelegate.SpringAnimRunner, com.honeyspace.transition.anim.RectFSpringAnim.OnUpdateListener
    public void onUpdate(RectF rectF, float f10) {
        TransitionUtils.Companion companion = TransitionUtils.Companion;
        AppTransitionParams.TransitionParams.Companion companion2 = AppTransitionParams.TransitionParams.Companion;
        float fMapBoundToRange = 1 - companion.mapBoundToRange(f10, 0.0f, 0.9f, 0.0f, 1.0f, companion2.getEXAGGERATED_EASE());
        float fMapBoundToRange2 = companion.mapBoundToRange(f10, 0.3f, 1.0f, 0.0f, 1.0f, companion2.getEXAGGERATED_EASE());
        TopTasksDrawManager.Companion companion3 = TopTasksDrawManager.Companion;
        TopTasksDrawManager.Companion.repeatOnUpdate$default(companion3, new AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$runner$1$onUpdate$1(this.$windowToHomeMatrix, this.$fwv, this.$floatingWidgetAlpha, fMapBoundToRange2, fMapBoundToRange, f10, this), null, 2, null);
        k.j(rectF);
        companion3.animateToFinalPosition(rectF);
    }
}

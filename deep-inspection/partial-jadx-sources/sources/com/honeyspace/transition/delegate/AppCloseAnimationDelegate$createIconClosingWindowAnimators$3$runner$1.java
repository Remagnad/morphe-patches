package com.honeyspace.transition.delegate;

import android.graphics.Matrix;
import android.graphics.RectF;
import android.view.RemoteAnimationTarget;
import android.view.View;
import com.honeyspace.transition.floating.FloatingIconView;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$runner$1 extends AppCloseAnimationDelegate.SpringAnimRunner {
    final /* synthetic */ FloatingIconView $fiv;
    final /* synthetic */ float $fivAlpha;
    final /* synthetic */ boolean $isCancelAnim;
    final /* synthetic */ Matrix $windowToHomeMatrix;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$runner$1(AppCloseAnimationDelegate appCloseAnimationDelegate, View view, RemoteAnimationTarget[] remoteAnimationTargetArr, RemoteAnimationTarget[] remoteAnimationTargetArr2, RectF rectF, RectF rectF2, float f10, boolean z2, Matrix matrix, FloatingIconView floatingIconView, float f11) {
        super(appCloseAnimationDelegate, view, remoteAnimationTargetArr, remoteAnimationTargetArr2, rectF, rectF2, f10, 0.0f, false, 0.9f, 192, null);
        this.$isCancelAnim = z2;
        this.$windowToHomeMatrix = matrix;
        this.$fiv = floatingIconView;
        this.$fivAlpha = f11;
    }

    @Override // com.honeyspace.transition.delegate.AppCloseAnimationDelegate.SpringAnimRunner, com.honeyspace.transition.anim.RectFSpringAnim.OnUpdateListener
    public void onUpdate(RectF rectF, float f10) {
        AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$runner$1$onUpdate$updater$1 appCloseAnimationDelegate$createIconClosingWindowAnimators$3$runner$1$onUpdate$updater$1 = new AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$runner$1$onUpdate$updater$1(this.$windowToHomeMatrix, this.$fiv, this.$fivAlpha, f10, this);
        if (this.$isCancelAnim) {
            k.j(rectF);
            appCloseAnimationDelegate$createIconClosingWindowAnimators$3$runner$1$onUpdate$updater$1.invoke((Object) rectF);
        } else {
            TopTasksDrawManager.Companion companion = TopTasksDrawManager.Companion;
            TopTasksDrawManager.Companion.repeatOnUpdate$default(companion, appCloseAnimationDelegate$createIconClosingWindowAnimators$3$runner$1$onUpdate$updater$1, null, 2, null);
            k.j(rectF);
            companion.animateToFinalPosition(rectF);
        }
    }
}

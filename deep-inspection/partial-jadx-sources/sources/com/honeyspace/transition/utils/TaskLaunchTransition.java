package com.honeyspace.transition.utils;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Matrix;
import android.graphics.Rect;
import android.graphics.RectF;
import android.util.Property;
import android.view.RemoteAnimationTarget;
import android.view.SurfaceControl;
import android.view.View;
import com.android.systemui.shared.system.QuickStepContract;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.transition.anim.Interpolators;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.transition.remote.RemoteAnimationTargets;
import com.honeyspace.ui.common.taskScene.TaskSceneExtensionKt;
import com.honeyspace.ui.common.util.RangeMapperUtils;
import com.samsung.android.util.InterpolatorUtils;
import gi.k;
import m6.j;

/* JADX INFO: loaded from: classes.dex */
public final class TaskLaunchTransition implements LogTag {
    private static final float ALPHA_BOUND = 0.2f;
    private static float finalWindowRadius;
    private static float initialWindowRadius;
    public static final TaskLaunchTransition INSTANCE = new TaskLaunchTransition();
    private static final String tag = "TaskLaunchTransition";
    private static Rect cropRect = new Rect();
    private static final Matrix matrix = new Matrix();
    private static float leashAlpha = 1.0f;

    private TaskLaunchTransition() {
    }

    private final SurfaceTransaction createSurfaceParams(RemoteAnimationTargets remoteAnimationTargets, float f10) {
        SurfaceTransaction surfaceTransaction = new SurfaceTransaction();
        RemoteAnimationTarget[] unfilteredApps = remoteAnimationTargets.getUnfilteredApps();
        int length = unfilteredApps != null ? unfilteredApps.length : 0;
        for (int i6 = 0; i6 < length; i6++) {
            RemoteAnimationTarget[] unfilteredApps2 = remoteAnimationTargets.getUnfilteredApps();
            k.j(unfilteredApps2);
            RemoteAnimationTarget remoteAnimationTarget = unfilteredApps2[i6];
            SurfaceControl surfaceControl = remoteAnimationTarget.leash;
            k.l(surfaceControl, "app.leash");
            SurfaceTransaction.SurfaceProperties surfacePropertiesForSurface = surfaceTransaction.forSurface(surfaceControl);
            if (remoteAnimationTarget.mode == remoteAnimationTargets.getTargetMode()) {
                surfacePropertiesForSurface.setAlpha(leashAlpha);
                onBuildTargetParams(surfacePropertiesForSurface, f10);
                if (remoteAnimationTarget.windowConfiguration.getActivityType() == 2) {
                    SurfaceControl surfaceControl2 = remoteAnimationTarget.leash;
                    k.l(surfaceControl2, "app.leash");
                    surfaceTransaction.forSurface(surfaceControl2).setLayer(Integer.MIN_VALUE);
                } else {
                    SurfaceControl surfaceControl3 = remoteAnimationTarget.leash;
                    k.l(surfaceControl3, "app.leash");
                    surfaceTransaction.forSurface(surfaceControl3).setLayer(Integer.MAX_VALUE);
                }
            }
        }
        return surfaceTransaction;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void createTaskLeashAnimator$lambda$0(um.c cVar, RectF rectF, RectF rectF2, RectF rectF3, RectF rectF4, SurfaceTransactionApplier surfaceTransactionApplier, RemoteAnimationTargets remoteAnimationTargets, ValueAnimator valueAnimator) {
        k.m(cVar, "$progressCallback");
        k.m(rectF, "$sceneBound");
        k.m(rectF2, "$startBound");
        k.m(rectF3, "$clipInsets");
        k.m(rectF4, "$localBound");
        k.m(surfaceTransactionApplier, "$applier");
        k.m(remoteAnimationTargets, "$targets");
        valueAnimator.setInterpolator(InterpolatorUtils.SINE_IN_OUT_80);
        Object animatedValue = valueAnimator.getAnimatedValue();
        k.k(animatedValue, "null cannot be cast to non-null type kotlin.Float");
        float fFloatValue = ((Float) animatedValue).floatValue();
        cVar.invoke(Float.valueOf(fFloatValue));
        RangeMapperUtils rangeMapperUtils = RangeMapperUtils.INSTANCE;
        RectF rectFMapRange = rangeMapperUtils.mapRange(fFloatValue, rectF, rectF2);
        Rect rect = TaskSceneExtensionKt.toRect(TaskSceneExtensionKt.inset(rectF4, rangeMapperUtils.mapRange(fFloatValue, rectF3, new RectF())));
        cropRect = rect;
        if (rect.width() < 0) {
            return;
        }
        matrix.setRectToRect(new RectF(cropRect), rectFMapRange, Matrix.ScaleToFit.FILL);
        TaskLaunchTransition taskLaunchTransition = INSTANCE;
        Object animatedValue2 = valueAnimator.getAnimatedValue();
        k.k(animatedValue2, "null cannot be cast to non-null type kotlin.Float");
        surfaceTransactionApplier.scheduleApply(taskLaunchTransition.createSurfaceParams(remoteAnimationTargets, ((Float) animatedValue2).floatValue()));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void createTaskLeashAnimator$lambda$1(ValueAnimator valueAnimator) {
        Object animatedValue = valueAnimator.getAnimatedValue();
        k.k(animatedValue, "null cannot be cast to non-null type kotlin.Float");
        leashAlpha = ((Float) animatedValue).floatValue();
    }

    private final void onBuildTargetParams(SurfaceTransaction.SurfaceProperties surfaceProperties, float f10) {
        surfaceProperties.setMatrix(matrix).setWindowCrop(cropRect).setCornerRadius(TransitionUtils.Companion.mapRange(f10, initialWindowRadius, finalWindowRadius));
    }

    public final Animator createTaskLeashAnimator(View view, final um.c cVar, float f10, final RemoteAnimationTargets remoteAnimationTargets, final SurfaceTransactionApplier surfaceTransactionApplier, final RectF rectF, final RectF rectF2, final RectF rectF3, final RectF rectF4, boolean z2, int i6, RectF rectF5) {
        k.m(view, "targetView");
        k.m(cVar, "progressCallback");
        k.m(remoteAnimationTargets, "targets");
        k.m(surfaceTransactionApplier, "applier");
        k.m(rectF, "sceneBound");
        k.m(rectF2, "startBound");
        k.m(rectF3, "localBound");
        k.m(rectF4, "clipInsets");
        k.m(rectF5, "windowTargetBounds");
        Context context = view.getContext();
        initialWindowRadius = f10;
        finalWindowRadius = QuickStepContract.getWindowCornerRadius(context);
        k.l(context, "context");
        if (!TaskSceneExtensionKt.isLargeDisplay(context) && i6 != 0) {
            TransitionUtils.Companion companion = TransitionUtils.Companion;
            companion.transformMatrix(rectF5, i6).mapRect(rectF);
            companion.transformMatrix(rectF5, i6).mapRect(rectF2);
        }
        LogTagBuildersKt.info(this, "isRealSnapshot: " + z2 + ", initWindowRadius: " + f10 + ", finalWindowRadius: " + finalWindowRadius + ", rotationDelta: " + i6 + ", sceneBound: " + rectF + ", startBound: " + rectF2 + ", localBound: " + rectF3 + ", clipInsets: " + rectF4);
        int i10 = 2;
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        valueAnimatorOfFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.honeyspace.transition.utils.d
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                TaskLaunchTransition.createTaskLeashAnimator$lambda$0(cVar, rectF, rectF2, rectF4, rectF3, surfaceTransactionApplier, remoteAnimationTargets, valueAnimator);
            }
        });
        valueAnimatorOfFloat.addListener(new AnimatorListenerAdapter() { // from class: com.honeyspace.transition.utils.TaskLaunchTransition.createTaskLeashAnimator.2
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                k.m(animator, "animation");
                cVar.invoke(Float.valueOf(0.0f));
            }
        });
        AnimatorSet animatorSet = new AnimatorSet();
        animatorSet.play(valueAnimatorOfFloat);
        Property property = View.ALPHA;
        float[] fArr = new float[2];
        fArr[0] = 1.0f;
        fArr[1] = z2 ? 0.0f : 1.0f;
        ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(view, (Property<View, Float>) property, fArr);
        Interpolators interpolators = Interpolators.INSTANCE;
        AppTransitionParams.TransitionParams.Companion companion2 = AppTransitionParams.TransitionParams.Companion;
        objectAnimatorOfFloat.setInterpolator(interpolators.clampToProgress(companion2.getLINEAR(), 0.2f, 1.0f));
        animatorSet.play(objectAnimatorOfFloat);
        float[] fArr2 = new float[2];
        fArr2[0] = 0.0f;
        fArr2[1] = z2 ? 1.0f : 0.0f;
        ValueAnimator valueAnimatorOfFloat2 = ValueAnimator.ofFloat(fArr2);
        valueAnimatorOfFloat2.setInterpolator(interpolators.clampToProgress(companion2.getLINEAR(), 0.0f, 0.2f));
        valueAnimatorOfFloat2.addUpdateListener(new j(i10));
        animatorSet.play(valueAnimatorOfFloat2);
        return animatorSet;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return tag;
    }
}

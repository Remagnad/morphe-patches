package com.honeyspace.gesture.recentsanimation;

import android.animation.Animator;
import android.animation.ValueAnimator;
import android.graphics.Insets;
import android.graphics.PointF;
import android.graphics.Rect;
import android.graphics.RectF;
import android.view.RemoteAnimationTarget;
import android.view.SurfaceControl;
import android.view.View;
import com.android.systemui.shared.launcher.ScTransactionCompat;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.transition.remote.RemoteAnimationTargets;
import com.honeyspace.transition.utils.ReleaseCheck;
import com.honeyspace.transition.utils.SurfaceTransaction;
import com.honeyspace.transition.utils.SurfaceTransactionApplier;
import com.honeyspace.ui.common.taskScene.AutoFitType;
import com.honeyspace.ui.common.taskScene.FitType;
import com.honeyspace.ui.common.taskScene.TaskSceneExtensionKt;
import gi.k;
import java.util.ArrayList;
import java.util.List;
import kotlin.jvm.internal.f;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public final class LeashUpdater implements LogTag {
    private static final int BLUR_AMOUNT = 40;
    private static final long BLUR_DURATION_MS = 250;
    public static final Companion Companion = new Companion(null);
    private static final long HOME_ANIM_TO_OVERVIEW_DURATION = 190;
    private static final int LEASH_LAUNCHER_LAYER = 1;
    private static final int LEASH_OVERLAY_LAYER = 3;
    private static final int LEASH_RECENT_LAYER = 2;
    private RemoteAnimationTarget appearedRecentTarget;
    private final RemoteAnimationTarget[] apps;
    private final List<RectF> croppedInset;
    private Animator homeToRecentAnimator;
    private LeashInfo lastUpdateInfo;
    private final List<RectF> listCroppedInset;
    private final RemoteAnimationTarget[] nonApps;
    private boolean overlayBlurOn;
    private final String tag;
    private final RemoteAnimationTargets targets;
    private Insets windowBoundsInsets;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    public LeashUpdater(RemoteAnimationTargets remoteAnimationTargets, RemoteAnimationTarget[] remoteAnimationTargetArr, RemoteAnimationTarget[] remoteAnimationTargetArr2, PointF pointF, PointF pointF2, WindowBounds windowBounds) {
        k.m(remoteAnimationTargets, "targets");
        k.m(remoteAnimationTargetArr, "apps");
        k.m(remoteAnimationTargetArr2, "nonApps");
        k.m(pointF, "typeSceneScale");
        k.m(pointF2, "listSceneScale");
        k.m(windowBounds, "windowBounds");
        this.targets = remoteAnimationTargets;
        this.apps = remoteAnimationTargetArr;
        this.nonApps = remoteAnimationTargetArr2;
        this.tag = "LeashUpdater";
        Insets insetsOf = Insets.of(0, 0, 0, 0);
        k.l(insetsOf, "of(0, 0, 0, 0)");
        this.windowBoundsInsets = insetsOf;
        int length = remoteAnimationTargetArr.length;
        int i6 = 0;
        int i10 = 0;
        while (i6 < length) {
            RemoteAnimationTarget remoteAnimationTarget = remoteAnimationTargetArr[i6];
            SurfaceTransaction surfaceTransaction = new SurfaceTransaction();
            SurfaceControl surfaceControl = remoteAnimationTarget.leash;
            k.l(surfaceControl, "target.leash");
            surfaceTransaction.forSurface(surfaceControl).setLayer(Integer.MAX_VALUE - i10);
            surfaceTransaction.getTransaction().apply();
            i6++;
            i10++;
        }
        RemoteAnimationTarget[] remoteAnimationTargetArr3 = this.apps;
        ArrayList arrayList = new ArrayList(remoteAnimationTargetArr3.length);
        for (RemoteAnimationTarget remoteAnimationTarget2 : remoteAnimationTargetArr3) {
            arrayList.add(TaskSceneExtensionKt.inset(new RectF(remoteAnimationTarget2.localBounds), new RectF(remoteAnimationTarget2.contentInsets)));
        }
        RemoteAnimationTarget[] remoteAnimationTargetArr4 = this.apps;
        ArrayList arrayList2 = new ArrayList(remoteAnimationTargetArr4.length);
        for (RemoteAnimationTarget remoteAnimationTarget3 : remoteAnimationTargetArr4) {
            arrayList2.add(TaskSceneExtensionKt.removeWindowInsets(new RectF(remoteAnimationTarget3.startBounds), new RectF(windowBounds.getBounds()), TaskSceneExtensionKt.toRectF(windowBounds.getInsetsIgnoreCutout())));
        }
        this.croppedInset = getCroppedInsets(this.apps, arrayList, arrayList2, pointF);
        this.listCroppedInset = getCroppedInsets(this.apps, arrayList, arrayList2, pointF2);
    }

    private final void apply(View view, SurfaceTransaction surfaceTransaction) {
        n nVar;
        View validSurfaceControl = LeashControllerKtKt.getValidSurfaceControl(view);
        if (validSurfaceControl != null) {
            new SurfaceTransactionApplier(validSurfaceControl).scheduleApply(surfaceTransaction);
            nVar = n.f17980a;
        } else {
            nVar = null;
        }
        if (nVar == null) {
            surfaceTransaction.getTransaction().apply();
        }
    }

    private final List<RectF> getCroppedInsets(RemoteAnimationTarget[] remoteAnimationTargetArr, List<? extends RectF> list, List<? extends RectF> list2, PointF pointF) {
        int i6 = 0;
        if (remoteAnimationTargetArr.length != list.size() || remoteAnimationTargetArr.length != list2.size()) {
            RemoteAnimationTarget[] remoteAnimationTargetArr2 = this.apps;
            ArrayList arrayList = new ArrayList(remoteAnimationTargetArr2.length);
            int length = remoteAnimationTargetArr2.length;
            while (i6 < length) {
                RemoteAnimationTarget remoteAnimationTarget = remoteAnimationTargetArr2[i6];
                arrayList.add(new RectF());
                i6++;
            }
            return arrayList;
        }
        ArrayList arrayList2 = new ArrayList(remoteAnimationTargetArr.length);
        int length2 = remoteAnimationTargetArr.length;
        int i10 = 0;
        while (i6 < length2) {
            arrayList2.add(TaskSceneExtensionKt.between(new RectF(remoteAnimationTargetArr[i6].localBounds), FitType.getSrcShrinkCropBounds$default(AutoFitType.INSTANCE, list.get(i10), TaskSceneExtensionKt.getRatio(TaskSceneExtensionKt.scaleRectSize(list2.get(i10), pointF)), 0, 4, null)));
            i6++;
            i10++;
        }
        return arrayList2;
    }

    public static /* synthetic */ void leashOverLayBlurAnimation$default(LeashUpdater leashUpdater, boolean z2, long j10, int i6, int i10, Object obj) {
        if ((i10 & 2) != 0) {
            j10 = 250;
        }
        if ((i10 & 4) != 0) {
            i6 = 3;
        }
        leashUpdater.leashOverLayBlurAnimation(z2, j10, i6);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void leashOverLayBlurAnimation$lambda$30$lambda$29$lambda$28(SurfaceTransaction surfaceTransaction, RemoteAnimationTarget remoteAnimationTarget, ValueAnimator valueAnimator) {
        k.m(surfaceTransaction, "$transaction");
        k.m(remoteAnimationTarget, "$_target");
        ScTransactionCompat transaction = surfaceTransaction.getTransaction();
        SurfaceControl surfaceControl = remoteAnimationTarget.leash;
        Object animatedValue = valueAnimator.getAnimatedValue();
        k.k(animatedValue, "null cannot be cast to non-null type kotlin.Int");
        transaction.setBackgroundBlurRadius(surfaceControl, ((Integer) animatedValue).intValue());
        transaction.setOpaque(remoteAnimationTarget.leash, false);
        transaction.apply();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void playHomeToRecentAnimation$lambda$11$lambda$10(RemoteAnimationTarget remoteAnimationTarget, RemoteAnimationTarget remoteAnimationTarget2, SurfaceTransaction surfaceTransaction, ValueAnimator valueAnimator) {
        k.m(surfaceTransaction, "$transaction");
        if (remoteAnimationTarget != null) {
            SurfaceControl surfaceControl = remoteAnimationTarget.leash;
            k.l(surfaceControl, "it.leash");
            SurfaceTransaction.SurfaceProperties surfacePropertiesForSurface = surfaceTransaction.forSurface(surfaceControl);
            Object animatedValue = valueAnimator.getAnimatedValue();
            k.k(animatedValue, "null cannot be cast to non-null type kotlin.Float");
            surfacePropertiesForSurface.setAlpha(1.0f - ((Float) animatedValue).floatValue());
        }
        if (remoteAnimationTarget2 != null) {
            SurfaceControl surfaceControl2 = remoteAnimationTarget2.leash;
            k.l(surfaceControl2, "it.leash");
            SurfaceTransaction.SurfaceProperties surfacePropertiesForSurface2 = surfaceTransaction.forSurface(surfaceControl2);
            Object animatedValue2 = valueAnimator.getAnimatedValue();
            k.k(animatedValue2, "null cannot be cast to non-null type kotlin.Float");
            surfacePropertiesForSurface2.setAlpha(((Float) animatedValue2).floatValue());
        }
        surfaceTransaction.getTransaction().apply();
    }

    public static /* synthetic */ void updateAppTarget$default(LeashUpdater leashUpdater, RectF rectF, WindowBounds windowBounds, LeashInfo leashInfo, View view, int i6, Object obj) {
        if ((i6 & 8) != 0) {
            view = null;
        }
        leashUpdater.updateAppTarget(rectF, windowBounds, leashInfo, view);
    }

    public final void clear() {
        for (RemoteAnimationTarget remoteAnimationTarget : this.apps) {
            LeashInfoManagerKt.clearLeashInfo(remoteAnimationTarget);
        }
        for (RemoteAnimationTarget remoteAnimationTarget2 : this.nonApps) {
            LeashInfoManagerKt.clearLeashInfo(remoteAnimationTarget2);
        }
    }

    public final RemoteAnimationTarget getAppearedRecentTarget() {
        return this.appearedRecentTarget;
    }

    public final RemoteAnimationTarget[] getApps() {
        return this.apps;
    }

    public final LeashInfo getLastUpdateInfo() {
        return this.lastUpdateInfo;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final RemoteAnimationTargets getTargets() {
        return this.targets;
    }

    public final Insets getWindowBoundsInsets() {
        return this.windowBoundsInsets;
    }

    public final void hideAppearedLeashOverlayTarget(View view) {
        RemoteAnimationTarget leashOverlayTarget = this.targets.getLeashOverlayTarget();
        if (leashOverlayTarget != null) {
            SurfaceTransaction surfaceTransaction = new SurfaceTransaction();
            SurfaceControl surfaceControl = leashOverlayTarget.leash;
            k.l(surfaceControl, "it.leash");
            surfaceTransaction.forSurface(surfaceControl).setHide();
            apply(view, surfaceTransaction);
            LogTagBuildersKt.info(this, "hideAppearedLeashOverlayTarget");
        }
    }

    public final void hideHomeTarget(View view) {
        RemoteAnimationTarget homeTarget = this.targets.getHomeTarget();
        if (homeTarget != null) {
            SurfaceTransaction surfaceTransaction = new SurfaceTransaction();
            SurfaceControl surfaceControl = homeTarget.leash;
            k.l(surfaceControl, "it.leash");
            surfaceTransaction.forSurface(surfaceControl).setHide();
            apply(view, surfaceTransaction);
            LogTagBuildersKt.info(this, "hideHomeTarget, leash : " + homeTarget.leash);
        }
    }

    public final void hideRecentTarget(View view) {
        RemoteAnimationTarget recentTarget = this.targets.getRecentTarget();
        if (recentTarget != null) {
            SurfaceTransaction surfaceTransaction = new SurfaceTransaction();
            SurfaceControl surfaceControl = recentTarget.leash;
            k.l(surfaceControl, "recents.leash");
            surfaceTransaction.forSurface(surfaceControl).setHide();
            apply(view, surfaceTransaction);
            LogTagBuildersKt.info(this, "hideRecentTarget, hide leash : " + recentTarget.leash + ", targetView: " + view);
        }
    }

    public final void leashOverLayBlurAnimation(boolean z2, long j10, int i6) {
        if (this.overlayBlurOn == z2) {
            return;
        }
        LogTagBuildersKt.info(this, "leashOverLayBlurAnimation, blurOn: " + z2);
        this.overlayBlurOn = z2;
        final RemoteAnimationTarget leashOverlayTarget = this.targets.getLeashOverlayTarget();
        if (leashOverlayTarget != null) {
            int i10 = z2 ? 0 : 40;
            int i11 = z2 ? 40 : 0;
            final ReleaseCheck releaseCheck = new ReleaseCheck();
            releaseCheck.setCanRelease(true);
            ValueAnimator valueAnimatorOfInt = ValueAnimator.ofInt(i10, i11);
            valueAnimatorOfInt.setDuration(j10);
            final SurfaceTransaction surfaceTransaction = new SurfaceTransaction();
            SurfaceControl surfaceControl = leashOverlayTarget.leash;
            k.l(surfaceControl, "_target.leash");
            surfaceTransaction.forSurface(surfaceControl).setLayer(i6);
            valueAnimatorOfInt.addListener(new Animator.AnimatorListener() { // from class: com.honeyspace.gesture.recentsanimation.LeashUpdater$leashOverLayBlurAnimation$lambda$30$lambda$29$$inlined$doOnStart$1
                @Override // android.animation.Animator.AnimatorListener
                public void onAnimationCancel(Animator animator) {
                    k.m(animator, "animator");
                }

                @Override // android.animation.Animator.AnimatorListener
                public void onAnimationEnd(Animator animator) {
                    k.m(animator, "animator");
                }

                @Override // android.animation.Animator.AnimatorListener
                public void onAnimationRepeat(Animator animator) {
                    k.m(animator, "animator");
                }

                @Override // android.animation.Animator.AnimatorListener
                public void onAnimationStart(Animator animator) {
                    k.m(animator, "animator");
                    releaseCheck.setCanRelease(false);
                    surfaceTransaction.getTransaction().setEarlyWakeupStart();
                }
            });
            valueAnimatorOfInt.addListener(new Animator.AnimatorListener() { // from class: com.honeyspace.gesture.recentsanimation.LeashUpdater$leashOverLayBlurAnimation$lambda$30$lambda$29$$inlined$doOnEnd$1
                @Override // android.animation.Animator.AnimatorListener
                public void onAnimationCancel(Animator animator) {
                    k.m(animator, "animator");
                }

                @Override // android.animation.Animator.AnimatorListener
                public void onAnimationEnd(Animator animator) {
                    k.m(animator, "animator");
                    surfaceTransaction.getTransaction().setEarlyWakeupEnd();
                    releaseCheck.setCanRelease(true);
                }

                @Override // android.animation.Animator.AnimatorListener
                public void onAnimationRepeat(Animator animator) {
                    k.m(animator, "animator");
                }

                @Override // android.animation.Animator.AnimatorListener
                public void onAnimationStart(Animator animator) {
                    k.m(animator, "animator");
                }
            });
            valueAnimatorOfInt.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.honeyspace.gesture.recentsanimation.a
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                    LeashUpdater.leashOverLayBlurAnimation$lambda$30$lambda$29$lambda$28(surfaceTransaction, leashOverlayTarget, valueAnimator);
                }
            });
            valueAnimatorOfInt.start();
            this.targets.addReleaseCheck(releaseCheck);
        }
    }

    public final void playHomeToRecentAnimation() {
        final RemoteAnimationTarget homeTarget = this.targets.getHomeTarget();
        final RemoteAnimationTarget recentTarget = this.targets.getRecentTarget();
        final SurfaceTransaction surfaceTransaction = new SurfaceTransaction();
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        this.homeToRecentAnimator = valueAnimatorOfFloat;
        valueAnimatorOfFloat.setDuration(HOME_ANIM_TO_OVERVIEW_DURATION);
        valueAnimatorOfFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.honeyspace.gesture.recentsanimation.b
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                LeashUpdater.playHomeToRecentAnimation$lambda$11$lambda$10(homeTarget, recentTarget, surfaceTransaction, valueAnimator);
            }
        });
        valueAnimatorOfFloat.start();
    }

    public final void setAppearedRecentTarget(RemoteAnimationTarget remoteAnimationTarget) {
        this.appearedRecentTarget = remoteAnimationTarget;
    }

    public final void setLastUpdateInfo(LeashInfo leashInfo) {
        this.lastUpdateInfo = leashInfo;
    }

    public final void setWindowBoundsInsets(Insets insets) {
        k.m(insets, "<set-?>");
        this.windowBoundsInsets = insets;
    }

    public final void showAppearedLeashOverlayTarget(View view) {
        RemoteAnimationTarget leashOverlayTarget = this.targets.getLeashOverlayTarget();
        if (leashOverlayTarget != null) {
            SurfaceTransaction surfaceTransaction = new SurfaceTransaction();
            SurfaceControl surfaceControl = leashOverlayTarget.leash;
            k.l(surfaceControl, "it.leash");
            surfaceTransaction.forSurface(surfaceControl).setAlpha(1.0f).setLayer(3);
            apply(view, surfaceTransaction);
            LogTagBuildersKt.info(this, "showAppearedLeashOverlayTarget");
        }
    }

    public final void showAppearedRecentTarget(View view) {
        RemoteAnimationTarget remoteAnimationTarget = this.appearedRecentTarget;
        if (remoteAnimationTarget != null) {
            SurfaceTransaction surfaceTransaction = new SurfaceTransaction();
            SurfaceControl surfaceControl = remoteAnimationTarget.leash;
            k.l(surfaceControl, "appered.leash");
            surfaceTransaction.forSurface(surfaceControl).setLayer(2).setAlpha(1.0f).setShow();
            apply(view, surfaceTransaction);
            LogTagBuildersKt.info(this, "showAppearedTarget, leash : " + remoteAnimationTarget.leash);
        }
    }

    public final void showAppearedTargets(View view, RemoteAnimationTarget[] remoteAnimationTargetArr) {
        k.m(remoteAnimationTargetArr, "appeared");
        SurfaceTransaction surfaceTransaction = new SurfaceTransaction();
        for (RemoteAnimationTarget remoteAnimationTarget : remoteAnimationTargetArr) {
            SurfaceControl surfaceControl = remoteAnimationTarget.leash;
            k.l(surfaceControl, "appear.leash");
            surfaceTransaction.forSurface(surfaceControl).setAlpha(1.0f).setShow();
        }
        apply(view, surfaceTransaction);
        LogTagBuildersKt.info(this, "showAppearedTargets");
    }

    public final void showHomeTarget(View view) {
        RemoteAnimationTarget homeTarget = this.targets.getHomeTarget();
        if (homeTarget != null) {
            SurfaceTransaction surfaceTransaction = new SurfaceTransaction();
            SurfaceControl surfaceControl = homeTarget.leash;
            k.l(surfaceControl, "it.leash");
            surfaceTransaction.forSurface(surfaceControl).setLayer(1).setAlpha(1.0f).setShow();
            apply(view, surfaceTransaction);
            LogTagBuildersKt.info(this, "showHomeTarget, leash : " + homeTarget.leash);
        }
    }

    public final void showRecentTarget(View view) {
        RemoteAnimationTarget recentTarget = this.targets.getRecentTarget();
        if (recentTarget != null) {
            SurfaceTransaction surfaceTransaction = new SurfaceTransaction();
            SurfaceControl surfaceControl = recentTarget.leash;
            k.l(surfaceControl, "recents.leash");
            surfaceTransaction.forSurface(surfaceControl).setLayer(2).setAlpha(1.0f).setShow();
            apply(view, surfaceTransaction);
            LogTagBuildersKt.info(this, "showRecentTarget, show leash : " + recentTarget.leash + ", targetView: " + view);
        }
    }

    public final void targetRelease() {
        Animator animator = this.homeToRecentAnimator;
        if (animator != null) {
            animator.cancel();
        }
        this.homeToRecentAnimator = null;
        this.targets.release();
    }

    public final void updateAppTarget(RectF rectF, WindowBounds windowBounds, LeashInfo leashInfo, View view) {
        k.m(rectF, "drawPosition");
        k.m(windowBounds, "windowBounds");
        k.m(leashInfo, "leashInfo");
        RemoteAnimationTarget[] remoteAnimationTargetArr = this.apps;
        int length = remoteAnimationTargetArr.length;
        int i6 = 0;
        int i10 = 0;
        while (i6 < length) {
            RemoteAnimationTarget remoteAnimationTarget = remoteAnimationTargetArr[i6];
            leashInfo.setDrawPosition(rectF);
            Rect rect = remoteAnimationTarget.localBounds;
            k.l(rect, "target.localBounds");
            Rect rect2 = remoteAnimationTarget.startBounds;
            k.l(rect2, "target.startBounds");
            Rect rect3 = remoteAnimationTarget.contentInsets;
            k.l(rect3, "target.contentInsets");
            leashInfo.setInfo(windowBounds, rect, rect2, rect3, remoteAnimationTarget.windowConfiguration.getStagePosition());
            leashInfo.setCroppedInset(this.croppedInset.get(i10));
            leashInfo.setListCroppedInset(this.listCroppedInset.get(i10));
            LeashInfoManagerKt.setApplierView(remoteAnimationTarget, view);
            LeashInfoManagerKt.updateLeashInfo(remoteAnimationTarget, leashInfo);
            i6++;
            i10++;
        }
        for (RemoteAnimationTarget remoteAnimationTarget2 : this.nonApps) {
            leashInfo.getStartBounds().set(new RectF());
            LeashInfoManagerKt.setApplierView(remoteAnimationTarget2, view);
            LeashInfoManagerKt.updateLeashInfo(remoteAnimationTarget2, leashInfo);
        }
        this.lastUpdateInfo = leashInfo;
    }
}

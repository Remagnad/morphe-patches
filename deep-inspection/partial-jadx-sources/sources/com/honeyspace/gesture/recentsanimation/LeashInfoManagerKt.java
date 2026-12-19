package com.honeyspace.gesture.recentsanimation;

import android.view.RemoteAnimationTarget;
import android.view.SurfaceControl;
import android.view.View;
import com.honeyspace.transition.utils.SurfaceTransaction;
import com.honeyspace.transition.utils.SurfaceTransactionApplier;
import com.honeyspace.ui.common.taskScene.TaskSceneExtensionKt;
import gi.k;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public final class LeashInfoManagerKt {
    public static final void animateToFinalPosition(RemoteAnimationTarget remoteAnimationTarget, LeashInfo leashInfo) {
        k.m(remoteAnimationTarget, "<this>");
        k.m(leashInfo, "info");
        getLeashController(remoteAnimationTarget).animateToFinalPosition(leashInfo);
    }

    public static final void clearLeashInfo(RemoteAnimationTarget remoteAnimationTarget) {
        k.m(remoteAnimationTarget, "<this>");
        new LeashInfoManager().clear(remoteAnimationTarget);
    }

    private static final SurfaceTransactionApplier getLeashApplier(RemoteAnimationTarget remoteAnimationTarget) {
        return new LeashInfoManager().getSurfaceTransactionApplier(remoteAnimationTarget);
    }

    private static final LeashController getLeashController(RemoteAnimationTarget remoteAnimationTarget) {
        return new LeashInfoManager().getLeashController(remoteAnimationTarget);
    }

    public static final LeashInfo getLeashInfo(RemoteAnimationTarget remoteAnimationTarget) {
        k.m(remoteAnimationTarget, "<this>");
        return new LeashInfo(new LeashInfoManager().getLeashInfo(remoteAnimationTarget));
    }

    public static final void setApplierView(RemoteAnimationTarget remoteAnimationTarget, View view) {
        k.m(remoteAnimationTarget, "<this>");
        new LeashInfoManager().setTargetView(remoteAnimationTarget, view);
    }

    public static final void setLeashInfo(RemoteAnimationTarget remoteAnimationTarget, LeashInfo leashInfo) {
        n nVar;
        k.m(remoteAnimationTarget, "<this>");
        k.m(leashInfo, "value");
        if (k.d(getLeashInfo(remoteAnimationTarget), leashInfo)) {
            return;
        }
        SurfaceTransaction surfaceTransaction = new SurfaceTransaction();
        SurfaceControl surfaceControl = remoteAnimationTarget.leash;
        k.l(surfaceControl, "leash");
        surfaceTransaction.forSurface(surfaceControl).setMatrix(leashInfo.asMatrix()).setWindowCrop(TaskSceneExtensionKt.toRect(leashInfo.getSrcRect())).setCornerRadius(leashInfo.getCornerRadius()).setAlpha(1.0f);
        SurfaceTransactionApplier leashApplier = getLeashApplier(remoteAnimationTarget);
        if (leashApplier != null) {
            leashApplier.scheduleApply(surfaceTransaction);
            nVar = n.f17980a;
        } else {
            nVar = null;
        }
        if (nVar == null) {
            surfaceTransaction.getTransaction().apply();
        }
        new LeashInfoManager().putLeashInfo(remoteAnimationTarget, new LeashInfo(leashInfo));
    }

    public static final void updateLeashInfo(RemoteAnimationTarget remoteAnimationTarget, LeashInfo leashInfo) {
        k.m(remoteAnimationTarget, "<this>");
        k.m(leashInfo, "info");
        getLeashController(remoteAnimationTarget).updateLeashInfo(leashInfo);
    }
}

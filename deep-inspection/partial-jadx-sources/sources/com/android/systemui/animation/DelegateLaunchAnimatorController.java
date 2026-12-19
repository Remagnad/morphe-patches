package com.android.systemui.animation;

import android.view.View;
import android.view.ViewGroup;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public class DelegateLaunchAnimatorController implements ActivityLaunchAnimator.Controller {
    private final ActivityLaunchAnimator.Controller delegate;

    public DelegateLaunchAnimatorController(ActivityLaunchAnimator.Controller controller) {
        k.m(controller, "delegate");
        this.delegate = controller;
    }

    @Override // com.android.systemui.animation.LaunchAnimator.Controller
    public LaunchAnimator.State createAnimatorState() {
        return this.delegate.createAnimatorState();
    }

    public final ActivityLaunchAnimator.Controller getDelegate() {
        return this.delegate;
    }

    @Override // com.android.systemui.animation.LaunchAnimator.Controller
    public ViewGroup getLaunchContainer() {
        return this.delegate.getLaunchContainer();
    }

    @Override // com.android.systemui.animation.LaunchAnimator.Controller
    public View getOpeningWindowSyncView() {
        return this.delegate.getOpeningWindowSyncView();
    }

    @Override // com.android.systemui.animation.ActivityLaunchAnimator.Controller
    public boolean isBelowAnimatingWindow() {
        return this.delegate.isBelowAnimatingWindow();
    }

    @Override // com.android.systemui.animation.ActivityLaunchAnimator.Controller
    public boolean isDialogLaunch() {
        return this.delegate.isDialogLaunch();
    }

    @Override // com.android.systemui.animation.ActivityLaunchAnimator.Controller
    public void onIntentStarted(boolean z2) {
        this.delegate.onIntentStarted(z2);
    }

    @Override // com.android.systemui.animation.ActivityLaunchAnimator.Controller
    public void onLaunchAnimationCancelled(Boolean bool) {
        this.delegate.onLaunchAnimationCancelled(bool);
    }

    @Override // com.android.systemui.animation.LaunchAnimator.Controller
    public void onLaunchAnimationEnd(boolean z2) {
        this.delegate.onLaunchAnimationEnd(z2);
    }

    @Override // com.android.systemui.animation.LaunchAnimator.Controller
    public void onLaunchAnimationProgress(LaunchAnimator.State state, float f10, float f11) {
        k.m(state, "state");
        this.delegate.onLaunchAnimationProgress(state, f10, f11);
    }

    @Override // com.android.systemui.animation.LaunchAnimator.Controller
    public void onLaunchAnimationStart(boolean z2) {
        this.delegate.onLaunchAnimationStart(z2);
    }

    @Override // com.android.systemui.animation.LaunchAnimator.Controller
    public void setLaunchContainer(ViewGroup viewGroup) {
        k.m(viewGroup, "<set-?>");
        this.delegate.setLaunchContainer(viewGroup);
    }
}

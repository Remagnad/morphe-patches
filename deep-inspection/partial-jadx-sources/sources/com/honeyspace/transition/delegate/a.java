package com.honeyspace.transition.delegate;

import android.animation.AnimatorSet;
import com.samsung.android.rubin.sdk.module.generalcollection.RunestoneCollectionProvider;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class a implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f6407e = 0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f6408h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f6409i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ long f6410j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ long f6411k;

    public /* synthetic */ a(AnimatorSet animatorSet, AppLaunchAnimationDelegate appLaunchAnimationDelegate, long j10, long j11) {
        this.f6409i = animatorSet;
        this.f6408h = appLaunchAnimationDelegate;
        this.f6410j = j10;
        this.f6411k = j11;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f6407e;
        Object obj = this.f6408h;
        Object obj2 = this.f6409i;
        switch (i6) {
            case 0:
                AppLaunchAnimationDelegate.prepareCancelRunnable$lambda$2((AnimatorSet) obj2, (AppLaunchAnimationDelegate) obj, this.f6410j, this.f6411k);
                break;
            case 1:
                AppLaunchAnimationDelegate.prepareCancelRunnable$lambda$2$lambda$1((AppLaunchAnimationDelegate) obj, (AnimatorSet) obj2, this.f6410j, this.f6411k);
                break;
            default:
                RunestoneCollectionProvider.processMethod$lambda$1((RunestoneCollectionProvider) obj2, this.f6410j, this.f6411k, (String) obj);
                break;
        }
    }

    public /* synthetic */ a(AppLaunchAnimationDelegate appLaunchAnimationDelegate, AnimatorSet animatorSet, long j10, long j11) {
        this.f6408h = appLaunchAnimationDelegate;
        this.f6409i = animatorSet;
        this.f6410j = j10;
        this.f6411k = j11;
    }

    public /* synthetic */ a(RunestoneCollectionProvider runestoneCollectionProvider, long j10, long j11, String str) {
        this.f6409i = runestoneCollectionProvider;
        this.f6410j = j10;
        this.f6411k = j11;
        this.f6408h = str;
    }
}

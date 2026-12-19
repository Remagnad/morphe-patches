package com.honeyspace.transition;

import android.window.IRemoteTransitionFinishedCallback;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class a implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f6377e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ IRemoteTransitionFinishedCallback f6378h;

    public /* synthetic */ a(IRemoteTransitionFinishedCallback iRemoteTransitionFinishedCallback, int i6) {
        this.f6377e = i6;
        this.f6378h = iRemoteTransitionFinishedCallback;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f6377e;
        IRemoteTransitionFinishedCallback iRemoteTransitionFinishedCallback = this.f6378h;
        switch (i6) {
            case 0:
                PairAppsShellTransitionRunner.startAnimation$lambda$0(iRemoteTransitionFinishedCallback);
                break;
            default:
                SplitTaskShellTransitionRunner.startAnimation$lambda$0(iRemoteTransitionFinishedCallback);
                break;
        }
    }
}

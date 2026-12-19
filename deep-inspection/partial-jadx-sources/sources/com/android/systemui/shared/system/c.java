package com.android.systemui.shared.system;

import android.view.IRemoteAnimationFinishedCallback;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class c implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f4910e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f4911h;

    public /* synthetic */ c(int i6, Object obj) {
        this.f4910e = i6;
        this.f4911h = obj;
    }

    private final void a() {
        RemoteAnimationRunnerCompat.lambda$onAnimationStart$0((IRemoteAnimationFinishedCallback) this.f4911h);
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f4910e;
        Object obj = this.f4911h;
        switch (i6) {
            case 0:
                ((RemoteTransitionCompat.RecentsControllerWrap) obj).lambda$merge$0();
                break;
            case 1:
                ((RemoteTransitionCompat.RecentsControllerWrap) obj).lambda$merge$1();
                break;
            default:
                a();
                break;
        }
    }
}

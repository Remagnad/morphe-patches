package com.honeyspace.transition.delegate;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class c implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f6414e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ AppWidgetLaunchAnimationDelegate f6415h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ long f6416i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ long f6417j;

    public /* synthetic */ c(AppWidgetLaunchAnimationDelegate appWidgetLaunchAnimationDelegate, long j10, long j11, int i6) {
        this.f6414e = i6;
        this.f6415h = appWidgetLaunchAnimationDelegate;
        this.f6416i = j10;
        this.f6417j = j11;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f6414e;
        AppWidgetLaunchAnimationDelegate appWidgetLaunchAnimationDelegate = this.f6415h;
        long j10 = this.f6417j;
        long j11 = this.f6416i;
        switch (i6) {
            case 0:
                AppWidgetLaunchAnimationDelegate.prepareCancelRunnable$lambda$2(appWidgetLaunchAnimationDelegate, j11, j10);
                break;
            default:
                AppWidgetLaunchAnimationDelegate.prepareCancelRunnable$lambda$2$lambda$1(appWidgetLaunchAnimationDelegate, j11, j10);
                break;
        }
    }
}

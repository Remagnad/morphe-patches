package com.samsung.app.honeyspace.edge.controller.traystate;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class f implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f8005e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ TrayStateFullWindow f8006h;

    public /* synthetic */ f(TrayStateFullWindow trayStateFullWindow, int i6) {
        this.f8005e = i6;
        this.f8006h = trayStateFullWindow;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f8005e;
        TrayStateFullWindow trayStateFullWindow = this.f8006h;
        switch (i6) {
            case 0:
                trayStateFullWindow.lambda$checkAppUpdate$0();
                break;
            case 1:
                trayStateFullWindow.lambda$showUpdateBadge$1();
                break;
            default:
                trayStateFullWindow.lambda$hideUpdateBadge$2();
                break;
        }
    }
}

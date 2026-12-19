package androidx.activity;

import android.window.OnBackInvokedCallback;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class m implements OnBackInvokedCallback {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f658e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Runnable f659h;

    public /* synthetic */ m(int i6, Runnable runnable) {
        this.f658e = i6;
        this.f659h = runnable;
    }

    @Override // android.window.OnBackInvokedCallback
    public final void onBackInvoked() {
        int i6 = this.f658e;
        Runnable runnable = this.f659h;
        switch (i6) {
            case 0:
                runnable.run();
                break;
            default:
                runnable.run();
                break;
        }
    }
}

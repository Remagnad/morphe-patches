package com.honeyspace.common.stub;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class a implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f5811e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f5812h;

    public /* synthetic */ a(int i6, Object obj) {
        this.f5811e = i6;
        this.f5812h = obj;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f5811e;
        Object obj = this.f5812h;
        switch (i6) {
            case 0:
                ((ExtukManager.AnonymousClass1) obj).lambda$onServiceConnected$0();
                break;
            default:
                ((SamsungAccountManager) obj).lambda$sendResultToMainThread$1();
                break;
        }
    }
}

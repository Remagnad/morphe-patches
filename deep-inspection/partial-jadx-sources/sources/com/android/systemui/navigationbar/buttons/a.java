package com.android.systemui.navigationbar.buttons;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class a implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f4860e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ KeyButtonRipple f4861h;

    public /* synthetic */ a(KeyButtonRipple keyButtonRipple, int i6) {
        this.f4860e = i6;
        this.f4861h = keyButtonRipple;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f4860e;
        KeyButtonRipple keyButtonRipple = this.f4861h;
        switch (i6) {
            case 0:
                keyButtonRipple.enterHardware();
                break;
            default:
                keyButtonRipple.enterSoftware();
                break;
        }
    }
}

package com.android.systemui.shared.rotation;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class a implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f4894e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ FloatingRotationButton f4895h;

    public /* synthetic */ a(FloatingRotationButton floatingRotationButton, int i6) {
        this.f4894e = i6;
        this.f4895h = floatingRotationButton;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f4894e;
        FloatingRotationButton floatingRotationButton = this.f4895h;
        switch (i6) {
            case 0:
                floatingRotationButton.lambda$show$0();
                break;
            default:
                floatingRotationButton.lambda$updateTranslation$1();
                break;
        }
    }
}

package androidx.appcompat.widget;

/* JADX INFO: loaded from: classes.dex */
public final class n3 implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f1190e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ SeslProgressBar f1191h;

    public /* synthetic */ n3(SeslProgressBar seslProgressBar, int i6) {
        this.f1190e = i6;
        this.f1191h = seslProgressBar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f1190e) {
            case 0:
                this.f1191h.sendAccessibilityEvent(4);
                return;
            default:
                synchronized (this.f1191h) {
                    int size = this.f1191h.f852b0.size();
                    for (int i6 = 0; i6 < size; i6++) {
                        s3 s3Var = (s3) this.f1191h.f852b0.get(i6);
                        this.f1191h.e(s3Var.f1287a, s3Var.f1288b, s3Var.f1289c, true, s3Var.f1290d);
                        s3.f1286e.b(s3Var);
                    }
                    this.f1191h.f852b0.clear();
                    this.f1191h.U = false;
                    break;
                }
                return;
        }
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ n3(SeslProgressBar seslProgressBar, int i6, int i10) {
        this(seslProgressBar, 0);
        this.f1190e = i6;
        int i11 = 1;
        if (i6 != 1) {
        } else {
            this(seslProgressBar, i11);
        }
    }
}

package xd;

import android.view.View;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class n implements View.OnLayoutChangeListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f25546e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ r0 f25547h;

    public /* synthetic */ n(r0 r0Var, int i6) {
        this.f25546e = i6;
        this.f25547h = r0Var;
    }

    @Override // android.view.View.OnLayoutChangeListener
    public final void onLayoutChange(View view, int i6, int i10, int i11, int i12, int i13, int i14, int i15, int i16) {
        int i17 = this.f25546e;
        r0 r0Var = this.f25547h;
        switch (i17) {
            case 0:
                gi.k.m(r0Var, "this$0");
                if (i6 != i13 || i11 != i15) {
                    r0Var.i(true);
                }
                break;
            default:
                gi.k.m(r0Var, "this$0");
                if ((i6 != i13 && i11 != i15) || r0Var.R) {
                    r0Var.i(true);
                    break;
                }
                break;
        }
    }
}

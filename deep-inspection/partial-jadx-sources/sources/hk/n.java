package hk;

import android.content.DialogInterface;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class n implements DialogInterface.OnDismissListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f13901e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ o f13902h;

    public /* synthetic */ n(o oVar, int i6) {
        this.f13901e = i6;
        this.f13902h = oVar;
    }

    @Override // android.content.DialogInterface.OnDismissListener
    public final void onDismiss(DialogInterface dialogInterface) {
        int i6 = this.f13901e;
        o oVar = this.f13902h;
        switch (i6) {
            case 0:
                oVar.onDismiss();
                break;
            default:
                oVar.onDismiss();
                break;
        }
    }
}

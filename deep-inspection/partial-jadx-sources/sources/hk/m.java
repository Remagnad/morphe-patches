package hk;

import android.content.DialogInterface;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class m implements DialogInterface.OnClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f13899e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ o f13900h;

    public /* synthetic */ m(o oVar, int i6) {
        this.f13899e = i6;
        this.f13900h = oVar;
    }

    @Override // android.content.DialogInterface.OnClickListener
    public final void onClick(DialogInterface dialogInterface, int i6) {
        int i10 = this.f13899e;
        o oVar = this.f13900h;
        switch (i10) {
            case 0:
                if (dialogInterface != null) {
                    dialogInterface.dismiss();
                }
                oVar.getClickedBtn(true);
                break;
            case 1:
                if (dialogInterface != null) {
                    dialogInterface.dismiss();
                }
                oVar.getClickedBtn(false);
                break;
            case 2:
                if (dialogInterface != null) {
                    dialogInterface.dismiss();
                }
                oVar.getClickedBtn(true);
                break;
            default:
                if (dialogInterface != null) {
                    dialogInterface.dismiss();
                }
                oVar.getClickedBtn(false);
                break;
        }
    }
}

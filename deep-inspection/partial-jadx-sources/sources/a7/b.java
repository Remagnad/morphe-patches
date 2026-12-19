package a7;

import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class b implements View.OnFocusChangeListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f160e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f161h;

    public /* synthetic */ b(int i6, Object obj) {
        this.f160e = i6;
        this.f161h = obj;
    }

    @Override // android.view.View.OnFocusChangeListener
    public final void onFocusChange(View view, boolean z2) {
        int i6 = this.f160e;
        Object obj = this.f161h;
        switch (i6) {
            case 0:
                d dVar = (d) obj;
                dVar.t(dVar.u());
                break;
            case 1:
                i iVar = (i) obj;
                iVar.f177i = z2;
                iVar.q();
                if (!z2) {
                    iVar.t(false);
                    iVar.f178j = false;
                }
                break;
            default:
                xa.l lVar = (xa.l) obj;
                gi.k.m(lVar, "this$0");
                if (z2) {
                    lVar.f25286t = true;
                }
                break;
        }
    }
}

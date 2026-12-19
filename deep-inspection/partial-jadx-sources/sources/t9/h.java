package t9;

import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class h implements View.OnClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f22918e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ um.c f22919h;

    public /* synthetic */ h(int i6, um.c cVar) {
        this.f22918e = i6;
        this.f22919h = cVar;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        int i6 = this.f22918e;
        um.c cVar = this.f22919h;
        switch (i6) {
            case 0:
                gi.k.m(cVar, "$tmp0");
                cVar.invoke(view);
                break;
            default:
                gi.k.m(cVar, "$tmp0");
                cVar.invoke(view);
                break;
        }
    }
}

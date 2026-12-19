package u9;

import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class i implements View.OnClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f23750e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ c f23751h;

    public /* synthetic */ i(c cVar, int i6) {
        this.f23750e = i6;
        this.f23751h = cVar;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        int i6 = this.f23750e;
        c cVar = this.f23751h;
        switch (i6) {
            case 0:
                int i10 = a.f23704l;
                gi.k.m(cVar, "$cardItem");
                um.a aVar = cVar.w;
                if (aVar != null) {
                    aVar.mo181invoke();
                }
                break;
            case 1:
                int i11 = v9.d.f24380i;
                gi.k.m(cVar, "$item");
                um.c cVar2 = (um.c) cVar.f23731z.get(0);
                gi.k.l(view, "it");
                cVar2.invoke(view);
                break;
            default:
                int i12 = v9.d.f24380i;
                gi.k.m(cVar, "$item");
                um.c cVar3 = (um.c) cVar.f23731z.get(1);
                gi.k.l(view, "it");
                cVar3.invoke(view);
                break;
        }
    }
}

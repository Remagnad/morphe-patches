package of;

import androidx.lifecycle.Observer;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class p2 implements Observer {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f19218a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ um.c f19219b;

    public /* synthetic */ p2(int i6, um.c cVar) {
        this.f19218a = i6;
        this.f19219b = cVar;
    }

    @Override // androidx.lifecycle.Observer
    public final void onChanged(Object obj) {
        int i6 = this.f19218a;
        um.c cVar = this.f19219b;
        switch (i6) {
            case 0:
                gi.k.m(cVar, "$tmp0");
                cVar.invoke(obj);
                break;
            case 1:
                gi.k.m(cVar, "$tmp0");
                cVar.invoke(obj);
                break;
            default:
                gi.k.m(cVar, "$tmp0");
                cVar.invoke(obj);
                break;
        }
    }
}

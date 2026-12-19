package androidx.recyclerview.widget;

import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public abstract class w0 extends k1 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final g f3493e;

    public w0(nb.a aVar) {
        v0 v0Var = new v0(this);
        g gVar = new g(new y0(this), new c(aVar).a());
        this.f3493e = gVar;
        gVar.f3230d.add(v0Var);
    }

    public final List a() {
        return this.f3493e.f3232f;
    }

    public final void b(List list) {
        this.f3493e.b(list);
    }

    @Override // androidx.recyclerview.widget.k1
    public int getItemCount() {
        return this.f3493e.f3232f.size();
    }
}

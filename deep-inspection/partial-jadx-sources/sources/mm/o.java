package mm;

import java.io.Serializable;

/* JADX INFO: loaded from: classes2.dex */
public final class o implements d, Serializable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public um.a f17981e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Object f17982h;

    public o(um.a aVar) {
        gi.k.m(aVar, "initializer");
        this.f17981e = aVar;
        this.f17982h = qh.a.f20939k;
    }

    @Override // mm.d
    public final Object getValue() {
        if (this.f17982h == qh.a.f20939k) {
            um.a aVar = this.f17981e;
            gi.k.j(aVar);
            this.f17982h = aVar.mo181invoke();
            this.f17981e = null;
        }
        return this.f17982h;
    }

    public final String toString() {
        return this.f17982h != qh.a.f20939k ? String.valueOf(getValue()) : "Lazy value not initialized yet.";
    }
}

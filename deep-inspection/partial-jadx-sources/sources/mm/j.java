package mm;

import java.io.Serializable;

/* JADX INFO: loaded from: classes2.dex */
public final class j implements d, Serializable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public um.a f17973e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public volatile Object f17974h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Object f17975i;

    public j(um.a aVar) {
        gi.k.m(aVar, "initializer");
        this.f17973e = aVar;
        this.f17974h = qh.a.f20939k;
        this.f17975i = this;
    }

    @Override // mm.d
    public final Object getValue() {
        Object objMo181invoke;
        Object obj = this.f17974h;
        qh.a aVar = qh.a.f20939k;
        if (obj != aVar) {
            return obj;
        }
        synchronized (this.f17975i) {
            objMo181invoke = this.f17974h;
            if (objMo181invoke == aVar) {
                um.a aVar2 = this.f17973e;
                gi.k.j(aVar2);
                objMo181invoke = aVar2.mo181invoke();
                this.f17974h = objMo181invoke;
                this.f17973e = null;
            }
        }
        return objMo181invoke;
    }

    public final String toString() {
        return this.f17974h != qh.a.f20939k ? String.valueOf(getValue()) : "Lazy value not initialized yet.";
    }
}

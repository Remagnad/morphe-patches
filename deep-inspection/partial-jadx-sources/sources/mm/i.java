package mm;

import java.io.Serializable;
import java.util.concurrent.atomic.AtomicReferenceFieldUpdater;

/* JADX INFO: loaded from: classes2.dex */
public final class i implements d, Serializable {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final AtomicReferenceFieldUpdater f17970i = AtomicReferenceFieldUpdater.newUpdater(i.class, Object.class, "h");

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public volatile um.a f17971e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public volatile Object f17972h;

    public i(um.a aVar) {
        gi.k.m(aVar, "initializer");
        this.f17971e = aVar;
        this.f17972h = qh.a.f20939k;
    }

    @Override // mm.d
    public final Object getValue() {
        Object obj = this.f17972h;
        qh.a aVar = qh.a.f20939k;
        if (obj != aVar) {
            return obj;
        }
        um.a aVar2 = this.f17971e;
        if (aVar2 != null) {
            Object objMo181invoke = aVar2.mo181invoke();
            if (f17970i.compareAndSet(this, aVar, objMo181invoke)) {
                this.f17971e = null;
                return objMo181invoke;
            }
        }
        return this.f17972h;
    }

    public final String toString() {
        return this.f17972h != qh.a.f20939k ? String.valueOf(getValue()) : "Lazy value not initialized yet.";
    }
}

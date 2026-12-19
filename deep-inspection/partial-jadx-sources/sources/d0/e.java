package d0;

import java.util.concurrent.atomic.AtomicReferenceFieldUpdater;

/* JADX INFO: loaded from: classes.dex */
public final class e extends g.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final AtomicReferenceFieldUpdater f8237a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final AtomicReferenceFieldUpdater f8238b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final AtomicReferenceFieldUpdater f8239c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final AtomicReferenceFieldUpdater f8240d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final AtomicReferenceFieldUpdater f8241e;

    public e(AtomicReferenceFieldUpdater atomicReferenceFieldUpdater, AtomicReferenceFieldUpdater atomicReferenceFieldUpdater2, AtomicReferenceFieldUpdater atomicReferenceFieldUpdater3, AtomicReferenceFieldUpdater atomicReferenceFieldUpdater4, AtomicReferenceFieldUpdater atomicReferenceFieldUpdater5) {
        super((Object) null);
        this.f8237a = atomicReferenceFieldUpdater;
        this.f8238b = atomicReferenceFieldUpdater2;
        this.f8239c = atomicReferenceFieldUpdater3;
        this.f8240d = atomicReferenceFieldUpdater4;
        this.f8241e = atomicReferenceFieldUpdater5;
    }

    @Override // g.b
    public final boolean a(h hVar, d dVar) {
        return this.f8240d.compareAndSet(hVar, dVar, d.f8235b);
    }

    @Override // g.b
    public final boolean b(h hVar, Object obj, Object obj2) {
        return this.f8241e.compareAndSet(hVar, obj, obj2);
    }

    @Override // g.b
    public final boolean c(h hVar, g gVar, g gVar2) {
        return this.f8239c.compareAndSet(hVar, gVar, gVar2);
    }

    @Override // g.b
    public final void o(g gVar, g gVar2) {
        this.f8238b.lazySet(gVar, gVar2);
    }

    @Override // g.b
    public final void p(g gVar, Thread thread) {
        this.f8237a.lazySet(gVar, thread);
    }
}

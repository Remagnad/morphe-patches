package cn;

import java.util.Iterator;

/* JADX INFO: loaded from: classes2.dex */
public final class g implements j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final j f4705a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f4706b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final um.c f4707c;

    public g(j jVar, boolean z2, um.c cVar) {
        gi.k.m(jVar, "sequence");
        gi.k.m(cVar, "predicate");
        this.f4705a = jVar;
        this.f4706b = z2;
        this.f4707c = cVar;
    }

    @Override // cn.j
    public final Iterator iterator() {
        return new f(this);
    }
}

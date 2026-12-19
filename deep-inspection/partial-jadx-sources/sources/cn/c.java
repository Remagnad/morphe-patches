package cn;

import java.util.Iterator;

/* JADX INFO: loaded from: classes2.dex */
public final class c implements j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f4697a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final j f4698b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final um.c f4699c;

    public c(j jVar, um.c cVar, int i6) {
        this.f4697a = i6;
        if (i6 != 1) {
            gi.k.m(cVar, "keySelector");
            this.f4698b = jVar;
            this.f4699c = cVar;
        } else {
            gi.k.m(cVar, "transformer");
            this.f4698b = jVar;
            this.f4699c = cVar;
        }
    }

    @Override // cn.j
    public final Iterator iterator() {
        switch (this.f4697a) {
            case 0:
                return new b(this.f4698b.iterator(), this.f4699c);
            default:
                return new p(this);
        }
    }
}

package sn;

import xn.j;
import xn.u;
import xn.x;

/* JADX INFO: loaded from: classes2.dex */
public final class b implements u {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final j f22640e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f22641h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ g f22642i;

    public b(g gVar) {
        this.f22642i = gVar;
        this.f22640e = new j(gVar.f22656d.a());
    }

    @Override // xn.u
    public final void R(xn.f fVar, long j10) {
        if (this.f22641h) {
            throw new IllegalStateException("closed");
        }
        if (j10 == 0) {
            return;
        }
        g gVar = this.f22642i;
        gVar.f22656d.I(j10);
        xn.g gVar2 = gVar.f22656d;
        gVar2.D("\r\n");
        gVar2.R(fVar, j10);
        gVar2.D("\r\n");
    }

    @Override // xn.u
    public final x a() {
        return this.f22640e;
    }

    @Override // xn.u, java.io.Closeable, java.lang.AutoCloseable
    public final synchronized void close() {
        if (this.f22641h) {
            return;
        }
        this.f22641h = true;
        this.f22642i.f22656d.D("0\r\n\r\n");
        g gVar = this.f22642i;
        j jVar = this.f22640e;
        gVar.getClass();
        x xVar = jVar.f25776e;
        jVar.f25776e = x.f25815d;
        xVar.a();
        xVar.b();
        this.f22642i.f22657e = 3;
    }

    @Override // xn.u, java.io.Flushable
    public final synchronized void flush() {
        if (this.f22641h) {
            return;
        }
        this.f22642i.f22656d.flush();
    }
}

package sn;

import java.io.IOException;
import xn.j;
import xn.v;
import xn.x;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a implements v {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final j f22636e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f22637h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public long f22638i = 0;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ g f22639j;

    public a(g gVar) {
        this.f22639j = gVar;
        this.f22636e = new j(gVar.f22655c.a());
    }

    @Override // xn.v
    public long C(xn.f fVar, long j10) {
        try {
            long jC = this.f22639j.f22655c.C(fVar, j10);
            if (jC > 0) {
                this.f22638i += jC;
            }
            return jC;
        } catch (IOException e3) {
            N(e3, false);
            throw e3;
        }
    }

    public final void N(IOException iOException, boolean z2) {
        g gVar = this.f22639j;
        int i6 = gVar.f22657e;
        if (i6 == 6) {
            return;
        }
        if (i6 != 5) {
            throw new IllegalStateException("state: " + gVar.f22657e);
        }
        j jVar = this.f22636e;
        x xVar = jVar.f25776e;
        jVar.f25776e = x.f25815d;
        xVar.a();
        xVar.b();
        gVar.f22657e = 6;
        qn.e eVar = gVar.f22654b;
        if (eVar != null) {
            eVar.i(!z2, gVar, iOException);
        }
    }

    @Override // xn.v
    public final x a() {
        return this.f22636e;
    }
}

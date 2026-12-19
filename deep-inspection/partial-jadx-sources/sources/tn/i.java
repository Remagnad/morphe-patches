package tn;

import java.io.IOException;
import java.io.InterruptedIOException;
import java.net.ProtocolException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.TimeUnit;
import java.util.logging.Logger;

/* JADX INFO: loaded from: classes2.dex */
public final class i implements rn.d {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final List f23390f = on.c.n("connection", "host", "keep-alive", "proxy-connection", "te", "transfer-encoding", "encoding", "upgrade", ":method", ":path", ":scheme", ":authority");

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final List f23391g = on.c.n("connection", "host", "keep-alive", "proxy-connection", "te", "transfer-encoding", "encoding", "upgrade");

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final rn.g f23392a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final qn.e f23393b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final u f23394c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public z f23395d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final nn.u f23396e;

    public i(nn.t tVar, rn.g gVar, qn.e eVar, u uVar) {
        this.f23392a = gVar;
        this.f23393b = eVar;
        this.f23394c = uVar;
        nn.u uVar2 = nn.u.H2_PRIOR_KNOWLEDGE;
        this.f23396e = tVar.f18475h.contains(uVar2) ? uVar2 : nn.u.HTTP_2;
    }

    @Override // rn.d
    public final void a() throws InterruptedIOException {
        z zVar = this.f23395d;
        synchronized (zVar) {
            if (!zVar.f23474f && !zVar.e()) {
                throw new IllegalStateException("reply before requesting the sink");
            }
        }
        zVar.f23476h.close();
    }

    @Override // rn.d
    public final nn.b0 b(nn.a0 a0Var) {
        this.f23393b.f21062f.getClass();
        String strN = a0Var.N("Content-Type");
        long jA = rn.f.a(a0Var);
        h hVar = new h(this, this.f23395d.f23475g);
        Logger logger = xn.m.f25786a;
        return new nn.b0(strN, jA, new xn.q(hVar));
    }

    @Override // rn.d
    public final nn.z c(boolean z2) throws ProtocolException {
        nn.o oVar;
        z zVar = this.f23395d;
        synchronized (zVar) {
            zVar.f23477i.i();
            while (zVar.f23473e.isEmpty() && zVar.f23479k == null) {
                try {
                    zVar.g();
                } catch (Throwable th2) {
                    zVar.f23477i.o();
                    throw th2;
                }
            }
            zVar.f23477i.o();
            if (zVar.f23473e.isEmpty()) {
                throw new d0(zVar.f23479k);
            }
            oVar = (nn.o) zVar.f23473e.removeFirst();
        }
        nn.u uVar = this.f23396e;
        ArrayList arrayList = new ArrayList(20);
        int length = oVar.f18437a.length / 2;
        q0.c cVarG = null;
        for (int i6 = 0; i6 < length; i6++) {
            String strD = oVar.d(i6);
            String strF = oVar.f(i6);
            if (strD.equals(":status")) {
                cVarG = q0.c.g("HTTP/1.1 " + strF);
            } else if (!f23391g.contains(strD)) {
                qh.a.f20936h.getClass();
                arrayList.add(strD);
                arrayList.add(strF.trim());
            }
        }
        if (cVarG == null) {
            throw new ProtocolException("Expected ':status' header not present");
        }
        nn.z zVar2 = new nn.z();
        zVar2.f18519b = uVar;
        zVar2.f18520c = cVarG.f20459b;
        zVar2.f18521d = (String) cVarG.f20461d;
        String[] strArr = (String[]) arrayList.toArray(new String[arrayList.size()]);
        c4.c cVar = new c4.c(2);
        Collections.addAll(cVar.f3982a, strArr);
        zVar2.f18523f = cVar;
        if (z2) {
            qh.a.f20936h.getClass();
            if (zVar2.f18520c == 100) {
                return null;
            }
        }
        return zVar2;
    }

    @Override // rn.d
    public final void cancel() {
        z zVar = this.f23395d;
        if (zVar != null) {
            b bVar = b.CANCEL;
            if (zVar.d(bVar)) {
                zVar.f23472d.e0(zVar.f23471c, bVar);
            }
        }
    }

    @Override // rn.d
    public final xn.u d(nn.y yVar, long j10) {
        z zVar = this.f23395d;
        synchronized (zVar) {
            if (!zVar.f23474f && !zVar.e()) {
                throw new IllegalStateException("reply before requesting the sink");
            }
        }
        return zVar.f23476h;
    }

    @Override // rn.d
    public final void e() {
        this.f23394c.flush();
    }

    @Override // rn.d
    public final void f(nn.y yVar) {
        int i6;
        z zVar;
        if (this.f23395d != null) {
            return;
        }
        boolean z2 = true;
        boolean z3 = yVar.f18515d != null;
        nn.o oVar = yVar.f18514c;
        ArrayList arrayList = new ArrayList((oVar.f18437a.length / 2) + 4);
        arrayList.add(new c(c.f23355f, yVar.f18513b));
        xn.i iVar = c.f23356g;
        nn.p pVar = yVar.f18512a;
        arrayList.add(new c(iVar, gi.k.M(pVar)));
        String strA = yVar.a("Host");
        if (strA != null) {
            arrayList.add(new c(c.f23358i, strA));
        }
        arrayList.add(new c(c.f23357h, pVar.f18439a));
        int length = oVar.f18437a.length / 2;
        for (int i10 = 0; i10 < length; i10++) {
            xn.i iVarD = xn.i.d(oVar.d(i10).toLowerCase(Locale.US));
            if (!f23390f.contains(iVarD.m())) {
                arrayList.add(new c(iVarD, oVar.f(i10)));
            }
        }
        u uVar = this.f23394c;
        boolean z9 = !z3;
        synchronized (uVar.w) {
            synchronized (uVar) {
                if (uVar.f23435l > 1073741823) {
                    uVar.b0(b.REFUSED_STREAM);
                }
                if (uVar.f23436m) {
                    throw new a();
                }
                i6 = uVar.f23435l;
                uVar.f23435l = i6 + 2;
                zVar = new z(i6, uVar, z9, false, null);
                if (z3 && uVar.f23442s != 0 && zVar.f23470b != 0) {
                    z2 = false;
                }
                if (zVar.f()) {
                    uVar.f23432i.put(Integer.valueOf(i6), zVar);
                }
            }
            a0 a0Var = uVar.w;
            synchronized (a0Var) {
                if (a0Var.f23339k) {
                    throw new IOException("closed");
                }
                a0Var.a0(i6, arrayList, z9);
            }
        }
        if (z2) {
            a0 a0Var2 = uVar.w;
            synchronized (a0Var2) {
                if (a0Var2.f23339k) {
                    throw new IOException("closed");
                }
                a0Var2.f23335e.flush();
            }
        }
        this.f23395d = zVar;
        nn.v vVar = zVar.f23477i;
        long j10 = this.f23392a.f21838j;
        TimeUnit timeUnit = TimeUnit.MILLISECONDS;
        vVar.g(j10, timeUnit);
        this.f23395d.f23478j.g(this.f23392a.f21839k, timeUnit);
    }
}

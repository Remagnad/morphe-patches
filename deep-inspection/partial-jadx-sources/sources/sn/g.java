package sn;

import com.android.systemui.shared.system.QuickStepContract;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import gi.k;
import java.io.EOFException;
import java.io.IOException;
import java.net.Proxy;
import java.util.logging.Logger;
import nn.a0;
import nn.b0;
import nn.o;
import nn.p;
import nn.t;
import nn.u;
import nn.y;
import nn.z;
import xn.h;
import xn.m;
import xn.q;

/* JADX INFO: loaded from: classes2.dex */
public final class g implements rn.d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final t f22653a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final qn.e f22654b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final h f22655c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final xn.g f22656d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f22657e = 0;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public long f22658f = QuickStepContract.SYSUI_STATE_IME_SHOWING;

    public g(t tVar, qn.e eVar, h hVar, xn.g gVar) {
        this.f22653a = tVar;
        this.f22654b = eVar;
        this.f22655c = hVar;
        this.f22656d = gVar;
    }

    @Override // rn.d
    public final void a() {
        this.f22656d.flush();
    }

    @Override // rn.d
    public final b0 b(a0 a0Var) {
        qn.e eVar = this.f22654b;
        eVar.f21062f.getClass();
        String strN = a0Var.N("Content-Type");
        if (!rn.f.b(a0Var)) {
            e eVarG = g(0L);
            Logger logger = m.f25786a;
            return new b0(strN, 0L, new q(eVarG));
        }
        if ("chunked".equalsIgnoreCase(a0Var.N("Transfer-Encoding"))) {
            p pVar = a0Var.f18334e.f18512a;
            if (this.f22657e != 4) {
                throw new IllegalStateException("state: " + this.f22657e);
            }
            this.f22657e = 5;
            c cVar = new c(this, pVar);
            Logger logger2 = m.f25786a;
            return new b0(strN, -1L, new q(cVar));
        }
        long jA = rn.f.a(a0Var);
        if (jA != -1) {
            e eVarG2 = g(jA);
            Logger logger3 = m.f25786a;
            return new b0(strN, jA, new q(eVarG2));
        }
        if (this.f22657e != 4) {
            throw new IllegalStateException("state: " + this.f22657e);
        }
        this.f22657e = 5;
        eVar.f();
        f fVar = new f(this);
        Logger logger4 = m.f25786a;
        return new b0(strN, -1L, new q(fVar));
    }

    @Override // rn.d
    public final z c(boolean z2) {
        int i6 = this.f22657e;
        if (i6 != 1 && i6 != 3) {
            throw new IllegalStateException("state: " + this.f22657e);
        }
        try {
            String strW = this.f22655c.w(this.f22658f);
            this.f22658f -= (long) strW.length();
            q0.c cVarG = q0.c.g(strW);
            z zVar = new z();
            zVar.f18519b = (u) cVarG.f20460c;
            zVar.f18520c = cVarG.f20459b;
            zVar.f18521d = (String) cVarG.f20461d;
            zVar.f18523f = h().e();
            if (z2 && cVarG.f20459b == 100) {
                return null;
            }
            if (cVarG.f20459b == 100) {
                this.f22657e = 3;
                return zVar;
            }
            this.f22657e = 4;
            return zVar;
        } catch (EOFException e3) {
            IOException iOException = new IOException("unexpected end of stream on " + this.f22654b);
            iOException.initCause(e3);
            throw iOException;
        }
    }

    @Override // rn.d
    public final void cancel() {
        qn.b bVarB = this.f22654b.b();
        if (bVarB != null) {
            on.c.e(bVarB.f21042d);
        }
    }

    @Override // rn.d
    public final xn.u d(y yVar, long j10) {
        if ("chunked".equalsIgnoreCase(yVar.a("Transfer-Encoding"))) {
            if (this.f22657e == 1) {
                this.f22657e = 2;
                return new b(this);
            }
            throw new IllegalStateException("state: " + this.f22657e);
        }
        if (j10 == -1) {
            throw new IllegalStateException("Cannot stream a request body without chunked encoding or a known content length!");
        }
        if (this.f22657e == 1) {
            this.f22657e = 2;
            return new d(this, j10);
        }
        throw new IllegalStateException("state: " + this.f22657e);
    }

    @Override // rn.d
    public final void e() {
        this.f22656d.flush();
    }

    @Override // rn.d
    public final void f(y yVar) {
        Proxy.Type type = this.f22654b.b().f21041c.f18368b.type();
        StringBuilder sb2 = new StringBuilder();
        sb2.append(yVar.f18513b);
        sb2.append(' ');
        p pVar = yVar.f18512a;
        if (!pVar.f18439a.equals("https") && type == Proxy.Type.HTTP) {
            sb2.append(pVar);
        } else {
            sb2.append(k.M(pVar));
        }
        sb2.append(" HTTP/1.1");
        i(yVar.f18514c, sb2.toString());
    }

    public final e g(long j10) {
        if (this.f22657e == 4) {
            this.f22657e = 5;
            return new e(this, j10);
        }
        throw new IllegalStateException("state: " + this.f22657e);
    }

    public final o h() {
        c4.c cVar = new c4.c(2);
        while (true) {
            String strW = this.f22655c.w(this.f22658f);
            this.f22658f -= (long) strW.length();
            if (strW.length() == 0) {
                return new o(cVar);
            }
            qh.a.f20936h.getClass();
            int iIndexOf = strW.indexOf(PairAppsItem.DELIMITER_USER_ID, 1);
            if (iIndexOf != -1) {
                cVar.a(strW.substring(0, iIndexOf), strW.substring(iIndexOf + 1));
            } else if (strW.startsWith(PairAppsItem.DELIMITER_USER_ID)) {
                cVar.a("", strW.substring(1));
            } else {
                cVar.a("", strW);
            }
        }
    }

    public final void i(o oVar, String str) {
        if (this.f22657e != 0) {
            throw new IllegalStateException("state: " + this.f22657e);
        }
        xn.g gVar = this.f22656d;
        gVar.D(str).D("\r\n");
        int length = oVar.f18437a.length / 2;
        for (int i6 = 0; i6 < length; i6++) {
            gVar.D(oVar.d(i6)).D(": ").D(oVar.f(i6)).D("\r\n");
        }
        gVar.D("\r\n");
        this.f22657e = 1;
    }
}

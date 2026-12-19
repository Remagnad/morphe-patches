package rn;

import androidx.activity.result.j;
import androidx.appcompat.widget.b3;
import gi.k;
import java.net.ProtocolException;
import java.util.logging.Logger;
import nn.a0;
import nn.b0;
import nn.c0;
import nn.q;
import nn.y;
import nn.z;
import xn.m;
import xn.p;

/* JADX INFO: loaded from: classes2.dex */
public final class c implements q {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final boolean f21827a;

    public c(boolean z2) {
        this.f21827a = z2;
    }

    @Override // nn.q
    public final a0 a(g gVar) throws Throwable {
        a0 a0VarA;
        j jVar;
        long jCurrentTimeMillis = System.currentTimeMillis();
        gVar.f21836h.getClass();
        d dVar = gVar.f21831c;
        y yVar = gVar.f21834f;
        dVar.f(yVar);
        boolean zL = k.L(yVar.f18513b);
        qn.e eVar = gVar.f21830b;
        z zVarC = null;
        if (zL && (jVar = yVar.f18515d) != null) {
            if ("100-continue".equalsIgnoreCase(yVar.a("Expect"))) {
                dVar.e();
                zVarC = dVar.c(true);
            }
            if (zVarC == null) {
                b bVar = new b(dVar.d(yVar, jVar.f690e));
                Logger logger = m.f25786a;
                p pVar = new p(bVar);
                pVar.U((byte[]) jVar.f693j, jVar.f691h, jVar.f690e);
                pVar.close();
            } else {
                if (!(gVar.f21832d.f21046h != null)) {
                    eVar.f();
                }
            }
        }
        dVar.a();
        if (zVarC == null) {
            zVarC = dVar.c(false);
        }
        zVarC.f18518a = yVar;
        zVarC.f18522e = eVar.b().f21044f;
        zVarC.f18528k = jCurrentTimeMillis;
        zVarC.f18529l = System.currentTimeMillis();
        a0 a0VarA2 = zVarC.a();
        int i6 = a0VarA2.f18336i;
        if (i6 == 100) {
            z zVarC2 = dVar.c(false);
            zVarC2.f18518a = yVar;
            zVarC2.f18522e = eVar.b().f21044f;
            zVarC2.f18528k = jCurrentTimeMillis;
            zVarC2.f18529l = System.currentTimeMillis();
            a0VarA2 = zVarC2.a();
            i6 = a0VarA2.f18336i;
        }
        if (this.f21827a && i6 == 101) {
            z zVar = new z(a0VarA2);
            zVar.f18524g = on.c.f19547c;
            a0VarA = zVar.a();
        } else {
            z zVar2 = new z(a0VarA2);
            zVar2.f18524g = dVar.b(a0VarA2);
            a0VarA = zVar2.a();
        }
        if ("close".equalsIgnoreCase(a0VarA.f18334e.a("Connection")) || "close".equalsIgnoreCase(a0VarA.N("Connection"))) {
            eVar.f();
        }
        if (i6 == 204 || i6 == 205) {
            c0 c0Var = a0VarA.f18340m;
            if (((b0) c0Var).f18348h > 0) {
                StringBuilder sbF = b3.f("HTTP ", i6, " had non-zero Content-Length: ");
                sbF.append(((b0) c0Var).f18348h);
                throw new ProtocolException(sbF.toString());
            }
        }
        return a0VarA;
    }
}

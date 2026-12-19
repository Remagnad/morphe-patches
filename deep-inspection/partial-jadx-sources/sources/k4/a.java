package k4;

import com.honeyspace.common.constants.ParserConstants;
import f.u0;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public abstract class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final android.support.v4.media.n f16060a = android.support.v4.media.n.m("k", "x", ParserConstants.ATTR_Y);

    public static u0 a(l4.c cVar, a4.j jVar) {
        ArrayList arrayList = new ArrayList();
        if (cVar.f0() == 1) {
            cVar.N();
            while (cVar.a0()) {
                arrayList.add(new d4.m(jVar, p.b(cVar, jVar, m4.g.c(), u.f16111e, cVar.f0() == 3, false)));
            }
            cVar.Y();
            q.b(arrayList);
        } else {
            arrayList.add(new n4.a(o.b(cVar, m4.g.c())));
        }
        return new u0(24, arrayList);
    }

    public static g4.e b(l4.c cVar, a4.j jVar) {
        cVar.U();
        u0 u0VarA = null;
        g4.b bVarH0 = null;
        boolean z2 = false;
        g4.b bVarH1 = null;
        while (cVar.f0() != 4) {
            int iH0 = cVar.h0(f16060a);
            if (iH0 == 0) {
                u0VarA = a(cVar, jVar);
            } else if (iH0 != 1) {
                if (iH0 != 2) {
                    cVar.i0();
                    cVar.j0();
                } else if (cVar.f0() == 6) {
                    cVar.j0();
                    z2 = true;
                } else {
                    bVarH0 = k9.a.h0(cVar, jVar, true);
                }
            } else if (cVar.f0() == 6) {
                cVar.j0();
                z2 = true;
            } else {
                bVarH1 = k9.a.h0(cVar, jVar, true);
            }
        }
        cVar.Z();
        if (z2) {
            jVar.a("Lottie doesn't support expressions.");
        }
        return u0VarA != null ? u0VarA : new g4.c(bVarH1, bVarH0);
    }
}

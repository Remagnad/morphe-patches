package k4;

import android.graphics.PointF;
import android.view.animation.Interpolator;
import com.honeyspace.common.log.LoggingConstants;
import f.u0;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public abstract class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final android.support.v4.media.n f16066a = android.support.v4.media.n.m(LoggingConstants.VALUE_A, "p", "s", "rz", "r", "o", "so", "eo", "sk", "sa");

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final android.support.v4.media.n f16067b = android.support.v4.media.n.m("k");

    /* JADX WARN: Code duplicated, block: B:22:0x006a  */
    /* JADX WARN: Code duplicated, block: B:23:0x0098  */
    /* JADX WARN: Code duplicated, block: B:25:0x00a9  */
    /* JADX WARN: Code duplicated, block: B:89:0x01b9  */
    public static g4.d a(l4.c cVar, a4.j jVar) {
        boolean z2;
        g4.a aVar;
        g4.e eVar;
        g4.b bVarH0;
        List list;
        g4.b bVar;
        boolean z3 = cVar.f0() == 3;
        if (z3) {
            cVar.U();
        }
        g4.b bVar2 = null;
        g4.a aVar2 = null;
        g4.e eVarB = null;
        g4.b bVarH1 = null;
        g4.b bVarH2 = null;
        u0 u0VarA = null;
        g4.a aVarI0 = null;
        g4.b bVarH3 = null;
        g4.b bVarH4 = null;
        while (cVar.a0()) {
            switch (cVar.h0(f16066a)) {
                case 0:
                    aVar = aVar2;
                    eVar = eVarB;
                    cVar.U();
                    while (cVar.a0()) {
                        if (cVar.h0(f16067b) != 0) {
                            cVar.i0();
                            cVar.j0();
                        } else {
                            u0VarA = a.a(cVar, jVar);
                        }
                    }
                    cVar.Z();
                    aVar2 = aVar;
                    eVarB = eVar;
                    break;
                case 1:
                    eVarB = a.b(cVar, jVar);
                    break;
                case 2:
                    eVar = eVarB;
                    aVar2 = new g4.a(q.a(cVar, jVar, 1.0f, a0.f16061e, false), 4);
                    eVarB = eVar;
                    break;
                case 3:
                    jVar.a("Lottie doesn't support 3D layers.");
                    bVarH0 = k9.a.h0(cVar, jVar, false);
                    list = (List) bVarH0.f24615h;
                    if (list.isEmpty()) {
                        bVar = bVarH0;
                        aVar = aVar2;
                        eVar = eVarB;
                        list.add(new n4.a(jVar, Float.valueOf(0.0f), Float.valueOf(0.0f), (Interpolator) null, 0.0f, Float.valueOf(jVar.f95l)));
                    } else {
                        bVar = bVarH0;
                        aVar = aVar2;
                        eVar = eVarB;
                        if (((n4.a) list.get(0)).f18032b == null) {
                            list.set(0, new n4.a(jVar, Float.valueOf(0.0f), Float.valueOf(0.0f), (Interpolator) null, 0.0f, Float.valueOf(jVar.f95l)));
                        }
                    }
                    bVar2 = bVar;
                    aVar2 = aVar;
                    eVarB = eVar;
                    break;
                case 4:
                    bVarH0 = k9.a.h0(cVar, jVar, false);
                    list = (List) bVarH0.f24615h;
                    if (list.isEmpty()) {
                        bVar = bVarH0;
                        aVar = aVar2;
                        eVar = eVarB;
                        list.add(new n4.a(jVar, Float.valueOf(0.0f), Float.valueOf(0.0f), (Interpolator) null, 0.0f, Float.valueOf(jVar.f95l)));
                    } else {
                        bVar = bVarH0;
                        aVar = aVar2;
                        eVar = eVarB;
                        if (((n4.a) list.get(0)).f18032b == null) {
                            list.set(0, new n4.a(jVar, Float.valueOf(0.0f), Float.valueOf(0.0f), (Interpolator) null, 0.0f, Float.valueOf(jVar.f95l)));
                        }
                    }
                    bVar2 = bVar;
                    aVar2 = aVar;
                    eVarB = eVar;
                    break;
                case 5:
                    aVarI0 = k9.a.i0(cVar, jVar);
                    break;
                case 6:
                    bVarH3 = k9.a.h0(cVar, jVar, false);
                    break;
                case 7:
                    bVarH4 = k9.a.h0(cVar, jVar, false);
                    break;
                case 8:
                    bVarH2 = k9.a.h0(cVar, jVar, false);
                    break;
                case 9:
                    bVarH1 = k9.a.h0(cVar, jVar, false);
                    break;
                default:
                    cVar.i0();
                    cVar.j0();
                    break;
            }
        }
        g4.a aVar3 = aVar2;
        g4.e eVar2 = eVarB;
        if (z3) {
            cVar.Z();
        }
        u0 u0Var = u0VarA == null || (u0VarA.r() && ((PointF) ((n4.a) ((List) u0VarA.f10108h).get(0)).f18032b).equals(0.0f, 0.0f)) ? null : u0VarA;
        g4.e eVar3 = eVar2 == 0 || (!(eVar2 instanceof g4.c) && eVar2.r() && ((PointF) ((n4.a) eVar2.q().get(0)).f18032b).equals(0.0f, 0.0f)) ? null : eVar2;
        if (bVar2 == null || (bVar2.r() && ((Float) ((n4.a) ((List) bVar2.f24615h).get(0)).f18032b).floatValue() == 0.0f)) {
            bVar2 = null;
        }
        if (aVar3 == null) {
            z2 = true;
        } else {
            if (aVar3.r()) {
                n4.c cVar2 = (n4.c) ((n4.a) ((List) aVar3.f24615h).get(0)).f18032b;
                if (cVar2.f18054a == 1.0f && cVar2.f18055b == 1.0f) {
                    z2 = true;
                }
            }
            z2 = false;
        }
        g4.a aVar4 = z2 ? null : aVar3;
        if (bVarH2 == null || (bVarH2.r() && ((Float) ((n4.a) ((List) bVarH2.f24615h).get(0)).f18032b).floatValue() == 0.0f)) {
            bVarH2 = null;
        }
        return new g4.d(u0Var, eVar3, aVar4, bVar2, aVarI0, bVarH3, bVarH4, bVarH2, bVarH1 == null || (bVarH1.r() && (((Float) ((n4.a) ((List) bVarH1.f24615h).get(0)).f18032b).floatValue() > 0.0f ? 1 : (((Float) ((n4.a) ((List) bVarH1.f24615h).get(0)).f18032b).floatValue() == 0.0f ? 0 : -1)) == 0) ? null : bVarH1);
    }
}

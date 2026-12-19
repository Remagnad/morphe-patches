package k4;

import android.graphics.Color;
import android.view.animation.Interpolator;
import androidx.appcompat.widget.b3;
import com.honeyspace.common.log.LoggingConstants;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public abstract class r {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final android.support.v4.media.n f16103a = android.support.v4.media.n.m("nm", "ind", "refId", "ty", "parent", "sw", "sh", "sc", "ks", "tt", "masksProperties", "shapes", "t", "ef", "sr", "st", "w", "h", "ip", "op", "tm", "cl", "hd");

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final android.support.v4.media.n f16104b = android.support.v4.media.n.m("d", LoggingConstants.VALUE_A);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final android.support.v4.media.n f16105c = android.support.v4.media.n.m("ty", "nm");

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:190:0x037b  */
    /* JADX WARN: Code duplicated, block: B:232:0x03f6  */
    /* JADX WARN: Code duplicated, block: B:99:0x01e2  */
    /* JADX WARN: Failed to find 'out' block for switch in B:6:0x005d. Please report as an issue. */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r11v23 */
    /* JADX WARN: Type inference failed for: r11v26 */
    /* JADX WARN: Type inference failed for: r11v29 */
    /* JADX WARN: Type inference failed for: r11v32 */
    /* JADX WARN: Type inference failed for: r11v33 */
    /* JADX WARN: Type inference failed for: r11v47 */
    /* JADX WARN: Type inference failed for: r5v21 */
    /* JADX WARN: Type inference failed for: r5v24 */
    /* JADX WARN: Type inference failed for: r5v27 */
    /* JADX WARN: Type inference failed for: r5v30 */
    /* JADX WARN: Type inference failed for: r5v33 */
    /* JADX WARN: Type inference failed for: r5v34 */
    /* JADX WARN: Type inference failed for: r5v42 */
    public static i4.f a(l4.c cVar, a4.j jVar) {
        boolean z2;
        boolean z3;
        ?? r11;
        byte b3;
        g4.b bVar;
        g4.b bVar2;
        g4.b bVar3;
        g4.b bVar4;
        ?? r10;
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        cVar.U();
        Float fValueOf = Float.valueOf(1.0f);
        Float fValueOf2 = Float.valueOf(0.0f);
        boolean z9 = false;
        boolean z10 = true;
        float fC0 = 1.0f;
        int i6 = 0;
        int iC = 0;
        int iC2 = 0;
        int color = 0;
        int iC3 = 0;
        int iC4 = 0;
        boolean zB0 = false;
        int i10 = 1;
        long jD0 = 0;
        float fC1 = 0.0f;
        float fC2 = 0.0f;
        long jD1 = -1;
        String strE0 = null;
        String strE1 = null;
        g4.d dVarA = null;
        g4.a aVar = null;
        w8.h0 h0Var = null;
        g4.b bVarH0 = null;
        j4.c cVar2 = null;
        w8.h hVar = null;
        String strE2 = "UNSET";
        float fC3 = 0.0f;
        while (cVar.a0()) {
            char c3 = 2;
            switch (cVar.h0(f16103a)) {
                case 0:
                    z2 = z9;
                    strE2 = cVar.e0();
                    z9 = z2;
                    break;
                case 1:
                    jD0 = cVar.d0();
                    z10 = z10;
                    z9 = z9;
                    break;
                case 2:
                    z2 = z9;
                    strE1 = cVar.e0();
                    z9 = z2;
                    break;
                case 3:
                    z2 = z9;
                    z3 = z10;
                    int iD0 = cVar.d0();
                    i6 = 7;
                    if (iD0 < 6) {
                        i6 = b3.i(7)[iD0];
                    }
                    z10 = z3;
                    z9 = z2;
                    break;
                case 4:
                    jD1 = cVar.d0();
                    z10 = z10;
                    z9 = z9;
                    break;
                case 5:
                    z2 = z9;
                    z3 = z10;
                    iC = (int) (m4.g.c() * cVar.d0());
                    z10 = z3;
                    z9 = z2;
                    break;
                case 6:
                    z2 = z9;
                    z3 = z10;
                    iC2 = (int) (m4.g.c() * cVar.d0());
                    z10 = z3;
                    z9 = z2;
                    break;
                case 7:
                    z2 = z9;
                    color = Color.parseColor(cVar.e0());
                    z9 = z2;
                    break;
                case 8:
                    z2 = z9;
                    dVarA = c.a(cVar, jVar);
                    z9 = z2;
                    break;
                case 9:
                    z2 = z9;
                    int iD1 = cVar.d0();
                    if (iD1 >= b3.i(6).length) {
                        jVar.a("Unsupported matte type: " + iD1);
                        z3 = true;
                    } else {
                        i10 = b3.i(6)[iD1];
                        int iG = b3.g(i10);
                        if (iG == 3) {
                            jVar.a("Unsupported matte type: Luma");
                        } else if (iG == 4) {
                            jVar.a("Unsupported matte type: Luma Inverted");
                        }
                        z3 = true;
                        jVar.f98o++;
                    }
                    z10 = z3;
                    z9 = z2;
                    break;
                case 10:
                    g4.a aVar2 = null;
                    cVar.N();
                    while (cVar.a0()) {
                        cVar.U();
                        g4.a aVar3 = aVar2;
                        g4.a aVarI0 = aVar3;
                        boolean zB1 = false;
                        int i11 = 0;
                        while (cVar.a0()) {
                            String strP0 = cVar.p0();
                            strP0.getClass();
                            switch (strP0.hashCode()) {
                                case 111:
                                    if (!strP0.equals("o")) {
                                        r11 = -1;
                                    } else {
                                        r11 = 0;
                                    }
                                    break;
                                case 3588:
                                    if (!strP0.equals("pt")) {
                                        r11 = -1;
                                    } else {
                                        r11 = z10;
                                    }
                                    break;
                                case 104433:
                                    if (!strP0.equals("inv")) {
                                        r11 = -1;
                                    } else {
                                        r11 = 2;
                                    }
                                    break;
                                case 3357091:
                                    if (!strP0.equals("mode")) {
                                        r11 = -1;
                                    } else {
                                        r11 = 3;
                                    }
                                    break;
                                default:
                                    r11 = -1;
                                    break;
                            }
                            switch (r11) {
                                case 0:
                                    aVarI0 = k9.a.i0(cVar, jVar);
                                    z10 = true;
                                    break;
                                case 1:
                                    aVar3 = new g4.a(q.a(cVar, jVar, m4.g.c(), b0.f16064e, false), 5);
                                    z10 = true;
                                    break;
                                case 2:
                                    zB1 = cVar.b0();
                                    z10 = true;
                                    break;
                                case 3:
                                    String strE3 = cVar.e0();
                                    strE3.getClass();
                                    int iHashCode = strE3.hashCode();
                                    if (iHashCode != 97) {
                                        if (iHashCode != 105) {
                                            if (iHashCode != 110) {
                                                if (iHashCode == 115 && strE3.equals("s")) {
                                                    b3 = 3;
                                                } else {
                                                    b3 = -1;
                                                }
                                            } else if (strE3.equals("n")) {
                                                b3 = 2;
                                            } else {
                                                b3 = -1;
                                            }
                                        } else if (strE3.equals("i")) {
                                            b3 = 1;
                                        } else {
                                            b3 = -1;
                                        }
                                    } else if (strE3.equals(LoggingConstants.VALUE_A)) {
                                        b3 = 0;
                                    } else {
                                        b3 = -1;
                                    }
                                    if (b3 != 0) {
                                        if (b3 == 1) {
                                            jVar.a("Animation contains intersect masks. They are not supported but will be treated like add masks.");
                                            z10 = true;
                                            i11 = 3;
                                        } else if (b3 == 2) {
                                            z10 = true;
                                            i11 = 4;
                                        } else if (b3 == 3) {
                                            i11 = 2;
                                            z10 = true;
                                        } else {
                                            m4.b.b("Unknown mask mode " + strP0 + ". Defaulting to Add.");
                                        }
                                        break;
                                    }
                                    z10 = true;
                                    i11 = 1;
                                    break;
                                default:
                                    cVar.j0();
                                    break;
                            }
                        }
                        cVar.Z();
                        arrayList.add(new h4.f(i11, aVar3, aVarI0, zB1));
                        aVar2 = null;
                        z10 = true;
                    }
                    z2 = false;
                    jVar.f98o += arrayList.size();
                    cVar.Y();
                    z3 = true;
                    z10 = z3;
                    z9 = z2;
                    break;
                case 11:
                    cVar.N();
                    while (cVar.a0()) {
                        h4.b bVarA = f.a(cVar, jVar);
                        if (bVarA != null) {
                            arrayList2.add(bVarA);
                        }
                    }
                    cVar.Y();
                    z3 = z10;
                    z2 = false;
                    z10 = z3;
                    z9 = z2;
                    break;
                case 12:
                    cVar.U();
                    while (cVar.a0()) {
                        int iH0 = cVar.h0(f16104b);
                        if (iH0 == 0) {
                            aVar = new g4.a(q.a(cVar, jVar, 1.0f, g.f16077e, false), 6);
                        } else if (iH0 != z10) {
                            cVar.i0();
                            cVar.j0();
                        } else {
                            cVar.N();
                            if (cVar.a0()) {
                                android.support.v4.media.n nVar = b.f16062a;
                                cVar.U();
                                w8.h0 h0Var2 = null;
                                while (cVar.a0()) {
                                    if (cVar.h0(b.f16062a) != 0) {
                                        cVar.i0();
                                        cVar.j0();
                                    } else {
                                        cVar.U();
                                        g4.a aVarG0 = null;
                                        g4.a aVarG1 = null;
                                        g4.b bVarH1 = null;
                                        g4.b bVarH2 = null;
                                        while (cVar.a0()) {
                                            int iH1 = cVar.h0(b.f16063b);
                                            if (iH1 == 0) {
                                                aVarG0 = k9.a.g0(cVar, jVar);
                                            } else if (iH1 == z10) {
                                                aVarG1 = k9.a.g0(cVar, jVar);
                                            } else if (iH1 == 2) {
                                                bVarH1 = k9.a.h0(cVar, jVar, z10);
                                            } else if (iH1 != 3) {
                                                cVar.i0();
                                                cVar.j0();
                                            } else {
                                                bVarH2 = k9.a.h0(cVar, jVar, z10);
                                            }
                                        }
                                        cVar.Z();
                                        h0Var2 = new w8.h0(aVarG0, aVarG1, bVarH1, bVarH2);
                                    }
                                }
                                cVar.Z();
                                if (h0Var2 == null) {
                                    Object obj = null;
                                    h0Var2 = new w8.h0(obj, obj, obj, obj);
                                }
                                h0Var = h0Var2;
                            }
                            while (cVar.a0()) {
                                cVar.j0();
                            }
                            cVar.Y();
                        }
                    }
                    cVar.Z();
                    z9 = false;
                    break;
                case 13:
                    cVar.N();
                    ArrayList arrayList3 = new ArrayList();
                    while (cVar.a0()) {
                        cVar.U();
                        while (cVar.a0()) {
                            int iH2 = cVar.h0(f16105c);
                            if (iH2 == 0) {
                                int iD2 = cVar.d0();
                                if (iD2 == 29) {
                                    android.support.v4.media.n nVar2 = d.f16069a;
                                    cVar2 = null;
                                    while (cVar.a0()) {
                                        if (cVar.h0(d.f16069a) != 0) {
                                            cVar.i0();
                                            cVar.j0();
                                        } else {
                                            cVar.N();
                                            while (cVar.a0()) {
                                                cVar.U();
                                                j4.c cVar3 = null;
                                                while (true) {
                                                    boolean z11 = false;
                                                    while (true) {
                                                        if (cVar.a0()) {
                                                            int iH3 = cVar.h0(d.f16070b);
                                                            if (iH3 != 0) {
                                                                if (iH3 != z10) {
                                                                    cVar.i0();
                                                                    cVar.j0();
                                                                } else if (z11) {
                                                                    cVar3 = new j4.c(24, k9.a.h0(cVar, jVar, z10));
                                                                } else {
                                                                    cVar.j0();
                                                                }
                                                            } else if (cVar.d0() == 0) {
                                                                z11 = z10;
                                                            }
                                                        } else {
                                                            cVar.Z();
                                                            if (cVar3 != null) {
                                                                cVar2 = cVar3;
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                            cVar.Y();
                                        }
                                    }
                                } else if (iD2 == 25) {
                                    h hVar2 = new h();
                                    while (cVar.a0()) {
                                        if (cVar.h0(h.f16080f) != 0) {
                                            cVar.i0();
                                            cVar.j0();
                                        } else {
                                            cVar.N();
                                            while (cVar.a0()) {
                                                cVar.U();
                                                String strE4 = "";
                                                while (cVar.a0()) {
                                                    int iH4 = cVar.h0(h.f16081g);
                                                    if (iH4 == 0) {
                                                        strE4 = cVar.e0();
                                                    } else if (iH4 != z10) {
                                                        cVar.i0();
                                                        cVar.j0();
                                                    } else {
                                                        strE4.getClass();
                                                        switch (strE4) {
                                                            case "Distance":
                                                                r10 = 0;
                                                                break;
                                                            case "Opacity":
                                                                r10 = z10;
                                                                break;
                                                            case "Direction":
                                                                r10 = c3;
                                                                break;
                                                            case "Shadow Color":
                                                                r10 = 3;
                                                                break;
                                                            case "Softness":
                                                                r10 = 4;
                                                                break;
                                                            default:
                                                                r10 = -1;
                                                                break;
                                                        }
                                                        if (r10 == 0) {
                                                            hVar2.f16085d = k9.a.h0(cVar, jVar, z10);
                                                        } else if (r10 == z10) {
                                                            hVar2.f16083b = k9.a.h0(cVar, jVar, false);
                                                        } else if (r10 == c3) {
                                                            hVar2.f16084c = k9.a.h0(cVar, jVar, false);
                                                        } else if (r10 == 3) {
                                                            hVar2.f16082a = k9.a.g0(cVar, jVar);
                                                        } else if (r10 != 4) {
                                                            cVar.j0();
                                                        } else {
                                                            hVar2.f16086e = k9.a.h0(cVar, jVar, z10);
                                                        }
                                                    }
                                                }
                                                cVar.Z();
                                            }
                                            cVar.Y();
                                        }
                                    }
                                    g4.a aVar4 = hVar2.f16082a;
                                    hVar = (aVar4 == null || (bVar = hVar2.f16083b) == null || (bVar2 = hVar2.f16084c) == null || (bVar3 = hVar2.f16085d) == null || (bVar4 = hVar2.f16086e) == null) ? null : new w8.h(aVar4, bVar, bVar2, bVar3, bVar4, 2, 0);
                                }
                            } else if (iH2 != z10) {
                                cVar.i0();
                                cVar.j0();
                            } else {
                                arrayList3.add(cVar.e0());
                            }
                            c3 = 2;
                        }
                        cVar.Z();
                        c3 = 2;
                    }
                    cVar.Y();
                    jVar.a("Lottie doesn't support layer effects. If you are using them for  fills, strokes, trim paths etc. then try adding them directly as contents  in your shape. Found: " + arrayList3);
                    z9 = false;
                    break;
                case 14:
                    fC0 = (float) cVar.c0();
                    break;
                case 15:
                    fC1 = (float) cVar.c0();
                    break;
                case 16:
                    iC3 = (int) (m4.g.c() * cVar.d0());
                    break;
                case 17:
                    iC4 = (int) (m4.g.c() * cVar.d0());
                    break;
                case 18:
                    fC3 = (float) cVar.c0();
                    break;
                case 19:
                    fC2 = (float) cVar.c0();
                    break;
                case 20:
                    bVarH0 = k9.a.h0(cVar, jVar, z9);
                    break;
                case 21:
                    strE0 = cVar.e0();
                    break;
                case 22:
                    zB0 = cVar.b0();
                    break;
                default:
                    z2 = z9;
                    z3 = z10;
                    cVar.i0();
                    cVar.j0();
                    z10 = z3;
                    z9 = z2;
                    break;
            }
        }
        cVar.Z();
        ArrayList arrayList4 = new ArrayList();
        if (fC3 > 0.0f) {
            arrayList4.add(new n4.a(jVar, fValueOf2, fValueOf2, (Interpolator) null, 0.0f, Float.valueOf(fC3)));
        }
        if (fC2 <= 0.0f) {
            fC2 = jVar.f95l;
        }
        arrayList4.add(new n4.a(jVar, fValueOf, fValueOf, (Interpolator) null, fC3, Float.valueOf(fC2)));
        arrayList4.add(new n4.a(jVar, fValueOf2, fValueOf2, (Interpolator) null, fC2, Float.valueOf(Float.MAX_VALUE)));
        if (strE2.endsWith(".ai") || "ai".equals(strE0)) {
            jVar.a("Convert your Illustrator layers to shape layers.");
        }
        return new i4.f(arrayList2, jVar, strE2, jD0, i6, jD1, strE1, arrayList, dVarA, iC, iC2, color, fC0, fC1, iC3, iC4, aVar, h0Var, arrayList4, i10, bVarH0, zB0, cVar2, hVar);
    }
}

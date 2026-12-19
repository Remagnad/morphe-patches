package k4;

import android.graphics.Path;
import androidx.appcompat.widget.b3;
import java.io.EOFException;
import java.util.ArrayList;
import java.util.Collections;

/* JADX INFO: loaded from: classes.dex */
public abstract class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final android.support.v4.media.n f16074a = android.support.v4.media.n.m("ty", "d");

    /* JADX WARN: Code duplicated, block: B:162:0x022d  */
    /* JADX WARN: Code duplicated, block: B:457:0x07b4 A[LOOP:1: B:455:0x07ae->B:457:0x07b4, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:97:0x011b  */
    public static h4.b a(l4.c cVar, a4.j jVar) throws l4.a, EOFException {
        String strE0;
        byte b3;
        h4.b aVar;
        byte b10;
        cVar.U();
        int iD0 = 2;
        while (true) {
            if (!cVar.a0()) {
                strE0 = null;
                break;
            }
            int iH0 = cVar.h0(f16074a);
            if (iH0 == 0) {
                strE0 = cVar.e0();
                break;
            }
            if (iH0 != 1) {
                cVar.i0();
                cVar.j0();
            } else {
                iD0 = cVar.d0();
            }
        }
        if (strE0 == null) {
            return null;
        }
        int iHashCode = strE0.hashCode();
        boolean zB0 = false;
        boolean zB1 = false;
        int i6 = 0;
        if (iHashCode != 3239) {
            if (iHashCode != 3270) {
                if (iHashCode != 3295) {
                    if (iHashCode != 3488) {
                        if (iHashCode != 3646) {
                            if (iHashCode != 3669) {
                                if (iHashCode != 3679) {
                                    if (iHashCode != 3681) {
                                        if (iHashCode != 3705) {
                                            if (iHashCode != 3710) {
                                                if (iHashCode != 3307) {
                                                    if (iHashCode != 3308) {
                                                        if (iHashCode != 3633) {
                                                            if (iHashCode == 3634 && strE0.equals("rd")) {
                                                                b3 = 7;
                                                            } else {
                                                                b3 = -1;
                                                            }
                                                        } else if (strE0.equals("rc")) {
                                                            b3 = 6;
                                                        } else {
                                                            b3 = -1;
                                                        }
                                                    } else if (strE0.equals("gs")) {
                                                        b3 = 4;
                                                    } else {
                                                        b3 = -1;
                                                    }
                                                } else if (strE0.equals("gr")) {
                                                    b3 = 3;
                                                } else {
                                                    b3 = -1;
                                                }
                                            } else if (strE0.equals("tr")) {
                                                b3 = 13;
                                            } else {
                                                b3 = -1;
                                            }
                                        } else if (strE0.equals("tm")) {
                                            b3 = 12;
                                        } else {
                                            b3 = -1;
                                        }
                                    } else if (strE0.equals("st")) {
                                        b3 = 11;
                                    } else {
                                        b3 = -1;
                                    }
                                } else if (strE0.equals("sr")) {
                                    b3 = 10;
                                } else {
                                    b3 = -1;
                                }
                            } else if (strE0.equals("sh")) {
                                b3 = 9;
                            } else {
                                b3 = -1;
                            }
                        } else if (strE0.equals("rp")) {
                            b3 = 8;
                        } else {
                            b3 = -1;
                        }
                    } else if (strE0.equals("mm")) {
                        b3 = 5;
                    } else {
                        b3 = -1;
                    }
                } else if (strE0.equals("gf")) {
                    b3 = 2;
                } else {
                    b3 = -1;
                }
            } else if (strE0.equals("fl")) {
                b3 = 1;
            } else {
                b3 = -1;
            }
        } else if (strE0.equals("el")) {
            b3 = 0;
        } else {
            b3 = -1;
        }
        switch (b3) {
            case 0:
                android.support.v4.media.n nVar = e.f16072a;
                boolean z2 = iD0 == 3;
                String strE1 = null;
                g4.e eVarB = null;
                g4.a aVarJ0 = null;
                boolean zB2 = false;
                while (cVar.a0()) {
                    int iH1 = cVar.h0(e.f16072a);
                    if (iH1 == 0) {
                        strE1 = cVar.e0();
                    } else if (iH1 == 1) {
                        eVarB = a.b(cVar, jVar);
                    } else if (iH1 == 2) {
                        aVarJ0 = k9.a.j0(cVar, jVar);
                    } else if (iH1 == 3) {
                        zB2 = cVar.b0();
                    } else if (iH1 != 4) {
                        cVar.i0();
                        cVar.j0();
                    } else {
                        z2 = cVar.d0() == 3;
                    }
                }
                aVar = new h4.a(strE1, eVarB, aVarJ0, z2, zB2);
                while (cVar.a0()) {
                    cVar.j0();
                }
                cVar.Z();
                return aVar;
            case 1:
                android.support.v4.media.n nVar2 = c0.f16068a;
                g4.a aVar2 = null;
                String strE2 = null;
                int iD1 = 1;
                g4.a aVarG0 = null;
                boolean zB3 = false;
                boolean zB4 = false;
                while (cVar.a0()) {
                    int iH2 = cVar.h0(c0.f16068a);
                    if (iH2 == 0) {
                        strE2 = cVar.e0();
                    } else if (iH2 == 1) {
                        aVarG0 = k9.a.g0(cVar, jVar);
                    } else if (iH2 == 2) {
                        aVar2 = k9.a.i0(cVar, jVar);
                    } else if (iH2 == 3) {
                        zB3 = cVar.b0();
                    } else if (iH2 == 4) {
                        iD1 = cVar.d0();
                    } else if (iH2 != 5) {
                        cVar.i0();
                        cVar.j0();
                    } else {
                        zB4 = cVar.b0();
                    }
                }
                if (aVar2 == null) {
                    aVar2 = new g4.a(Collections.singletonList(new n4.a(100)), 2);
                }
                aVar = new h4.l(strE2, zB3, iD1 == 1 ? Path.FillType.WINDING : Path.FillType.EVEN_ODD, aVarG0, aVar2, zB4);
                while (cVar.a0()) {
                    cVar.j0();
                }
                cVar.Z();
                return aVar;
            case 2:
                android.support.v4.media.n nVar3 = l.f16091a;
                g4.a aVarI0 = null;
                Path.FillType fillType = Path.FillType.WINDING;
                String strE3 = null;
                g4.a aVar3 = null;
                g4.a aVarJ1 = null;
                g4.a aVarJ2 = null;
                int i10 = 0;
                boolean zB5 = false;
                while (cVar.a0()) {
                    switch (cVar.h0(l.f16091a)) {
                        case 0:
                            strE3 = cVar.e0();
                            break;
                        case 1:
                            cVar.U();
                            int iD2 = -1;
                            while (cVar.a0()) {
                                int iH3 = cVar.h0(l.f16092b);
                                if (iH3 == 0) {
                                    iD2 = cVar.d0();
                                } else if (iH3 != 1) {
                                    cVar.i0();
                                    cVar.j0();
                                } else {
                                    aVar3 = new g4.a(q.a(cVar, jVar, 1.0f, new j3.g(iD2), false), 1);
                                }
                            }
                            cVar.Z();
                            break;
                        case 2:
                            aVarI0 = k9.a.i0(cVar, jVar);
                            break;
                        case 3:
                            i10 = cVar.d0() != 1 ? 2 : 1;
                            break;
                        case 4:
                            aVarJ1 = k9.a.j0(cVar, jVar);
                            break;
                        case 5:
                            aVarJ2 = k9.a.j0(cVar, jVar);
                            break;
                        case 6:
                            fillType = cVar.d0() == 1 ? Path.FillType.WINDING : Path.FillType.EVEN_ODD;
                            break;
                        case 7:
                            zB5 = cVar.b0();
                            break;
                        default:
                            cVar.i0();
                            cVar.j0();
                            break;
                    }
                }
                aVar = new h4.d(strE3, i10, fillType, aVar3, aVarI0 == null ? new g4.a(Collections.singletonList(new n4.a(100)), 2) : aVarI0, aVarJ1, aVarJ2, zB5);
                while (cVar.a0()) {
                    cVar.j0();
                }
                cVar.Z();
                return aVar;
            case 3:
                android.support.v4.media.n nVar4 = d0.f16071a;
                ArrayList arrayList = new ArrayList();
                String strE4 = null;
                while (cVar.a0()) {
                    int iH4 = cVar.h0(d0.f16071a);
                    if (iH4 == 0) {
                        strE4 = cVar.e0();
                    } else if (iH4 == 1) {
                        zB0 = cVar.b0();
                    } else if (iH4 != 2) {
                        cVar.j0();
                    } else {
                        cVar.N();
                        while (cVar.a0()) {
                            h4.b bVarA = a(cVar, jVar);
                            if (bVarA != null) {
                                arrayList.add(bVarA);
                            }
                        }
                        cVar.Y();
                    }
                }
                aVar = new h4.m(strE4, arrayList, zB0);
                while (cVar.a0()) {
                    cVar.j0();
                }
                cVar.Z();
                return aVar;
            case 4:
                android.support.v4.media.n nVar5 = m.f16093a;
                ArrayList arrayList2 = new ArrayList();
                g4.a aVarI1 = null;
                g4.a aVar4 = null;
                g4.a aVarJ3 = null;
                int i11 = 0;
                int i12 = 0;
                boolean zB6 = false;
                float fC0 = 0.0f;
                g4.a aVarJ4 = null;
                g4.b bVarH0 = null;
                g4.b bVar = null;
                String strE5 = null;
                int i13 = 0;
                while (cVar.a0()) {
                    switch (cVar.h0(m.f16093a)) {
                        case 0:
                            strE5 = cVar.e0();
                            break;
                        case 1:
                            cVar.U();
                            int iD3 = -1;
                            while (cVar.a0()) {
                                int iH5 = cVar.h0(m.f16094b);
                                if (iH5 == 0) {
                                    iD3 = cVar.d0();
                                } else if (iH5 != 1) {
                                    cVar.i0();
                                    cVar.j0();
                                } else {
                                    aVar4 = new g4.a(q.a(cVar, jVar, 1.0f, new j3.g(iD3), false), 1);
                                }
                            }
                            cVar.Z();
                            break;
                        case 2:
                            aVarI1 = k9.a.i0(cVar, jVar);
                            break;
                        case 3:
                            i13 = cVar.d0() != 1 ? 2 : 1;
                            break;
                        case 4:
                            aVarJ3 = k9.a.j0(cVar, jVar);
                            break;
                        case 5:
                            aVarJ4 = k9.a.j0(cVar, jVar);
                            break;
                        case 6:
                            bVarH0 = k9.a.h0(cVar, jVar, true);
                            break;
                        case 7:
                            i11 = b3.i(3)[cVar.d0() - 1];
                            break;
                        case 8:
                            i12 = b3.i(3)[cVar.d0() - 1];
                            break;
                        case 9:
                            fC0 = (float) cVar.c0();
                            break;
                        case 10:
                            zB6 = cVar.b0();
                            break;
                        case 11:
                            cVar.N();
                            while (cVar.a0()) {
                                cVar.U();
                                g4.b bVarH1 = null;
                                String strE6 = null;
                                while (cVar.a0()) {
                                    int iH6 = cVar.h0(m.f16095c);
                                    if (iH6 == 0) {
                                        strE6 = cVar.e0();
                                    } else if (iH6 != 1) {
                                        cVar.i0();
                                        cVar.j0();
                                    } else {
                                        bVarH1 = k9.a.h0(cVar, jVar, true);
                                    }
                                }
                                cVar.Z();
                                if (strE6.equals("o")) {
                                    bVar = bVarH1;
                                } else if (strE6.equals("d") || strE6.equals("g")) {
                                    jVar.f97n = true;
                                    arrayList2.add(bVarH1);
                                }
                            }
                            cVar.Y();
                            if (arrayList2.size() == 1) {
                                arrayList2.add((g4.b) arrayList2.get(0));
                            }
                            break;
                        default:
                            cVar.i0();
                            cVar.j0();
                            break;
                    }
                }
                aVar = new h4.e(strE5, i13, aVar4, aVarI1 == null ? new g4.a(Collections.singletonList(new n4.a(100)), 2) : aVarI1, aVarJ3, aVarJ4, bVarH0, i11, i12, fC0, arrayList2, bVar, zB6);
                while (cVar.a0()) {
                    cVar.j0();
                }
                cVar.Z();
                return aVar;
            case 5:
                android.support.v4.media.n nVar6 = t.f16110a;
                String strE7 = null;
                boolean zB7 = false;
                while (cVar.a0()) {
                    int iH7 = cVar.h0(t.f16110a);
                    if (iH7 == 0) {
                        strE7 = cVar.e0();
                    } else if (iH7 == 1) {
                        int iD4 = cVar.d0();
                        if (iD4 != 1) {
                            if (iD4 == 2) {
                                i6 = 2;
                            } else if (iD4 == 3) {
                                i6 = 3;
                            } else if (iD4 == 4) {
                                i6 = 4;
                            } else if (iD4 == 5) {
                                i6 = 5;
                            }
                        }
                        i6 = 1;
                    } else if (iH7 != 2) {
                        cVar.i0();
                        cVar.j0();
                    } else {
                        zB7 = cVar.b0();
                    }
                }
                h4.g gVar = new h4.g(strE7, i6, zB7);
                jVar.a("Animation contains merge paths. Merge paths are only supported on KitKat+ and must be manually enabled by calling enableMergePathsForKitKatAndAbove().");
                aVar = gVar;
                while (cVar.a0()) {
                    cVar.j0();
                }
                cVar.Z();
                return aVar;
            case 6:
                android.support.v4.media.n nVar7 = x.f16114a;
                String strE8 = null;
                g4.e eVarB2 = null;
                g4.a aVarJ5 = null;
                g4.b bVarH2 = null;
                boolean zB8 = false;
                while (cVar.a0()) {
                    int iH8 = cVar.h0(x.f16114a);
                    if (iH8 == 0) {
                        strE8 = cVar.e0();
                    } else if (iH8 == 1) {
                        eVarB2 = a.b(cVar, jVar);
                    } else if (iH8 == 2) {
                        aVarJ5 = k9.a.j0(cVar, jVar);
                    } else if (iH8 == 3) {
                        bVarH2 = k9.a.h0(cVar, jVar, true);
                    } else if (iH8 != 4) {
                        cVar.j0();
                    } else {
                        zB8 = cVar.b0();
                    }
                }
                aVar = new h4.i(strE8, eVarB2, aVarJ5, bVarH2, zB8);
                while (cVar.a0()) {
                    cVar.j0();
                }
                cVar.Z();
                return aVar;
            case 7:
                android.support.v4.media.n nVar8 = z.f16116a;
                String strE9 = null;
                g4.b bVarH3 = null;
                while (cVar.a0()) {
                    int iH9 = cVar.h0(z.f16116a);
                    if (iH9 == 0) {
                        strE9 = cVar.e0();
                    } else if (iH9 == 1) {
                        bVarH3 = k9.a.h0(cVar, jVar, true);
                    } else if (iH9 != 2) {
                        cVar.j0();
                    } else {
                        zB1 = cVar.b0();
                    }
                }
                aVar = zB1 ? null : new h4.j(strE9, bVarH3);
                while (cVar.a0()) {
                    cVar.j0();
                }
                cVar.Z();
                return aVar;
            case 8:
                android.support.v4.media.n nVar9 = y.f16115a;
                String strE10 = null;
                g4.b bVarH4 = null;
                g4.b bVarH5 = null;
                g4.d dVarA = null;
                boolean zB9 = false;
                while (cVar.a0()) {
                    int iH10 = cVar.h0(y.f16115a);
                    if (iH10 == 0) {
                        strE10 = cVar.e0();
                    } else if (iH10 == 1) {
                        bVarH4 = k9.a.h0(cVar, jVar, false);
                    } else if (iH10 == 2) {
                        bVarH5 = k9.a.h0(cVar, jVar, false);
                    } else if (iH10 == 3) {
                        dVarA = c.a(cVar, jVar);
                    } else if (iH10 != 4) {
                        cVar.j0();
                    } else {
                        zB9 = cVar.b0();
                    }
                }
                aVar = new h4.i(strE10, bVarH4, bVarH5, dVarA, zB9);
                while (cVar.a0()) {
                    cVar.j0();
                }
                cVar.Z();
                return aVar;
            case 9:
                android.support.v4.media.n nVar10 = e0.f16073a;
                g4.a aVar5 = null;
                String strE11 = null;
                int iD5 = 0;
                boolean zB10 = false;
                while (cVar.a0()) {
                    int iH11 = cVar.h0(e0.f16073a);
                    if (iH11 == 0) {
                        strE11 = cVar.e0();
                    } else if (iH11 == 1) {
                        iD5 = cVar.d0();
                    } else if (iH11 == 2) {
                        aVar5 = new g4.a(q.a(cVar, jVar, m4.g.c(), b0.f16064e, false), 5);
                    } else if (iH11 != 3) {
                        cVar.j0();
                    } else {
                        zB10 = cVar.b0();
                    }
                }
                aVar = new h4.n(strE11, iD5, aVar5, zB10);
                while (cVar.a0()) {
                    cVar.j0();
                }
                cVar.Z();
                return aVar;
            case 10:
                android.support.v4.media.n nVar11 = w.f16113a;
                boolean z3 = iD0 == 3;
                String strE12 = null;
                g4.b bVarH6 = null;
                g4.e eVarB3 = null;
                g4.b bVarH7 = null;
                g4.b bVarH8 = null;
                int i14 = 0;
                boolean zB11 = false;
                g4.b bVarH9 = null;
                g4.b bVarH10 = null;
                g4.b bVarH11 = null;
                while (cVar.a0()) {
                    switch (cVar.h0(w.f16113a)) {
                        case 0:
                            strE12 = cVar.e0();
                            break;
                        case 1:
                            int iD6 = cVar.d0();
                            int[] iArrI = b3.i(2);
                            int length = iArrI.length;
                            int i15 = 0;
                            while (true) {
                                if (i15 >= length) {
                                    i14 = 0;
                                }
                                i14 = iArrI[i15];
                                if (com.honeyspace.ui.common.parser.a.b(i14) == iD6) {
                                }
                                i15++;
                                break;
                                break;
                            }
                            break;
                        case 2:
                            bVarH6 = k9.a.h0(cVar, jVar, false);
                            break;
                        case 3:
                            eVarB3 = a.b(cVar, jVar);
                            break;
                        case 4:
                            bVarH7 = k9.a.h0(cVar, jVar, false);
                            break;
                        case 5:
                            bVarH9 = k9.a.h0(cVar, jVar, true);
                            break;
                        case 6:
                            bVarH11 = k9.a.h0(cVar, jVar, false);
                            break;
                        case 7:
                            bVarH8 = k9.a.h0(cVar, jVar, true);
                            break;
                        case 8:
                            bVarH10 = k9.a.h0(cVar, jVar, false);
                            break;
                        case 9:
                            zB11 = cVar.b0();
                            break;
                        case 10:
                            z3 = cVar.d0() == 3;
                            break;
                        default:
                            cVar.i0();
                            cVar.j0();
                            break;
                    }
                }
                aVar = new h4.h(strE12, i14, bVarH6, eVarB3, bVarH7, bVarH8, bVarH9, bVarH10, bVarH11, zB11, z3);
                while (cVar.a0()) {
                    cVar.j0();
                }
                cVar.Z();
                return aVar;
            case 11:
                android.support.v4.media.n nVar12 = f0.f16075a;
                ArrayList arrayList3 = new ArrayList();
                g4.a aVarI2 = null;
                String strE13 = null;
                g4.b bVar2 = null;
                g4.a aVarG1 = null;
                g4.b bVarH12 = null;
                int i16 = 0;
                int i17 = 0;
                boolean zB12 = false;
                float fC1 = 0.0f;
                while (cVar.a0()) {
                    switch (cVar.h0(f0.f16075a)) {
                        case 0:
                            strE13 = cVar.e0();
                            break;
                        case 1:
                            aVarG1 = k9.a.g0(cVar, jVar);
                            break;
                        case 2:
                            bVarH12 = k9.a.h0(cVar, jVar, true);
                            break;
                        case 3:
                            aVarI2 = k9.a.i0(cVar, jVar);
                            break;
                        case 4:
                            i16 = b3.i(3)[cVar.d0() - 1];
                            break;
                        case 5:
                            i17 = b3.i(3)[cVar.d0() - 1];
                            break;
                        case 6:
                            fC1 = (float) cVar.c0();
                            break;
                        case 7:
                            zB12 = cVar.b0();
                            break;
                        case 8:
                            cVar.N();
                            while (cVar.a0()) {
                                cVar.U();
                                g4.b bVarH13 = null;
                                String strE14 = null;
                                while (cVar.a0()) {
                                    int iH12 = cVar.h0(f0.f16076b);
                                    if (iH12 == 0) {
                                        strE14 = cVar.e0();
                                    } else if (iH12 != 1) {
                                        cVar.i0();
                                        cVar.j0();
                                    } else {
                                        bVarH13 = k9.a.h0(cVar, jVar, true);
                                    }
                                }
                                cVar.Z();
                                strE14.getClass();
                                int iHashCode2 = strE14.hashCode();
                                if (iHashCode2 != 100) {
                                    if (iHashCode2 != 103) {
                                        if (iHashCode2 == 111 && strE14.equals("o")) {
                                            b10 = 2;
                                        } else {
                                            b10 = -1;
                                        }
                                    } else if (strE14.equals("g")) {
                                        b10 = 1;
                                    } else {
                                        b10 = -1;
                                    }
                                } else if (strE14.equals("d")) {
                                    b10 = 0;
                                } else {
                                    b10 = -1;
                                }
                                if (b10 == 0 || b10 == 1) {
                                    jVar.f97n = true;
                                    arrayList3.add(bVarH13);
                                } else if (b10 == 2) {
                                    bVar2 = bVarH13;
                                }
                            }
                            cVar.Y();
                            if (arrayList3.size() == 1) {
                                arrayList3.add((g4.b) arrayList3.get(0));
                            }
                            break;
                        default:
                            cVar.j0();
                            break;
                    }
                }
                aVar = new h4.o(strE13, bVar2, arrayList3, aVarG1, aVarI2 == null ? new g4.a(Collections.singletonList(new n4.a(100)), 2) : aVarI2, bVarH12, i16, i17, fC1, zB12);
                while (cVar.a0()) {
                    cVar.j0();
                }
                cVar.Z();
                return aVar;
            case 12:
                android.support.v4.media.n nVar13 = g0.f16079a;
                String strE15 = null;
                g4.b bVarH14 = null;
                g4.b bVarH15 = null;
                g4.b bVarH16 = null;
                int i18 = 0;
                boolean zB13 = false;
                while (cVar.a0()) {
                    int iH13 = cVar.h0(g0.f16079a);
                    if (iH13 == 0) {
                        bVarH14 = k9.a.h0(cVar, jVar, false);
                    } else if (iH13 == 1) {
                        bVarH15 = k9.a.h0(cVar, jVar, false);
                    } else if (iH13 == 2) {
                        bVarH16 = k9.a.h0(cVar, jVar, false);
                    } else if (iH13 == 3) {
                        strE15 = cVar.e0();
                    } else if (iH13 == 4) {
                        int iD7 = cVar.d0();
                        if (iD7 == 1) {
                            i18 = 1;
                        } else {
                            if (iD7 != 2) {
                                throw new IllegalArgumentException(android.support.v4.media.e.l("Unknown trim path type ", iD7));
                            }
                            i18 = 2;
                        }
                    } else if (iH13 != 5) {
                        cVar.j0();
                    } else {
                        zB13 = cVar.b0();
                    }
                }
                aVar = new h4.p(strE15, i18, bVarH14, bVarH15, bVarH16, zB13);
                while (cVar.a0()) {
                    cVar.j0();
                }
                cVar.Z();
                return aVar;
            case 13:
                aVar = c.a(cVar, jVar);
                while (cVar.a0()) {
                    cVar.j0();
                }
                cVar.Z();
                return aVar;
            default:
                m4.b.b("Unknown shape type ".concat(strE0));
                while (cVar.a0()) {
                    cVar.j0();
                }
                cVar.Z();
                return aVar;
        }
    }
}

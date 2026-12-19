package k4;

import android.graphics.Rect;
import java.util.ArrayList;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public abstract class s {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final android.support.v4.media.n f16106a = android.support.v4.media.n.m("w", "h", "ip", "op", "fr", "v", "layers", "assets", "fonts", "chars", "markers");

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final android.support.v4.media.n f16107b = android.support.v4.media.n.m("id", "layers", "w", "h", "p", "u");

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final android.support.v4.media.n f16108c = android.support.v4.media.n.m("list");

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final android.support.v4.media.n f16109d = android.support.v4.media.n.m("cm", "tm", "dr");

    /* JADX WARN: Failed to find 'out' block for switch in B:6:0x0046. Please report as an issue. */
    public static a4.j a(l4.c cVar) {
        float f10;
        float f11;
        int i6;
        float f12;
        androidx.collection.d dVar;
        float f13;
        float fC = m4.g.c();
        androidx.collection.d dVar2 = new androidx.collection.d();
        ArrayList arrayList = new ArrayList();
        HashMap map = new HashMap();
        HashMap map2 = new HashMap();
        HashMap map3 = new HashMap();
        ArrayList arrayList2 = new ArrayList();
        androidx.collection.l lVar = new androidx.collection.l();
        a4.j jVar = new a4.j();
        cVar.U();
        int iD0 = 0;
        float fC0 = 0.0f;
        float fC1 = 0.0f;
        float fC2 = 0.0f;
        int iD1 = 0;
        while (cVar.a0()) {
            float f14 = fC0;
            switch (cVar.h0(f16106a)) {
                case 0:
                    iD1 = cVar.d0();
                    dVar2 = dVar2;
                    fC0 = f14;
                    fC = fC;
                    fC1 = fC1;
                    arrayList2 = arrayList2;
                    fC2 = fC2;
                    map3 = map3;
                    lVar = lVar;
                    break;
                case 1:
                    iD0 = cVar.d0();
                    dVar2 = dVar2;
                    fC0 = f14;
                    fC = fC;
                    fC1 = fC1;
                    arrayList2 = arrayList2;
                    fC2 = fC2;
                    map3 = map3;
                    lVar = lVar;
                    break;
                case 2:
                    fC1 = (float) cVar.c0();
                    fC0 = f14;
                    dVar2 = dVar2;
                    fC = fC;
                    arrayList2 = arrayList2;
                    map3 = map3;
                    lVar = lVar;
                    iD0 = iD0;
                    break;
                case 3:
                    fC2 = ((float) cVar.c0()) - 0.01f;
                    fC0 = f14;
                    dVar2 = dVar2;
                    fC = fC;
                    arrayList2 = arrayList2;
                    map3 = map3;
                    lVar = lVar;
                    iD0 = iD0;
                    break;
                case 4:
                    fC = fC;
                    map3 = map3;
                    arrayList2 = arrayList2;
                    lVar = lVar;
                    iD0 = iD0;
                    dVar2 = dVar2;
                    fC0 = (float) cVar.c0();
                    dVar2 = dVar2;
                    fC = fC;
                    arrayList2 = arrayList2;
                    map3 = map3;
                    lVar = lVar;
                    iD0 = iD0;
                    break;
                case 5:
                    fC = fC;
                    map3 = map3;
                    arrayList2 = arrayList2;
                    lVar = lVar;
                    iD0 = iD0;
                    f10 = fC1;
                    f11 = fC2;
                    dVar2 = dVar2;
                    String[] strArrSplit = cVar.e0().split("\\.");
                    int i10 = Integer.parseInt(strArrSplit[0]);
                    int i11 = Integer.parseInt(strArrSplit[1]);
                    if (!(i10 >= 4 && (i10 > 4 || (i11 >= 4 && (i11 > 4 || Integer.parseInt(strArrSplit[2]) >= 0))))) {
                        jVar.a("Lottie only supports bodymovin >= 4.4.0");
                    }
                    fC0 = f14;
                    fC1 = f10;
                    fC2 = f11;
                    dVar2 = dVar2;
                    fC = fC;
                    arrayList2 = arrayList2;
                    map3 = map3;
                    lVar = lVar;
                    iD0 = iD0;
                    break;
                case 6:
                    fC = fC;
                    androidx.collection.d dVar3 = dVar2;
                    map3 = map3;
                    arrayList2 = arrayList2;
                    lVar = lVar;
                    iD0 = iD0;
                    f10 = fC1;
                    f11 = fC2;
                    cVar.N();
                    int i12 = 0;
                    while (cVar.a0()) {
                        i4.f fVarA = r.a(cVar, jVar);
                        if (fVarA.f14037e == 3) {
                            i12++;
                        }
                        arrayList.add(fVarA);
                        androidx.collection.d dVar4 = dVar3;
                        dVar4.e(fVarA, fVarA.f14036d);
                        if (i12 > 4) {
                            m4.b.b("You have " + i12 + " images. Lottie should primarily be used with shapes. If you are using Adobe Illustrator, convert the Illustrator layers to shape layers.");
                        }
                        dVar3 = dVar4;
                    }
                    dVar2 = dVar3;
                    cVar.Y();
                    fC0 = f14;
                    fC1 = f10;
                    fC2 = f11;
                    dVar2 = dVar2;
                    fC = fC;
                    arrayList2 = arrayList2;
                    map3 = map3;
                    lVar = lVar;
                    iD0 = iD0;
                    break;
                case 7:
                    arrayList2 = arrayList2;
                    f10 = fC1;
                    f11 = fC2;
                    cVar.N();
                    while (cVar.a0()) {
                        ArrayList arrayList3 = new ArrayList();
                        androidx.collection.d dVar5 = new androidx.collection.d();
                        cVar.U();
                        HashMap map4 = map3;
                        String strE0 = null;
                        String strE1 = null;
                        int iD2 = 0;
                        int iD3 = 0;
                        while (cVar.a0()) {
                            lVar = lVar;
                            int iH0 = cVar.h0(f16107b);
                            if (iH0 != 0) {
                                i6 = iD0;
                                if (iH0 == 1) {
                                    cVar.N();
                                    while (cVar.a0()) {
                                        i4.f fVarA2 = r.a(cVar, jVar);
                                        dVar5.e(fVarA2, fVarA2.f14036d);
                                        arrayList3.add(fVarA2);
                                        fC = fC;
                                        dVar2 = dVar2;
                                    }
                                    f12 = fC;
                                    dVar = dVar2;
                                    cVar.Y();
                                } else if (iH0 == 2) {
                                    iD2 = cVar.d0();
                                } else if (iH0 == 3) {
                                    iD3 = cVar.d0();
                                } else if (iH0 == 4) {
                                    strE1 = cVar.e0();
                                } else if (iH0 != 5) {
                                    cVar.i0();
                                    cVar.j0();
                                    f12 = fC;
                                    dVar = dVar2;
                                } else {
                                    cVar.e0();
                                }
                                fC = f12;
                                iD0 = i6;
                                dVar2 = dVar;
                            } else {
                                i6 = iD0;
                                strE0 = cVar.e0();
                            }
                            iD0 = i6;
                        }
                        float f15 = fC;
                        androidx.collection.d dVar6 = dVar2;
                        androidx.collection.l lVar2 = lVar;
                        int i13 = iD0;
                        cVar.Z();
                        if (strE1 != null) {
                            map2.put(strE0, new a4.y(iD2, iD3, strE0, strE1));
                        } else {
                            map.put(strE0, arrayList3);
                        }
                        fC = f15;
                        map3 = map4;
                        lVar = lVar2;
                        iD0 = i13;
                        dVar2 = dVar6;
                    }
                    fC = fC;
                    map3 = map3;
                    lVar = lVar;
                    iD0 = iD0;
                    cVar.Y();
                    dVar2 = dVar2;
                    fC0 = f14;
                    fC1 = f10;
                    fC2 = f11;
                    dVar2 = dVar2;
                    fC = fC;
                    arrayList2 = arrayList2;
                    map3 = map3;
                    lVar = lVar;
                    iD0 = iD0;
                    break;
                case 8:
                    f10 = fC1;
                    f11 = fC2;
                    cVar.U();
                    while (cVar.a0()) {
                        if (cVar.h0(f16108c) != 0) {
                            cVar.i0();
                            cVar.j0();
                        } else {
                            cVar.N();
                            while (cVar.a0()) {
                                android.support.v4.media.n nVar = k.f16090a;
                                cVar.U();
                                String strE2 = null;
                                String strE3 = null;
                                String strE4 = null;
                                while (cVar.a0()) {
                                    int iH1 = cVar.h0(k.f16090a);
                                    if (iH1 != 0) {
                                        ArrayList arrayList4 = arrayList2;
                                        if (iH1 == 1) {
                                            strE3 = cVar.e0();
                                        } else if (iH1 == 2) {
                                            strE4 = cVar.e0();
                                        } else if (iH1 != 3) {
                                            cVar.i0();
                                            cVar.j0();
                                        } else {
                                            cVar.c0();
                                        }
                                        arrayList2 = arrayList4;
                                    } else {
                                        strE2 = cVar.e0();
                                    }
                                }
                                cVar.Z();
                                map3.put(strE3, new f4.c(strE2, strE3, strE4));
                                arrayList2 = arrayList2;
                            }
                            cVar.Y();
                        }
                    }
                    arrayList2 = arrayList2;
                    cVar.Z();
                    lVar = lVar;
                    iD0 = iD0;
                    dVar2 = dVar2;
                    fC0 = f14;
                    fC1 = f10;
                    fC2 = f11;
                    dVar2 = dVar2;
                    fC = fC;
                    arrayList2 = arrayList2;
                    map3 = map3;
                    lVar = lVar;
                    iD0 = iD0;
                    break;
                case 9:
                    f10 = fC1;
                    f11 = fC2;
                    cVar.N();
                    while (cVar.a0()) {
                        android.support.v4.media.n nVar2 = j.f16088a;
                        ArrayList arrayList5 = new ArrayList();
                        cVar.U();
                        double dC0 = 0.0d;
                        String strE5 = null;
                        String strE6 = null;
                        char cCharAt = 0;
                        while (cVar.a0()) {
                            int iH2 = cVar.h0(j.f16088a);
                            if (iH2 == 0) {
                                cCharAt = cVar.e0().charAt(0);
                            } else if (iH2 == 1) {
                                cVar.c0();
                            } else if (iH2 == 2) {
                                dC0 = cVar.c0();
                            } else if (iH2 == 3) {
                                strE5 = cVar.e0();
                            } else if (iH2 == 4) {
                                strE6 = cVar.e0();
                            } else if (iH2 != 5) {
                                cVar.i0();
                                cVar.j0();
                            } else {
                                cVar.U();
                                while (cVar.a0()) {
                                    if (cVar.h0(j.f16089b) != 0) {
                                        cVar.i0();
                                        cVar.j0();
                                    } else {
                                        cVar.N();
                                        while (cVar.a0()) {
                                            arrayList5.add((h4.m) f.a(cVar, jVar));
                                        }
                                        cVar.Y();
                                    }
                                }
                                cVar.Z();
                            }
                        }
                        cVar.Z();
                        f4.d dVar7 = new f4.d(arrayList5, cCharAt, dC0, strE5, strE6);
                        lVar.c(dVar7.hashCode(), dVar7);
                    }
                    cVar.Y();
                    arrayList2 = arrayList2;
                    lVar = lVar;
                    iD0 = iD0;
                    dVar2 = dVar2;
                    fC0 = f14;
                    fC1 = f10;
                    fC2 = f11;
                    dVar2 = dVar2;
                    fC = fC;
                    arrayList2 = arrayList2;
                    map3 = map3;
                    lVar = lVar;
                    iD0 = iD0;
                    break;
                case 10:
                    cVar.N();
                    while (cVar.a0()) {
                        cVar.U();
                        String strE7 = null;
                        float fC3 = 0.0f;
                        float fC4 = 0.0f;
                        while (cVar.a0()) {
                            int iH3 = cVar.h0(f16109d);
                            if (iH3 != 0) {
                                f13 = fC2;
                                if (iH3 == 1) {
                                    fC3 = (float) cVar.c0();
                                } else if (iH3 != 2) {
                                    cVar.i0();
                                    cVar.j0();
                                } else {
                                    fC4 = (float) cVar.c0();
                                }
                                fC1 = fC1;
                            } else {
                                f13 = fC2;
                                strE7 = cVar.e0();
                            }
                            fC2 = f13;
                        }
                        cVar.Z();
                        arrayList2.add(new f4.h(strE7, fC3, fC4));
                        fC1 = fC1;
                        fC2 = fC2;
                    }
                    f10 = fC1;
                    f11 = fC2;
                    cVar.Y();
                    arrayList2 = arrayList2;
                    lVar = lVar;
                    iD0 = iD0;
                    dVar2 = dVar2;
                    fC0 = f14;
                    fC1 = f10;
                    fC2 = f11;
                    dVar2 = dVar2;
                    fC = fC;
                    arrayList2 = arrayList2;
                    map3 = map3;
                    lVar = lVar;
                    iD0 = iD0;
                    break;
                default:
                    fC = fC;
                    map3 = map3;
                    arrayList2 = arrayList2;
                    lVar = lVar;
                    iD0 = iD0;
                    f10 = fC1;
                    f11 = fC2;
                    dVar2 = dVar2;
                    cVar.i0();
                    cVar.j0();
                    fC0 = f14;
                    fC1 = f10;
                    fC2 = f11;
                    dVar2 = dVar2;
                    fC = fC;
                    arrayList2 = arrayList2;
                    map3 = map3;
                    lVar = lVar;
                    iD0 = iD0;
                    break;
            }
        }
        float f16 = fC;
        jVar.f93j = new Rect(0, 0, (int) (iD1 * f16), (int) (iD0 * f16));
        jVar.f94k = fC1;
        jVar.f95l = fC2;
        jVar.f96m = fC0;
        jVar.f92i = arrayList;
        jVar.f91h = dVar2;
        jVar.f86c = map;
        jVar.f87d = map2;
        jVar.f90g = lVar;
        jVar.f88e = map3;
        jVar.f89f = arrayList2;
        return jVar;
    }
}

package k4;

import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public abstract class q {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final android.support.v4.media.n f16102a = android.support.v4.media.n.m("k");

    public static ArrayList a(l4.b bVar, a4.j jVar, float f10, h0 h0Var, boolean z2) {
        ArrayList arrayList = new ArrayList();
        if (bVar.f0() == 6) {
            jVar.a("Lottie doesn't support expressions.");
            return arrayList;
        }
        bVar.U();
        while (bVar.a0()) {
            if (bVar.h0(f16102a) != 0) {
                bVar.j0();
            } else if (bVar.f0() == 1) {
                bVar.N();
                if (bVar.f0() == 7) {
                    arrayList.add(p.b(bVar, jVar, f10, h0Var, false, z2));
                } else {
                    while (bVar.a0()) {
                        arrayList.add(p.b(bVar, jVar, f10, h0Var, true, z2));
                    }
                }
                bVar.Y();
            } else {
                arrayList.add(p.b(bVar, jVar, f10, h0Var, false, z2));
            }
        }
        bVar.Z();
        b(arrayList);
        return arrayList;
    }

    public static void b(ArrayList arrayList) {
        int i6;
        Object obj;
        int size = arrayList.size();
        int i10 = 0;
        while (true) {
            i6 = size - 1;
            if (i10 >= i6) {
                break;
            }
            n4.a aVar = (n4.a) arrayList.get(i10);
            i10++;
            n4.a aVar2 = (n4.a) arrayList.get(i10);
            aVar.f18038h = Float.valueOf(aVar2.f18037g);
            if (aVar.f18033c == null && (obj = aVar2.f18032b) != null) {
                aVar.f18033c = obj;
                if (aVar instanceof d4.m) {
                    ((d4.m) aVar).d();
                }
            }
        }
        n4.a aVar3 = (n4.a) arrayList.get(i6);
        if ((aVar3.f18032b == null || aVar3.f18033c == null) && arrayList.size() > 1) {
            arrayList.remove(aVar3);
        }
    }
}

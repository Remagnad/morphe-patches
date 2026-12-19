package k4;

import android.graphics.PointF;
import java.util.ArrayList;
import java.util.Collections;

/* JADX INFO: loaded from: classes.dex */
public final class b0 implements h0 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final b0 f16064e = new b0();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final android.support.v4.media.n f16065h = android.support.v4.media.n.m("c", "v", "i", "o");

    @Override // k4.h0
    public final Object c(l4.b bVar, float f10) {
        if (bVar.f0() == 1) {
            bVar.N();
        }
        bVar.U();
        ArrayList arrayListC = null;
        ArrayList arrayListC2 = null;
        ArrayList arrayListC3 = null;
        boolean zB0 = false;
        while (bVar.a0()) {
            int iH0 = bVar.h0(f16065h);
            if (iH0 == 0) {
                zB0 = bVar.b0();
            } else if (iH0 == 1) {
                arrayListC = o.c(bVar, f10);
            } else if (iH0 == 2) {
                arrayListC2 = o.c(bVar, f10);
            } else if (iH0 != 3) {
                bVar.i0();
                bVar.j0();
            } else {
                arrayListC3 = o.c(bVar, f10);
            }
        }
        bVar.Z();
        if (bVar.f0() == 2) {
            bVar.Y();
        }
        if (arrayListC == null || arrayListC2 == null || arrayListC3 == null) {
            throw new IllegalArgumentException("Shape data was missing information.");
        }
        if (arrayListC.isEmpty()) {
            return new h4.k(new PointF(), false, Collections.emptyList());
        }
        int size = arrayListC.size();
        PointF pointF = (PointF) arrayListC.get(0);
        ArrayList arrayList = new ArrayList(size);
        for (int i6 = 1; i6 < size; i6++) {
            PointF pointF2 = (PointF) arrayListC.get(i6);
            int i10 = i6 - 1;
            arrayList.add(new f4.a(m4.e.a((PointF) arrayListC.get(i10), (PointF) arrayListC3.get(i10)), m4.e.a(pointF2, (PointF) arrayListC2.get(i6)), pointF2));
        }
        if (zB0) {
            PointF pointF3 = (PointF) arrayListC.get(0);
            int i11 = size - 1;
            arrayList.add(new f4.a(m4.e.a((PointF) arrayListC.get(i11), (PointF) arrayListC3.get(i11)), m4.e.a(pointF3, (PointF) arrayListC2.get(0)), pointF3));
        }
        return new h4.k(pointF, zB0, arrayList);
    }
}

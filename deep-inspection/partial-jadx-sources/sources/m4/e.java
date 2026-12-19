package m4;

import android.graphics.PointF;
import c4.l;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public abstract class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final PointF f17428a = new PointF();

    public static PointF a(PointF pointF, PointF pointF2) {
        return new PointF(pointF.x + pointF2.x, pointF.y + pointF2.y);
    }

    public static float b(float f10, float f11, float f12) {
        return Math.max(f11, Math.min(f12, f10));
    }

    public static int c(float f10, float f11) {
        int i6 = (int) f10;
        int i10 = (int) f11;
        int i11 = i6 / i10;
        int i12 = i6 % i10;
        if (!((i6 ^ i10) >= 0) && i12 != 0) {
            i11--;
        }
        return i6 - (i10 * i11);
    }

    public static void d(f4.e eVar, int i6, ArrayList arrayList, f4.e eVar2, l lVar) {
        if (eVar.a(i6, lVar.getName())) {
            String name = lVar.getName();
            eVar2.getClass();
            f4.e eVar3 = new f4.e(eVar2);
            eVar3.f10327a.add(name);
            f4.e eVar4 = new f4.e(eVar3);
            eVar4.f10328b = lVar;
            arrayList.add(eVar4);
        }
    }
}

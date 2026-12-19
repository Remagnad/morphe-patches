package k4;

import android.graphics.PointF;

/* JADX INFO: loaded from: classes.dex */
public final class v implements h0 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final v f16112e = new v();

    @Override // k4.h0
    public final Object c(l4.b bVar, float f10) {
        int iF0 = bVar.f0();
        if (iF0 != 1 && iF0 != 3) {
            if (iF0 != 7) {
                throw new IllegalArgumentException("Cannot convert json to point. Next token is ".concat(i4.e.z(iF0)));
            }
            PointF pointF = new PointF(((float) bVar.c0()) * f10, ((float) bVar.c0()) * f10);
            while (bVar.a0()) {
                bVar.j0();
            }
            return pointF;
        }
        return o.b(bVar, f10);
    }
}

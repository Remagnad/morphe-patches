package k4;

import androidx.appcompat.widget.b3;

/* JADX INFO: loaded from: classes.dex */
public final class g implements h0 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final g f16077e = new g();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final android.support.v4.media.n f16078h = android.support.v4.media.n.m("t", "f", "s", "j", "tr", "lh", "ls", "fc", "sc", "sw", "of");

    @Override // k4.h0
    public final Object c(l4.b bVar, float f10) {
        bVar.U();
        int i6 = 3;
        String strE0 = null;
        String strE1 = null;
        float fC0 = 0.0f;
        float fC1 = 0.0f;
        float fC2 = 0.0f;
        float fC3 = 0.0f;
        int iD0 = 0;
        int iA = 0;
        int iA2 = 0;
        boolean zB0 = true;
        while (bVar.a0()) {
            switch (bVar.h0(f16078h)) {
                case 0:
                    strE0 = bVar.e0();
                    break;
                case 1:
                    strE1 = bVar.e0();
                    break;
                case 2:
                    fC0 = (float) bVar.c0();
                    break;
                case 3:
                    int iD1 = bVar.d0();
                    i6 = (iD1 <= 2 && iD1 >= 0) ? b3.i(3)[iD1] : 3;
                    break;
                case 4:
                    iD0 = bVar.d0();
                    break;
                case 5:
                    fC1 = (float) bVar.c0();
                    break;
                case 6:
                    fC2 = (float) bVar.c0();
                    break;
                case 7:
                    iA = o.a(bVar);
                    break;
                case 8:
                    iA2 = o.a(bVar);
                    break;
                case 9:
                    fC3 = (float) bVar.c0();
                    break;
                case 10:
                    zB0 = bVar.b0();
                    break;
                default:
                    bVar.i0();
                    bVar.j0();
                    break;
            }
        }
        bVar.Z();
        return new f4.b(strE0, strE1, fC0, i6, iD0, fC1, fC2, iA, iA2, fC3, zB0);
    }
}

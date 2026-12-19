package d8;

import gi.k;
import mm.j;

/* JADX INFO: loaded from: classes.dex */
public final class d extends zn.a {

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public static final int[] f8382y = {19968, 20468, 20968, 21468, 21968, 22468, 22968, 23468, 23968, 24468, 24968, 25468, 25968, 26468, 26968, 27468, 27968, 28468, 28968, 29468, 29968, 30468, 30968, 31468, 31968, 32468, 32968, 33468, 33968, 34468, 34968, 35468, 35968, 36468, 36968, 37468, 37968, 38468, 38968, 39468, 39968, 40468, 40869};

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public static final j f8383z = k.G(q.a.E);

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final e8.b f8384x;

    public d(e8.b bVar) {
        this.f8384x = bVar;
    }

    @Override // zn.a
    public final f C(char c3) {
        int i6;
        String strValueOf = String.valueOf(c3);
        f fVar = new f(strValueOf, 3, "");
        if (c3 < 256) {
            fVar.f8387a = 1;
            fVar.f8389c = strValueOf;
            return fVar;
        }
        if (c3 < 19968 || c3 > 40869) {
            fVar.f8387a = 4;
            fVar.f8389c = strValueOf;
            return fVar;
        }
        int[] iArr = f8382y;
        an.b it = new an.c(0, 42).iterator();
        while (it.f538i) {
            int iA = it.a();
            if (c3 >= iArr[iA]) {
                i6 = iA + 1;
                if (c3 < iArr[i6]) {
                    android.support.v4.media.e.w(this.f8384x.e(i6));
                    fVar.f8387a = 4;
                    fVar.f8389c = strValueOf;
                    return fVar;
                }
            }
        }
        i6 = -1;
        android.support.v4.media.e.w(this.f8384x.e(i6));
        fVar.f8387a = 4;
        fVar.f8389c = strValueOf;
        return fVar;
    }
}

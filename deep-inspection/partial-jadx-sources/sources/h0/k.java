package h0;

import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class k {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final n f12613a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ArrayList f12614b = new ArrayList();

    public k(n nVar) {
        this.f12613a = null;
        this.f12613a = nVar;
    }

    public static long a(f fVar, long j10) {
        n nVar = fVar.f12602d;
        if (nVar instanceof i) {
            return j10;
        }
        ArrayList arrayList = fVar.f12609k;
        int size = arrayList.size();
        long jMin = j10;
        for (int i6 = 0; i6 < size; i6++) {
            d dVar = (d) arrayList.get(i6);
            if (dVar instanceof f) {
                f fVar2 = (f) dVar;
                if (fVar2.f12602d != nVar) {
                    jMin = Math.min(jMin, a(fVar2, ((long) fVar2.f12604f) + j10));
                }
            }
        }
        if (fVar != nVar.f12631i) {
            return jMin;
        }
        long j11 = nVar.j();
        f fVar3 = nVar.f12630h;
        long j12 = j10 - j11;
        return Math.min(Math.min(jMin, a(fVar3, j12)), j12 - ((long) fVar3.f12604f));
    }

    public static long b(f fVar, long j10) {
        n nVar = fVar.f12602d;
        if (nVar instanceof i) {
            return j10;
        }
        ArrayList arrayList = fVar.f12609k;
        int size = arrayList.size();
        long jMax = j10;
        for (int i6 = 0; i6 < size; i6++) {
            d dVar = (d) arrayList.get(i6);
            if (dVar instanceof f) {
                f fVar2 = (f) dVar;
                if (fVar2.f12602d != nVar) {
                    jMax = Math.max(jMax, b(fVar2, ((long) fVar2.f12604f) + j10));
                }
            }
        }
        if (fVar != nVar.f12630h) {
            return jMax;
        }
        long j11 = nVar.j();
        f fVar3 = nVar.f12631i;
        long j12 = j10 + j11;
        return Math.max(Math.max(jMax, b(fVar3, j12)), j12 - ((long) fVar3.f12604f));
    }
}

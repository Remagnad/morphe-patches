package k4;

/* JADX INFO: loaded from: classes.dex */
public final class a0 implements h0 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final a0 f16061e = new a0();

    @Override // k4.h0
    public final Object c(l4.b bVar, float f10) {
        boolean z2 = bVar.f0() == 1;
        if (z2) {
            bVar.N();
        }
        float fC0 = (float) bVar.c0();
        float fC1 = (float) bVar.c0();
        while (bVar.a0()) {
            bVar.j0();
        }
        if (z2) {
            bVar.Y();
        }
        return new n4.c((fC0 / 100.0f) * f10, (fC1 / 100.0f) * f10);
    }
}

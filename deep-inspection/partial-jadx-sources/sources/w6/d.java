package w6;

/* JADX INFO: loaded from: classes.dex */
public final class d extends g.b {
    public d() {
        super((g.a) null);
    }

    @Override // g.b
    public final void g(float f10, float f11, u uVar) {
        uVar.d(f11 * f10, 180.0f, 90.0f);
        double d3 = f11;
        double d5 = f10;
        uVar.c((float) (Math.sin(Math.toRadians(90.0f)) * d3 * d5), (float) (Math.sin(Math.toRadians(0.0f)) * d3 * d5));
    }
}

package w6;

/* JADX INFO: loaded from: classes.dex */
public final class j extends g.b {
    public j() {
        super((g.a) null);
    }

    @Override // g.b
    public final void g(float f10, float f11, u uVar) {
        uVar.d(f11 * f10, 180.0f, 90.0f);
        float f12 = f11 * 2.0f * f10;
        q qVar = new q(0.0f, 0.0f, f12, f12);
        qVar.f24762f = 180.0f;
        qVar.f24763g = 90.0f;
        uVar.f24775g.add(qVar);
        o oVar = new o(qVar);
        uVar.a(180.0f);
        uVar.f24776h.add(oVar);
        uVar.f24773e = 270.0f;
        float f13 = (f12 + 0.0f) * 0.5f;
        float f14 = (f12 - 0.0f) / 2.0f;
        double d3 = 270.0f;
        uVar.f24771c = (((float) Math.cos(Math.toRadians(d3))) * f14) + f13;
        uVar.f24772d = (f14 * ((float) Math.sin(Math.toRadians(d3)))) + f13;
    }
}

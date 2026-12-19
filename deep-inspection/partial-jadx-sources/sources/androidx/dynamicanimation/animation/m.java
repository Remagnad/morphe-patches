package androidx.dynamicanimation.animation;

/* JADX INFO: loaded from: classes.dex */
public final class m extends k {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final l f1940s;

    public m(Object obj, o oVar) {
        super(obj, oVar);
        l lVar = new l();
        this.f1940s = lVar;
        lVar.f1938b = this.f1934j * 0.75f * 62.5f;
    }

    @Override // androidx.dynamicanimation.animation.k
    public final void h(float f10) {
        this.f1940s.f1938b = f10 * 62.5f;
    }

    /* JADX WARN: Code duplicated, block: B:25:0x0072  */
    @Override // androidx.dynamicanimation.animation.k
    public final boolean j(long j10) {
        boolean z2;
        float f10 = this.f1926b;
        float f11 = this.f1925a;
        float f12 = j10;
        l lVar = this.f1940s;
        double dExp = Math.exp((f12 / 1000.0f) * lVar.f1937a);
        g gVar = lVar.f1939c;
        gVar.f1918b = (float) (dExp * ((double) f11));
        float f13 = lVar.f1937a;
        float f14 = f11 / f13;
        gVar.f1917a = (float) ((Math.exp((f13 * f12) / 1000.0f) * ((double) f14)) + ((double) (f10 - f14)));
        if (Math.abs(gVar.f1918b) < lVar.f1938b) {
            gVar.f1918b = 0.0f;
        }
        float f15 = gVar.f1917a;
        this.f1926b = f15;
        float f16 = gVar.f1918b;
        this.f1925a = f16;
        float f17 = this.f1932h;
        if (f15 < f17) {
            this.f1926b = f17;
            return true;
        }
        float f18 = this.f1931g;
        if (f15 > f18) {
            this.f1926b = f18;
            return true;
        }
        if (f15 >= f18 || f15 <= f17) {
            z2 = true;
        } else {
            if (Math.abs(f16) < lVar.f1938b) {
                z2 = true;
            } else {
                z2 = false;
            }
        }
        return z2;
    }
}

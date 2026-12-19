package h0;

/* JADX INFO: loaded from: classes.dex */
public final class h extends n {
    public h(g0.e eVar) {
        super(eVar);
        eVar.f11370d.f();
        eVar.f11372e.f();
        this.f12628f = ((g0.g) eVar).f11417t0;
    }

    @Override // h0.d
    public final void a(d dVar) {
        f fVar = this.f12630h;
        if (fVar.f12601c && !fVar.f12608j) {
            fVar.d((int) ((((f) fVar.f12610l.get(0)).f12605g * ((g0.g) this.f12624b).f11413p0) + 0.5f));
        }
    }

    @Override // h0.n
    public final void d() {
        g0.e eVar = this.f12624b;
        g0.g gVar = (g0.g) eVar;
        int i6 = gVar.f11414q0;
        int i10 = gVar.f11415r0;
        int i11 = gVar.f11417t0;
        f fVar = this.f12630h;
        if (i11 == 1) {
            if (i6 != -1) {
                fVar.f12610l.add(eVar.S.f11370d.f12630h);
                this.f12624b.S.f11370d.f12630h.f12609k.add(fVar);
                fVar.f12604f = i6;
            } else if (i10 != -1) {
                fVar.f12610l.add(eVar.S.f11370d.f12631i);
                this.f12624b.S.f11370d.f12631i.f12609k.add(fVar);
                fVar.f12604f = -i10;
            } else {
                fVar.f12600b = true;
                fVar.f12610l.add(eVar.S.f11370d.f12631i);
                this.f12624b.S.f11370d.f12631i.f12609k.add(fVar);
            }
            m(this.f12624b.f11370d.f12630h);
            m(this.f12624b.f11370d.f12631i);
            return;
        }
        if (i6 != -1) {
            fVar.f12610l.add(eVar.S.f11372e.f12630h);
            this.f12624b.S.f11372e.f12630h.f12609k.add(fVar);
            fVar.f12604f = i6;
        } else if (i10 != -1) {
            fVar.f12610l.add(eVar.S.f11372e.f12631i);
            this.f12624b.S.f11372e.f12631i.f12609k.add(fVar);
            fVar.f12604f = -i10;
        } else {
            fVar.f12600b = true;
            fVar.f12610l.add(eVar.S.f11372e.f12631i);
            this.f12624b.S.f11372e.f12631i.f12609k.add(fVar);
        }
        m(this.f12624b.f11372e.f12630h);
        m(this.f12624b.f11372e.f12631i);
    }

    @Override // h0.n
    public final void e() {
        g0.e eVar = this.f12624b;
        int i6 = ((g0.g) eVar).f11417t0;
        f fVar = this.f12630h;
        if (i6 == 1) {
            eVar.X = fVar.f12605g;
        } else {
            eVar.Y = fVar.f12605g;
        }
    }

    @Override // h0.n
    public final void f() {
        this.f12630h.c();
    }

    @Override // h0.n
    public final boolean k() {
        return false;
    }

    public final void m(f fVar) {
        f fVar2 = this.f12630h;
        fVar2.f12609k.add(fVar);
        fVar.f12610l.add(fVar2);
    }
}

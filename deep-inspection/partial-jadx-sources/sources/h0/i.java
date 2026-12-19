package h0;

import java.util.ArrayList;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class i extends n {
    public i(g0.e eVar) {
        super(eVar);
    }

    @Override // h0.d
    public final void a(d dVar) {
        g0.a aVar = (g0.a) this.f12624b;
        int i6 = aVar.f11325r0;
        f fVar = this.f12630h;
        Iterator it = fVar.f12610l.iterator();
        int i10 = 0;
        int i11 = -1;
        while (it.hasNext()) {
            int i12 = ((f) it.next()).f12605g;
            if (i11 == -1 || i12 < i11) {
                i11 = i12;
            }
            if (i10 < i12) {
                i10 = i12;
            }
        }
        if (i6 == 0 || i6 == 2) {
            fVar.d(i11 + aVar.f11327t0);
        } else {
            fVar.d(i10 + aVar.f11327t0);
        }
    }

    @Override // h0.n
    public final void d() {
        g0.e eVar = this.f12624b;
        if (eVar instanceof g0.a) {
            f fVar = this.f12630h;
            fVar.f12600b = true;
            g0.a aVar = (g0.a) eVar;
            int i6 = aVar.f11325r0;
            boolean z2 = aVar.f11326s0;
            ArrayList arrayList = fVar.f12610l;
            int i10 = 0;
            if (i6 == 0) {
                fVar.f12603e = 4;
                while (i10 < aVar.f11420q0) {
                    g0.e eVar2 = aVar.f11419p0[i10];
                    if (z2 || eVar2.f0 != 8) {
                        f fVar2 = eVar2.f11370d.f12630h;
                        fVar2.f12609k.add(fVar);
                        arrayList.add(fVar2);
                    }
                    i10++;
                }
                m(this.f12624b.f11370d.f12630h);
                m(this.f12624b.f11370d.f12631i);
                return;
            }
            if (i6 == 1) {
                fVar.f12603e = 5;
                while (i10 < aVar.f11420q0) {
                    g0.e eVar3 = aVar.f11419p0[i10];
                    if (z2 || eVar3.f0 != 8) {
                        f fVar3 = eVar3.f11370d.f12631i;
                        fVar3.f12609k.add(fVar);
                        arrayList.add(fVar3);
                    }
                    i10++;
                }
                m(this.f12624b.f11370d.f12630h);
                m(this.f12624b.f11370d.f12631i);
                return;
            }
            if (i6 == 2) {
                fVar.f12603e = 6;
                while (i10 < aVar.f11420q0) {
                    g0.e eVar4 = aVar.f11419p0[i10];
                    if (z2 || eVar4.f0 != 8) {
                        f fVar4 = eVar4.f11372e.f12630h;
                        fVar4.f12609k.add(fVar);
                        arrayList.add(fVar4);
                    }
                    i10++;
                }
                m(this.f12624b.f11372e.f12630h);
                m(this.f12624b.f11372e.f12631i);
                return;
            }
            if (i6 != 3) {
                return;
            }
            fVar.f12603e = 7;
            while (i10 < aVar.f11420q0) {
                g0.e eVar5 = aVar.f11419p0[i10];
                if (z2 || eVar5.f0 != 8) {
                    f fVar5 = eVar5.f11372e.f12631i;
                    fVar5.f12609k.add(fVar);
                    arrayList.add(fVar5);
                }
                i10++;
            }
            m(this.f12624b.f11372e.f12630h);
            m(this.f12624b.f11372e.f12631i);
        }
    }

    @Override // h0.n
    public final void e() {
        g0.e eVar = this.f12624b;
        if (eVar instanceof g0.a) {
            int i6 = ((g0.a) eVar).f11325r0;
            f fVar = this.f12630h;
            if (i6 == 0 || i6 == 1) {
                eVar.X = fVar.f12605g;
            } else {
                eVar.Y = fVar.f12605g;
            }
        }
    }

    @Override // h0.n
    public final void f() {
        this.f12625c = null;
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

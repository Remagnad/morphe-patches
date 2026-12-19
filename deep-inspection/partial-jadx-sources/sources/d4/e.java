package d4;

import android.view.animation.Interpolator;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public abstract class e {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final b f8286c;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public fe.g f8288e;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ArrayList f8284a = new ArrayList(1);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f8285b = false;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public float f8287d = 0.0f;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public Object f8289f = null;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public float f8290g = -1.0f;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public float f8291h = -1.0f;

    public e(List list) {
        b dVar;
        Object obj = null;
        if (list.isEmpty()) {
            dVar = new oc.a(obj);
        } else {
            dVar = list.size() == 1 ? new d(list) : new c(list);
        }
        this.f8286c = dVar;
    }

    public final void a(a aVar) {
        this.f8284a.add(aVar);
    }

    public final n4.a b() {
        n4.a aVarF = this.f8286c.f();
        k9.a.w();
        return aVarF;
    }

    public float c() {
        if (this.f8291h == -1.0f) {
            this.f8291h = this.f8286c.getEndProgress();
        }
        return this.f8291h;
    }

    public final float d() {
        n4.a aVarB = b();
        if (aVarB == null || aVarB.c()) {
            return 0.0f;
        }
        return aVarB.f18034d.getInterpolation(e());
    }

    public final float e() {
        if (this.f8285b) {
            return 0.0f;
        }
        n4.a aVarB = b();
        if (aVarB.c()) {
            return 0.0f;
        }
        return (this.f8287d - aVarB.b()) / (aVarB.a() - aVarB.b());
    }

    public Object f() {
        Interpolator interpolator;
        float fE = e();
        if (this.f8288e == null && this.f8286c.e(fE)) {
            return this.f8289f;
        }
        n4.a aVarB = b();
        Interpolator interpolator2 = aVarB.f18035e;
        Object objG = (interpolator2 == null || (interpolator = aVarB.f18036f) == null) ? g(aVarB, d()) : h(aVarB, fE, interpolator2.getInterpolation(fE), interpolator.getInterpolation(fE));
        this.f8289f = objG;
        return objG;
    }

    public abstract Object g(n4.a aVar, float f10);

    public Object h(n4.a aVar, float f10, float f11, float f12) {
        throw new UnsupportedOperationException("This animation does not support split dimensions!");
    }

    public void i() {
        int i6 = 0;
        while (true) {
            ArrayList arrayList = this.f8284a;
            if (i6 >= arrayList.size()) {
                return;
            }
            ((a) arrayList.get(i6)).a();
            i6++;
        }
    }

    public void j(float f10) {
        b bVar = this.f8286c;
        if (bVar.isEmpty()) {
            return;
        }
        if (this.f8290g == -1.0f) {
            this.f8290g = bVar.j();
        }
        float f11 = this.f8290g;
        if (f10 < f11) {
            if (f11 == -1.0f) {
                this.f8290g = bVar.j();
            }
            f10 = this.f8290g;
        } else if (f10 > c()) {
            f10 = c();
        }
        if (f10 == this.f8287d) {
            return;
        }
        this.f8287d = f10;
        if (bVar.g(f10)) {
            i();
        }
    }

    public final void k(fe.g gVar) {
        fe.g gVar2 = this.f8288e;
        if (gVar2 != null) {
            gVar2.f11186i = null;
        }
        this.f8288e = gVar;
        if (gVar != null) {
            gVar.f11186i = this;
        }
    }
}

package w6;

import android.graphics.Matrix;
import android.graphics.Path;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class u {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public float f24769a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public float f24770b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public float f24771c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public float f24772d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public float f24773e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public float f24774f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final ArrayList f24775g = new ArrayList();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ArrayList f24776h = new ArrayList();

    public u() {
        d(0.0f, 270.0f, 0.0f);
    }

    public final void a(float f10) {
        float f11 = this.f24773e;
        if (f11 == f10) {
            return;
        }
        float f12 = ((f10 - f11) + 360.0f) % 360.0f;
        if (f12 > 180.0f) {
            return;
        }
        float f13 = this.f24771c;
        float f14 = this.f24772d;
        q qVar = new q(f13, f14, f13, f14);
        qVar.f24762f = this.f24773e;
        qVar.f24763g = f12;
        this.f24776h.add(new o(qVar));
        this.f24773e = f10;
    }

    public final void b(Matrix matrix, Path path) {
        ArrayList arrayList = this.f24775g;
        int size = arrayList.size();
        for (int i6 = 0; i6 < size; i6++) {
            ((s) arrayList.get(i6)).a(matrix, path);
        }
    }

    public final void c(float f10, float f11) {
        r rVar = new r();
        rVar.f24764b = f10;
        rVar.f24765c = f11;
        this.f24775g.add(rVar);
        p pVar = new p(rVar, this.f24771c, this.f24772d);
        float fB = pVar.b() + 270.0f;
        float fB2 = pVar.b() + 270.0f;
        a(fB);
        this.f24776h.add(pVar);
        this.f24773e = fB2;
        this.f24771c = f10;
        this.f24772d = f11;
    }

    public final void d(float f10, float f11, float f12) {
        this.f24769a = 0.0f;
        this.f24770b = f10;
        this.f24771c = 0.0f;
        this.f24772d = f10;
        this.f24773e = f11;
        this.f24774f = (f11 + f12) % 360.0f;
        this.f24775g.clear();
        this.f24776h.clear();
    }
}

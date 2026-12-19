package c4;

import a4.a0;
import a4.x;
import android.graphics.Path;
import android.graphics.PointF;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class g implements n, d4.a, l {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f3995b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final x f3996c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final d4.e f3997d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final d4.e f3998e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final h4.a f3999f;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f4001h;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Path f3994a = new Path();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final c f4000g = new c(0);

    public g(x xVar, i4.b bVar, h4.a aVar) {
        this.f3995b = aVar.f12651a;
        this.f3996c = xVar;
        d4.e eVarO = aVar.f12653c.o();
        this.f3997d = eVarO;
        d4.e eVarO2 = aVar.f12652b.o();
        this.f3998e = eVarO2;
        this.f3999f = aVar;
        bVar.g(eVarO);
        bVar.g(eVarO2);
        eVarO.a(this);
        eVarO2.a(this);
    }

    @Override // d4.a
    public final void a() {
        this.f4001h = false;
        this.f3996c.invalidateSelf();
    }

    @Override // c4.n
    public final Path b() {
        boolean z2 = this.f4001h;
        Path path = this.f3994a;
        if (z2) {
            return path;
        }
        path.reset();
        h4.a aVar = this.f3999f;
        if (aVar.f12655e) {
            this.f4001h = true;
            return path;
        }
        PointF pointF = (PointF) this.f3997d.f();
        float f10 = pointF.x / 2.0f;
        float f11 = pointF.y / 2.0f;
        float f12 = f10 * 0.55228f;
        float f13 = f11 * 0.55228f;
        path.reset();
        if (aVar.f12654d) {
            float f14 = -f11;
            path.moveTo(0.0f, f14);
            float f15 = 0.0f - f12;
            float f16 = -f10;
            float f17 = 0.0f - f13;
            path.cubicTo(f15, f14, f16, f17, f16, 0.0f);
            float f18 = f13 + 0.0f;
            path.cubicTo(f16, f18, f15, f11, 0.0f, f11);
            float f19 = f12 + 0.0f;
            path.cubicTo(f19, f11, f10, f18, f10, 0.0f);
            path.cubicTo(f10, f17, f19, f14, 0.0f, f14);
        } else {
            float f20 = -f11;
            path.moveTo(0.0f, f20);
            float f21 = f12 + 0.0f;
            float f22 = 0.0f - f13;
            path.cubicTo(f21, f20, f10, f22, f10, 0.0f);
            float f23 = f13 + 0.0f;
            path.cubicTo(f10, f23, f21, f11, 0.0f, f11);
            float f24 = 0.0f - f12;
            float f25 = -f10;
            path.cubicTo(f24, f11, f25, f23, f25, 0.0f);
            path.cubicTo(f25, f22, f24, f20, 0.0f, f20);
        }
        PointF pointF2 = (PointF) this.f3998e.f();
        path.offset(pointF2.x, pointF2.y);
        path.close();
        this.f4000g.b(path);
        this.f4001h = true;
        return path;
    }

    @Override // c4.d
    public final void c(List list, List list2) {
        int i6 = 0;
        while (true) {
            ArrayList arrayList = (ArrayList) list;
            if (i6 >= arrayList.size()) {
                return;
            }
            d dVar = (d) arrayList.get(i6);
            if (dVar instanceof u) {
                u uVar = (u) dVar;
                if (uVar.f4101c == 1) {
                    this.f4000g.f3982a.add(uVar);
                    uVar.d(this);
                }
            }
            i6++;
        }
    }

    @Override // f4.f
    public final void d(f4.e eVar, int i6, ArrayList arrayList, f4.e eVar2) {
        m4.e.d(eVar, i6, arrayList, eVar2, this);
    }

    @Override // f4.f
    public final void e(fe.g gVar, Object obj) {
        if (obj == a0.f32k) {
            this.f3997d.k(gVar);
        } else if (obj == a0.f35n) {
            this.f3998e.k(gVar);
        }
    }

    @Override // c4.d
    public final String getName() {
        return this.f3995b;
    }
}

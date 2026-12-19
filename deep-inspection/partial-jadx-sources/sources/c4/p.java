package c4;

import a4.a0;
import a4.x;
import android.graphics.Path;
import android.graphics.PointF;
import android.graphics.RectF;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class p implements d4.a, l, n {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f4066c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final boolean f4067d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final x f4068e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final d4.e f4069f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final d4.e f4070g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final d4.i f4071h;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f4074k;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Path f4064a = new Path();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final RectF f4065b = new RectF();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final c f4072i = new c(0);

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public d4.e f4073j = null;

    public p(x xVar, i4.b bVar, h4.i iVar) {
        this.f4066c = iVar.f12697b;
        this.f4067d = iVar.f12699d;
        this.f4068e = xVar;
        d4.e eVarO = iVar.f12700e.o();
        this.f4069f = eVarO;
        d4.e eVarO2 = ((g4.e) iVar.f12701f).o();
        this.f4070g = eVarO2;
        d4.e eVarO3 = iVar.f12698c.o();
        this.f4071h = (d4.i) eVarO3;
        bVar.g(eVarO);
        bVar.g(eVarO2);
        bVar.g(eVarO3);
        eVarO.a(this);
        eVarO2.a(this);
        eVarO3.a(this);
    }

    @Override // d4.a
    public final void a() {
        this.f4074k = false;
        this.f4068e.invalidateSelf();
    }

    @Override // c4.n
    public final Path b() {
        d4.e eVar;
        boolean z2 = this.f4074k;
        Path path = this.f4064a;
        if (z2) {
            return path;
        }
        path.reset();
        if (this.f4067d) {
            this.f4074k = true;
            return path;
        }
        PointF pointF = (PointF) this.f4070g.f();
        float f10 = pointF.x / 2.0f;
        float f11 = pointF.y / 2.0f;
        d4.i iVar = this.f4071h;
        float fL = iVar == null ? 0.0f : iVar.l();
        if (fL == 0.0f && (eVar = this.f4073j) != null) {
            fL = Math.min(((Float) eVar.f()).floatValue(), Math.min(f10, f11));
        }
        float fMin = Math.min(f10, f11);
        if (fL > fMin) {
            fL = fMin;
        }
        PointF pointF2 = (PointF) this.f4069f.f();
        path.moveTo(pointF2.x + f10, (pointF2.y - f11) + fL);
        path.lineTo(pointF2.x + f10, (pointF2.y + f11) - fL);
        RectF rectF = this.f4065b;
        if (fL > 0.0f) {
            float f12 = pointF2.x + f10;
            float f13 = fL * 2.0f;
            float f14 = pointF2.y + f11;
            rectF.set(f12 - f13, f14 - f13, f12, f14);
            path.arcTo(rectF, 0.0f, 90.0f, false);
        }
        path.lineTo((pointF2.x - f10) + fL, pointF2.y + f11);
        if (fL > 0.0f) {
            float f15 = pointF2.x - f10;
            float f16 = pointF2.y + f11;
            float f17 = fL * 2.0f;
            rectF.set(f15, f16 - f17, f17 + f15, f16);
            path.arcTo(rectF, 90.0f, 90.0f, false);
        }
        path.lineTo(pointF2.x - f10, (pointF2.y - f11) + fL);
        if (fL > 0.0f) {
            float f18 = pointF2.x - f10;
            float f19 = pointF2.y - f11;
            float f20 = fL * 2.0f;
            rectF.set(f18, f19, f18 + f20, f20 + f19);
            path.arcTo(rectF, 180.0f, 90.0f, false);
        }
        path.lineTo((pointF2.x + f10) - fL, pointF2.y - f11);
        if (fL > 0.0f) {
            float f21 = pointF2.x + f10;
            float f22 = fL * 2.0f;
            float f23 = pointF2.y - f11;
            rectF.set(f21 - f22, f23, f21, f22 + f23);
            path.arcTo(rectF, 270.0f, 90.0f, false);
        }
        path.close();
        this.f4072i.b(path);
        this.f4074k = true;
        return path;
    }

    /* JADX WARN: Code duplicated, block: B:10:0x0027  */
    /* JADX WARN: Code duplicated, block: B:12:0x002b  */
    /* JADX WARN: Code duplicated, block: B:18:0x0031 A[SYNTHETIC] */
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
                    this.f4072i.f3982a.add(uVar);
                    uVar.d(this);
                } else if (dVar instanceof r) {
                    this.f4073j = ((r) dVar).f4086b;
                }
            } else if (dVar instanceof r) {
                this.f4073j = ((r) dVar).f4086b;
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
        if (obj == a0.f33l) {
            this.f4070g.k(gVar);
        } else if (obj == a0.f35n) {
            this.f4069f.k(gVar);
        } else if (obj == a0.f34m) {
            this.f4071h.k(gVar);
        }
    }

    @Override // c4.d
    public final String getName() {
        return this.f4066c;
    }
}

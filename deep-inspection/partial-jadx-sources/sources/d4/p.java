package d4;

import android.graphics.PointF;
import java.util.ArrayList;
import java.util.Collections;

/* JADX INFO: loaded from: classes.dex */
public final class p extends e {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final PointF f8311i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final PointF f8312j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final e f8313k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final e f8314l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public fe.g f8315m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public fe.g f8316n;

    public p(i iVar, i iVar2) {
        super(Collections.emptyList());
        this.f8311i = new PointF();
        this.f8312j = new PointF();
        this.f8313k = iVar;
        this.f8314l = iVar2;
        j(this.f8287d);
    }

    @Override // d4.e
    public final Object f() {
        return l(0.0f);
    }

    @Override // d4.e
    public final /* bridge */ /* synthetic */ Object g(n4.a aVar, float f10) {
        return l(f10);
    }

    @Override // d4.e
    public final void j(float f10) {
        e eVar = this.f8313k;
        eVar.j(f10);
        e eVar2 = this.f8314l;
        eVar2.j(f10);
        this.f8311i.set(((Float) eVar.f()).floatValue(), ((Float) eVar2.f()).floatValue());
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

    public final PointF l(float f10) {
        Float f11;
        e eVar;
        n4.a aVarB;
        e eVar2;
        n4.a aVarB2;
        Float f12 = null;
        if (this.f8315m == null || (aVarB2 = (eVar2 = this.f8313k).b()) == null) {
            f11 = null;
        } else {
            float fD = eVar2.d();
            Float f13 = aVarB2.f18038h;
            fe.g gVar = this.f8315m;
            float f14 = aVarB2.f18037g;
            f11 = (Float) gVar.f(f14, f13 == null ? f14 : f13.floatValue(), (Float) aVarB2.f18032b, (Float) aVarB2.f18033c, f10, f10, fD);
        }
        if (this.f8316n != null && (aVarB = (eVar = this.f8314l).b()) != null) {
            float fD2 = eVar.d();
            Float f15 = aVarB.f18038h;
            fe.g gVar2 = this.f8316n;
            float f16 = aVarB.f18037g;
            f12 = (Float) gVar2.f(f16, f15 == null ? f16 : f15.floatValue(), (Float) aVarB.f18032b, (Float) aVarB.f18033c, f10, f10, fD2);
        }
        PointF pointF = this.f8311i;
        PointF pointF2 = this.f8312j;
        if (f11 == null) {
            pointF2.set(pointF.x, 0.0f);
        } else {
            pointF2.set(f11.floatValue(), 0.0f);
        }
        if (f12 == null) {
            pointF2.set(pointF2.x, pointF.y);
        } else {
            pointF2.set(pointF2.x, f12.floatValue());
        }
        return pointF2;
    }
}

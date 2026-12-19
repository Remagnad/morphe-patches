package c4;

import a4.a0;
import a4.x;
import android.graphics.BlurMaskFilter;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Matrix;
import android.graphics.Path;
import android.graphics.PointF;
import android.graphics.RectF;
import com.samsung.android.sdk.cover.ScoverState;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class h implements f, d4.a, l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Path f4002a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final b4.a f4003b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final i4.b f4004c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String f4005d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f4006e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final ArrayList f4007f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final d4.e f4008g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final d4.e f4009h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public d4.t f4010i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final x f4011j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public d4.e f4012k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public float f4013l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final d4.h f4014m;

    public h(x xVar, i4.b bVar, h4.l lVar) {
        g4.a aVar;
        Path path = new Path();
        this.f4002a = path;
        this.f4003b = new b4.a(1);
        this.f4007f = new ArrayList();
        this.f4004c = bVar;
        this.f4005d = lVar.f12708c;
        this.f4006e = lVar.f12711f;
        this.f4011j = xVar;
        if (bVar.l() != null) {
            d4.e eVarO = ((g4.b) bVar.l().f14778h).o();
            this.f4012k = eVarO;
            eVarO.a(this);
            bVar.g(this.f4012k);
        }
        if (bVar.m() != null) {
            this.f4014m = new d4.h(this, bVar, bVar.m());
        }
        g4.a aVar2 = lVar.f12709d;
        if (aVar2 == null || (aVar = lVar.f12710e) == null) {
            this.f4008g = null;
            this.f4009h = null;
            return;
        }
        path.setFillType(lVar.f12707b);
        d4.e eVarO2 = aVar2.o();
        this.f4008g = eVarO2;
        eVarO2.a(this);
        bVar.g(eVarO2);
        d4.e eVarO3 = aVar.o();
        this.f4009h = eVarO3;
        eVarO3.a(this);
        bVar.g(eVarO3);
    }

    @Override // d4.a
    public final void a() {
        this.f4011j.invalidateSelf();
    }

    @Override // c4.d
    public final void c(List list, List list2) {
        for (int i6 = 0; i6 < list2.size(); i6++) {
            d dVar = (d) list2.get(i6);
            if (dVar instanceof n) {
                this.f4007f.add((n) dVar);
            }
        }
    }

    @Override // f4.f
    public final void d(f4.e eVar, int i6, ArrayList arrayList, f4.e eVar2) {
        m4.e.d(eVar, i6, arrayList, eVar2, this);
    }

    @Override // f4.f
    public final void e(fe.g gVar, Object obj) {
        if (obj == a0.f22a) {
            this.f4008g.k(gVar);
            return;
        }
        if (obj == a0.f25d) {
            this.f4009h.k(gVar);
            return;
        }
        ColorFilter colorFilter = a0.K;
        i4.b bVar = this.f4004c;
        if (obj == colorFilter) {
            d4.t tVar = this.f4010i;
            if (tVar != null) {
                bVar.p(tVar);
            }
            if (gVar == null) {
                this.f4010i = null;
                return;
            }
            d4.t tVar2 = new d4.t(gVar, null);
            this.f4010i = tVar2;
            tVar2.a(this);
            bVar.g(this.f4010i);
            return;
        }
        if (obj == a0.f31j) {
            d4.e eVar = this.f4012k;
            if (eVar != null) {
                eVar.k(gVar);
                return;
            }
            d4.t tVar3 = new d4.t(gVar, null);
            this.f4012k = tVar3;
            tVar3.a(this);
            bVar.g(this.f4012k);
            return;
        }
        Integer num = a0.f26e;
        d4.h hVar = this.f4014m;
        if (obj == num && hVar != null) {
            hVar.f8294b.k(gVar);
            return;
        }
        if (obj == a0.G && hVar != null) {
            hVar.c(gVar);
            return;
        }
        if (obj == a0.H && hVar != null) {
            hVar.f8296d.k(gVar);
            return;
        }
        if (obj == a0.I && hVar != null) {
            hVar.f8297e.k(gVar);
        } else {
            if (obj != a0.J || hVar == null) {
                return;
            }
            hVar.f8298f.k(gVar);
        }
    }

    @Override // c4.f
    public final void f(RectF rectF, Matrix matrix, boolean z2) {
        Path path = this.f4002a;
        path.reset();
        int i6 = 0;
        while (true) {
            ArrayList arrayList = this.f4007f;
            if (i6 >= arrayList.size()) {
                path.computeBounds(rectF, false);
                rectF.set(rectF.left - 1.0f, rectF.top - 1.0f, rectF.right + 1.0f, rectF.bottom + 1.0f);
                return;
            } else {
                path.addPath(((n) arrayList.get(i6)).b(), matrix);
                i6++;
            }
        }
    }

    @Override // c4.d
    public final String getName() {
        return this.f4005d;
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$PrimitiveArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    @Override // c4.f
    public final void h(Canvas canvas, Matrix matrix, int i6) {
        BlurMaskFilter blurMaskFilter;
        if (this.f4006e) {
            return;
        }
        d4.f fVar = (d4.f) this.f4008g;
        int iL = fVar.l(fVar.b(), fVar.d());
        int iIntValue = (int) ((((i6 / 255.0f) * ((Integer) this.f4009h.f()).intValue()) / 100.0f) * 255.0f);
        PointF pointF = m4.e.f17428a;
        int i10 = 0;
        int iMax = (Math.max(0, Math.min(ScoverState.TYPE_NFC_SMART_COVER, iIntValue)) << 24) | (iL & 16777215);
        b4.a aVar = this.f4003b;
        aVar.setColor(iMax);
        d4.t tVar = this.f4010i;
        if (tVar != null) {
            aVar.setColorFilter((ColorFilter) tVar.f());
        }
        d4.e eVar = this.f4012k;
        if (eVar != null) {
            float fFloatValue = ((Float) eVar.f()).floatValue();
            if (fFloatValue == 0.0f) {
                aVar.setMaskFilter(null);
            } else if (fFloatValue != this.f4013l) {
                i4.b bVar = this.f4004c;
                if (bVar.A == fFloatValue) {
                    blurMaskFilter = bVar.B;
                } else {
                    BlurMaskFilter blurMaskFilter2 = new BlurMaskFilter(fFloatValue / 2.0f, BlurMaskFilter.Blur.NORMAL);
                    bVar.B = blurMaskFilter2;
                    bVar.A = fFloatValue;
                    blurMaskFilter = blurMaskFilter2;
                }
                aVar.setMaskFilter(blurMaskFilter);
            }
            this.f4013l = fFloatValue;
        }
        d4.h hVar = this.f4014m;
        if (hVar != null) {
            hVar.b(aVar);
        }
        Path path = this.f4002a;
        path.reset();
        while (true) {
            ArrayList arrayList = this.f4007f;
            if (i10 >= arrayList.size()) {
                canvas.drawPath(path, aVar);
                k9.a.w();
                return;
            } else {
                path.addPath(((n) arrayList.get(i10)).b(), matrix);
                i10++;
            }
        }
    }
}

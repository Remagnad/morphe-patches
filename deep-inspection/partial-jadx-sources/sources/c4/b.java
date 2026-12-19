package c4;

import a4.a0;
import a4.x;
import android.graphics.BlurMaskFilter;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.DashPathEffect;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PathMeasure;
import android.graphics.PointF;
import android.graphics.RectF;
import com.samsung.android.sdk.cover.ScoverState;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public abstract class b implements d4.a, l, f {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final x f3969e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final i4.b f3970f;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final float[] f3972h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final b4.a f3973i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final d4.i f3974j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final d4.e f3975k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final ArrayList f3976l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final d4.i f3977m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public d4.t f3978n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public d4.e f3979o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public float f3980p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final d4.h f3981q;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final PathMeasure f3965a = new PathMeasure();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Path f3966b = new Path();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Path f3967c = new Path();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final RectF f3968d = new RectF();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final ArrayList f3971g = new ArrayList();

    public b(x xVar, i4.b bVar, Paint.Cap cap, Paint.Join join, float f10, g4.a aVar, g4.b bVar2, List list, g4.b bVar3) {
        b4.a aVar2 = new b4.a(1);
        this.f3973i = aVar2;
        this.f3980p = 0.0f;
        this.f3969e = xVar;
        this.f3970f = bVar;
        aVar2.setStyle(Paint.Style.STROKE);
        aVar2.setStrokeCap(cap);
        aVar2.setStrokeJoin(join);
        aVar2.setStrokeMiter(f10);
        this.f3975k = aVar.o();
        this.f3974j = (d4.i) bVar2.o();
        if (bVar3 == null) {
            this.f3977m = null;
        } else {
            this.f3977m = (d4.i) bVar3.o();
        }
        this.f3976l = new ArrayList(list.size());
        this.f3972h = new float[list.size()];
        for (int i6 = 0; i6 < list.size(); i6++) {
            this.f3976l.add(((g4.b) list.get(i6)).o());
        }
        bVar.g(this.f3975k);
        bVar.g(this.f3974j);
        for (int i10 = 0; i10 < this.f3976l.size(); i10++) {
            bVar.g((d4.e) this.f3976l.get(i10));
        }
        d4.i iVar = this.f3977m;
        if (iVar != null) {
            bVar.g(iVar);
        }
        this.f3975k.a(this);
        this.f3974j.a(this);
        for (int i11 = 0; i11 < list.size(); i11++) {
            ((d4.e) this.f3976l.get(i11)).a(this);
        }
        d4.i iVar2 = this.f3977m;
        if (iVar2 != null) {
            iVar2.a(this);
        }
        if (bVar.l() != null) {
            d4.e eVarO = ((g4.b) bVar.l().f14778h).o();
            this.f3979o = eVarO;
            eVarO.a(this);
            bVar.g(this.f3979o);
        }
        if (bVar.m() != null) {
            this.f3981q = new d4.h(this, bVar, bVar.m());
        }
    }

    @Override // d4.a
    public final void a() {
        this.f3969e.invalidateSelf();
    }

    @Override // c4.d
    public final void c(List list, List list2) {
        ArrayList arrayList;
        ArrayList arrayList2 = (ArrayList) list;
        a aVar = null;
        u uVar = null;
        for (int size = arrayList2.size() - 1; size >= 0; size--) {
            d dVar = (d) arrayList2.get(size);
            if (dVar instanceof u) {
                u uVar2 = (u) dVar;
                if (uVar2.f4101c == 2) {
                    uVar = uVar2;
                }
            }
        }
        if (uVar != null) {
            uVar.d(this);
        }
        int size2 = list2.size();
        while (true) {
            size2--;
            arrayList = this.f3971g;
            if (size2 < 0) {
                break;
            }
            d dVar2 = (d) list2.get(size2);
            if (dVar2 instanceof u) {
                u uVar3 = (u) dVar2;
                if (uVar3.f4101c == 2) {
                    if (aVar != null) {
                        arrayList.add(aVar);
                    }
                    a aVar2 = new a(uVar3);
                    uVar3.d(this);
                    aVar = aVar2;
                }
            }
            if (dVar2 instanceof n) {
                if (aVar == null) {
                    aVar = new a(uVar);
                }
                aVar.f3963a.add((n) dVar2);
            }
        }
        if (aVar != null) {
            arrayList.add(aVar);
        }
    }

    @Override // f4.f
    public final void d(f4.e eVar, int i6, ArrayList arrayList, f4.e eVar2) {
        m4.e.d(eVar, i6, arrayList, eVar2, this);
    }

    @Override // f4.f
    public void e(fe.g gVar, Object obj) {
        if (obj == a0.f25d) {
            this.f3975k.k(gVar);
            return;
        }
        if (obj == a0.f40s) {
            this.f3974j.k(gVar);
            return;
        }
        ColorFilter colorFilter = a0.K;
        i4.b bVar = this.f3970f;
        if (obj == colorFilter) {
            d4.t tVar = this.f3978n;
            if (tVar != null) {
                bVar.p(tVar);
            }
            if (gVar == null) {
                this.f3978n = null;
                return;
            }
            d4.t tVar2 = new d4.t(gVar, null);
            this.f3978n = tVar2;
            tVar2.a(this);
            bVar.g(this.f3978n);
            return;
        }
        if (obj == a0.f31j) {
            d4.e eVar = this.f3979o;
            if (eVar != null) {
                eVar.k(gVar);
                return;
            }
            d4.t tVar3 = new d4.t(gVar, null);
            this.f3979o = tVar3;
            tVar3.a(this);
            bVar.g(this.f3979o);
            return;
        }
        Integer num = a0.f26e;
        d4.h hVar = this.f3981q;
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
        Path path = this.f3966b;
        path.reset();
        int i6 = 0;
        while (true) {
            ArrayList arrayList = this.f3971g;
            if (i6 >= arrayList.size()) {
                RectF rectF2 = this.f3968d;
                path.computeBounds(rectF2, false);
                float fL = this.f3974j.l() / 2.0f;
                rectF2.set(rectF2.left - fL, rectF2.top - fL, rectF2.right + fL, rectF2.bottom + fL);
                rectF.set(rectF2);
                rectF.set(rectF.left - 1.0f, rectF.top - 1.0f, rectF.right + 1.0f, rectF.bottom + 1.0f);
                k9.a.w();
                return;
            }
            a aVar = (a) arrayList.get(i6);
            for (int i10 = 0; i10 < aVar.f3963a.size(); i10++) {
                path.addPath(((n) aVar.f3963a.get(i10)).b(), matrix);
            }
            i6++;
        }
    }

    /* JADX WARN: Code duplicated, block: B:86:0x021b  */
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
    public void h(Canvas canvas, Matrix matrix, int i6) {
        float[] fArr;
        boolean z2;
        float f10;
        BlurMaskFilter blurMaskFilter;
        b bVar = this;
        float[] fArr2 = (float[]) m4.g.f17433d.get();
        boolean z3 = false;
        fArr2[0] = 0.0f;
        fArr2[1] = 0.0f;
        fArr2[2] = 37394.73f;
        fArr2[3] = 39575.234f;
        matrix.mapPoints(fArr2);
        if (fArr2[0] == fArr2[2] || fArr2[1] == fArr2[3]) {
            k9.a.w();
            return;
        }
        d4.k kVar = (d4.k) bVar.f3975k;
        float fL = (i6 / 255.0f) * kVar.l(kVar.b(), kVar.d());
        float f11 = 100.0f;
        PointF pointF = m4.e.f17428a;
        int iMax = Math.max(0, Math.min(ScoverState.TYPE_NFC_SMART_COVER, (int) ((fL / 100.0f) * 255.0f)));
        b4.a aVar = bVar.f3973i;
        aVar.setAlpha(iMax);
        aVar.setStrokeWidth(m4.g.d(matrix) * bVar.f3974j.l());
        if (aVar.getStrokeWidth() <= 0.0f) {
            k9.a.w();
            return;
        }
        ArrayList arrayList = bVar.f3976l;
        if (arrayList.isEmpty()) {
            k9.a.w();
        } else {
            float fD = m4.g.d(matrix);
            int i10 = 0;
            while (true) {
                int size = arrayList.size();
                fArr = bVar.f3972h;
                if (i10 >= size) {
                    break;
                }
                float fFloatValue = ((Float) ((d4.e) arrayList.get(i10)).f()).floatValue();
                fArr[i10] = fFloatValue;
                if (i10 % 2 == 0) {
                    if (fFloatValue < 1.0f) {
                        fArr[i10] = 1.0f;
                    }
                } else if (fFloatValue < 0.1f) {
                    fArr[i10] = 0.1f;
                }
                fArr[i10] = fArr[i10] * fD;
                i10++;
            }
            d4.i iVar = bVar.f3977m;
            aVar.setPathEffect(new DashPathEffect(fArr, iVar == null ? 0.0f : ((Float) iVar.f()).floatValue() * fD));
            k9.a.w();
        }
        d4.t tVar = bVar.f3978n;
        if (tVar != null) {
            aVar.setColorFilter((ColorFilter) tVar.f());
        }
        d4.e eVar = bVar.f3979o;
        if (eVar != null) {
            float fFloatValue2 = ((Float) eVar.f()).floatValue();
            if (fFloatValue2 == 0.0f) {
                aVar.setMaskFilter(null);
            } else if (fFloatValue2 != bVar.f3980p) {
                i4.b bVar2 = bVar.f3970f;
                if (bVar2.A == fFloatValue2) {
                    blurMaskFilter = bVar2.B;
                } else {
                    BlurMaskFilter blurMaskFilter2 = new BlurMaskFilter(fFloatValue2 / 2.0f, BlurMaskFilter.Blur.NORMAL);
                    bVar2.B = blurMaskFilter2;
                    bVar2.A = fFloatValue2;
                    blurMaskFilter = blurMaskFilter2;
                }
                aVar.setMaskFilter(blurMaskFilter);
            }
            bVar.f3980p = fFloatValue2;
        }
        d4.h hVar = bVar.f3981q;
        if (hVar != null) {
            hVar.b(aVar);
        }
        int i11 = 0;
        while (true) {
            ArrayList arrayList2 = bVar.f3971g;
            if (i11 >= arrayList2.size()) {
                k9.a.w();
                return;
            }
            a aVar2 = (a) arrayList2.get(i11);
            u uVar = aVar2.f3964b;
            Path path = bVar.f3966b;
            ArrayList arrayList3 = aVar2.f3963a;
            if (uVar != null) {
                path.reset();
                int size2 = arrayList3.size();
                while (true) {
                    size2--;
                    if (size2 < 0) {
                        break;
                    } else {
                        path.addPath(((n) arrayList3.get(size2)).b(), matrix);
                    }
                }
                u uVar2 = aVar2.f3964b;
                float fFloatValue3 = ((Float) uVar2.f4102d.f()).floatValue() / f11;
                float fFloatValue4 = ((Float) uVar2.f4103e.f()).floatValue() / f11;
                float fFloatValue5 = ((Float) uVar2.f4104f.f()).floatValue() / 360.0f;
                if (fFloatValue3 >= 0.01f || fFloatValue4 <= 0.99f) {
                    PathMeasure pathMeasure = bVar.f3965a;
                    pathMeasure.setPath(path, z3);
                    float length = pathMeasure.getLength();
                    while (pathMeasure.nextContour()) {
                        length = pathMeasure.getLength() + length;
                    }
                    float f12 = fFloatValue5 * length;
                    float f13 = (fFloatValue3 * length) + f12;
                    float fMin = Math.min((fFloatValue4 * length) + f12, (f13 + length) - 1.0f);
                    int size3 = arrayList3.size() - 1;
                    float f14 = 0.0f;
                    while (size3 >= 0) {
                        Path path2 = bVar.f3967c;
                        path2.set(((n) arrayList3.get(size3)).b());
                        path2.transform(matrix);
                        pathMeasure.setPath(path2, z3);
                        float length2 = pathMeasure.getLength();
                        if (fMin > length) {
                            float f15 = fMin - length;
                            if (f15 >= f14 + length2 || f14 >= f15) {
                                f10 = f14 + length2;
                                if (f10 < f13 && f14 <= fMin) {
                                    if (f10 > fMin || f13 >= f14) {
                                        m4.g.a(path2, f13 < f14 ? 0.0f : (f13 - f14) / length2, fMin > f10 ? 1.0f : (fMin - f14) / length2, 0.0f);
                                        canvas.drawPath(path2, aVar);
                                    } else {
                                        canvas.drawPath(path2, aVar);
                                    }
                                }
                            } else {
                                m4.g.a(path2, f13 > length ? (f13 - length) / length2 : 0.0f, Math.min(f15 / length2, 1.0f), 0.0f);
                                canvas.drawPath(path2, aVar);
                            }
                        } else {
                            f10 = f14 + length2;
                            if (f10 < f13) {
                            }
                        }
                        f14 += length2;
                        size3--;
                        bVar = this;
                        z3 = false;
                    }
                    k9.a.w();
                } else {
                    canvas.drawPath(path, aVar);
                    k9.a.w();
                }
                z2 = true;
            } else {
                path.reset();
                z2 = true;
                for (int size4 = arrayList3.size() - 1; size4 >= 0; size4--) {
                    path.addPath(((n) arrayList3.get(size4)).b(), matrix);
                }
                k9.a.w();
                canvas.drawPath(path, aVar);
                k9.a.w();
            }
            i11++;
            bVar = this;
            z3 = false;
            f11 = 100.0f;
        }
    }
}

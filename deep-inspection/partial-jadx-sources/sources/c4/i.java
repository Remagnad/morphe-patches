package c4;

import a4.a0;
import a4.x;
import android.graphics.BlurMaskFilter;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Path;
import android.graphics.PointF;
import android.graphics.RadialGradient;
import android.graphics.RectF;
import android.graphics.Shader;
import com.samsung.android.sdk.cover.ScoverState;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class i implements f, d4.a, l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f4015a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f4016b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final i4.b f4017c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final androidx.collection.d f4018d = new androidx.collection.d();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final androidx.collection.d f4019e = new androidx.collection.d();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final Path f4020f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final b4.a f4021g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final RectF f4022h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final ArrayList f4023i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final int f4024j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final d4.e f4025k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final d4.e f4026l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final d4.e f4027m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final d4.e f4028n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public d4.t f4029o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public d4.t f4030p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final x f4031q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final int f4032r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public d4.e f4033s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public float f4034t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final d4.h f4035u;

    public i(x xVar, i4.b bVar, h4.d dVar) {
        Path path = new Path();
        this.f4020f = path;
        this.f4021g = new b4.a(1);
        this.f4022h = new RectF();
        this.f4023i = new ArrayList();
        this.f4034t = 0.0f;
        this.f4017c = bVar;
        this.f4015a = dVar.f12664g;
        this.f4016b = dVar.f12665h;
        this.f4031q = xVar;
        this.f4024j = dVar.f12658a;
        path.setFillType(dVar.f12659b);
        this.f4032r = (int) (xVar.f133e.b() / 32.0f);
        d4.e eVarO = dVar.f12660c.o();
        this.f4025k = eVarO;
        eVarO.a(this);
        bVar.g(eVarO);
        d4.e eVarO2 = dVar.f12661d.o();
        this.f4026l = eVarO2;
        eVarO2.a(this);
        bVar.g(eVarO2);
        d4.e eVarO3 = dVar.f12662e.o();
        this.f4027m = eVarO3;
        eVarO3.a(this);
        bVar.g(eVarO3);
        d4.e eVarO4 = dVar.f12663f.o();
        this.f4028n = eVarO4;
        eVarO4.a(this);
        bVar.g(eVarO4);
        if (bVar.l() != null) {
            d4.e eVarO5 = ((g4.b) bVar.l().f14778h).o();
            this.f4033s = eVarO5;
            eVarO5.a(this);
            bVar.g(this.f4033s);
        }
        if (bVar.m() != null) {
            this.f4035u = new d4.h(this, bVar, bVar.m());
        }
    }

    @Override // d4.a
    public final void a() {
        this.f4031q.invalidateSelf();
    }

    @Override // c4.d
    public final void c(List list, List list2) {
        for (int i6 = 0; i6 < list2.size(); i6++) {
            d dVar = (d) list2.get(i6);
            if (dVar instanceof n) {
                this.f4023i.add((n) dVar);
            }
        }
    }

    @Override // f4.f
    public final void d(f4.e eVar, int i6, ArrayList arrayList, f4.e eVar2) {
        m4.e.d(eVar, i6, arrayList, eVar2, this);
    }

    @Override // f4.f
    public final void e(fe.g gVar, Object obj) {
        if (obj == a0.f25d) {
            this.f4026l.k(gVar);
            return;
        }
        ColorFilter colorFilter = a0.K;
        i4.b bVar = this.f4017c;
        if (obj == colorFilter) {
            d4.t tVar = this.f4029o;
            if (tVar != null) {
                bVar.p(tVar);
            }
            if (gVar == null) {
                this.f4029o = null;
                return;
            }
            d4.t tVar2 = new d4.t(gVar, null);
            this.f4029o = tVar2;
            tVar2.a(this);
            bVar.g(this.f4029o);
            return;
        }
        if (obj == a0.L) {
            d4.t tVar3 = this.f4030p;
            if (tVar3 != null) {
                bVar.p(tVar3);
            }
            if (gVar == null) {
                this.f4030p = null;
                return;
            }
            this.f4018d.a();
            this.f4019e.a();
            d4.t tVar4 = new d4.t(gVar, null);
            this.f4030p = tVar4;
            tVar4.a(this);
            bVar.g(this.f4030p);
            return;
        }
        if (obj == a0.f31j) {
            d4.e eVar = this.f4033s;
            if (eVar != null) {
                eVar.k(gVar);
                return;
            }
            d4.t tVar5 = new d4.t(gVar, null);
            this.f4033s = tVar5;
            tVar5.a(this);
            bVar.g(this.f4033s);
            return;
        }
        Integer num = a0.f26e;
        d4.h hVar = this.f4035u;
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
        Path path = this.f4020f;
        path.reset();
        int i6 = 0;
        while (true) {
            ArrayList arrayList = this.f4023i;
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

    public final int[] g(int[] iArr) {
        d4.t tVar = this.f4030p;
        if (tVar != null) {
            Integer[] numArr = (Integer[]) tVar.f();
            int i6 = 0;
            if (iArr.length == numArr.length) {
                while (i6 < iArr.length) {
                    iArr[i6] = numArr[i6].intValue();
                    i6++;
                }
            } else {
                iArr = new int[numArr.length];
                while (i6 < numArr.length) {
                    iArr[i6] = numArr[i6].intValue();
                    i6++;
                }
            }
        }
        return iArr;
    }

    @Override // c4.d
    public final String getName() {
        return this.f4015a;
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
        Shader radialGradient;
        if (this.f4016b) {
            return;
        }
        Path path = this.f4020f;
        path.reset();
        int i10 = 0;
        while (true) {
            ArrayList arrayList = this.f4023i;
            if (i10 >= arrayList.size()) {
                break;
            }
            path.addPath(((n) arrayList.get(i10)).b(), matrix);
            i10++;
        }
        path.computeBounds(this.f4022h, false);
        int i11 = this.f4024j;
        d4.e eVar = this.f4025k;
        d4.e eVar2 = this.f4028n;
        d4.e eVar3 = this.f4027m;
        if (i11 == 1) {
            long jI = i();
            androidx.collection.d dVar = this.f4018d;
            radialGradient = (LinearGradient) dVar.d(null, jI);
            if (radialGradient == null) {
                PointF pointF = (PointF) eVar3.f();
                PointF pointF2 = (PointF) eVar2.f();
                h4.c cVar = (h4.c) eVar.f();
                radialGradient = new LinearGradient(pointF.x, pointF.y, pointF2.x, pointF2.y, g(cVar.f12657b), cVar.f12656a, Shader.TileMode.CLAMP);
                dVar.e(radialGradient, jI);
            }
        } else {
            long jI2 = i();
            androidx.collection.d dVar2 = this.f4019e;
            radialGradient = (RadialGradient) dVar2.d(null, jI2);
            if (radialGradient == null) {
                PointF pointF3 = (PointF) eVar3.f();
                PointF pointF4 = (PointF) eVar2.f();
                h4.c cVar2 = (h4.c) eVar.f();
                int[] iArrG = g(cVar2.f12657b);
                float[] fArr = cVar2.f12656a;
                float f10 = pointF3.x;
                float f11 = pointF3.y;
                float fHypot = (float) Math.hypot(pointF4.x - f10, pointF4.y - f11);
                if (fHypot <= 0.0f) {
                    fHypot = 0.001f;
                }
                radialGradient = new RadialGradient(f10, f11, fHypot, iArrG, fArr, Shader.TileMode.CLAMP);
                dVar2.e(radialGradient, jI2);
            }
        }
        radialGradient.setLocalMatrix(matrix);
        b4.a aVar = this.f4021g;
        aVar.setShader(radialGradient);
        d4.t tVar = this.f4029o;
        if (tVar != null) {
            aVar.setColorFilter((ColorFilter) tVar.f());
        }
        d4.e eVar4 = this.f4033s;
        if (eVar4 != null) {
            float fFloatValue = ((Float) eVar4.f()).floatValue();
            if (fFloatValue == 0.0f) {
                aVar.setMaskFilter(null);
            } else if (fFloatValue != this.f4034t) {
                aVar.setMaskFilter(new BlurMaskFilter(fFloatValue, BlurMaskFilter.Blur.NORMAL));
            }
            this.f4034t = fFloatValue;
        }
        d4.h hVar = this.f4035u;
        if (hVar != null) {
            hVar.b(aVar);
        }
        int iIntValue = (int) ((((i6 / 255.0f) * ((Integer) this.f4026l.f()).intValue()) / 100.0f) * 255.0f);
        PointF pointF5 = m4.e.f17428a;
        aVar.setAlpha(Math.max(0, Math.min(ScoverState.TYPE_NFC_SMART_COVER, iIntValue)));
        canvas.drawPath(path, aVar);
        k9.a.w();
    }

    public final int i() {
        float f10 = this.f4027m.f8287d;
        int i6 = this.f4032r;
        int iRound = Math.round(f10 * i6);
        int iRound2 = Math.round(this.f4028n.f8287d * i6);
        int iRound3 = Math.round(this.f4025k.f8287d * i6);
        int i10 = iRound != 0 ? 527 * iRound : 17;
        if (iRound2 != 0) {
            i10 = i10 * 31 * iRound2;
        }
        return iRound3 != 0 ? i10 * 31 * iRound3 : i10;
    }
}

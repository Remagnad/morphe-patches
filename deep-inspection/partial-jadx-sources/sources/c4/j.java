package c4;

import a4.a0;
import a4.x;
import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.PointF;
import android.graphics.RadialGradient;
import android.graphics.RectF;
import android.graphics.Shader;

/* JADX INFO: loaded from: classes.dex */
public final class j extends b {
    public final d4.e A;
    public d4.t B;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final String f4036r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final boolean f4037s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final androidx.collection.d f4038t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final androidx.collection.d f4039u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final RectF f4040v;
    public final int w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final int f4041x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final d4.e f4042y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final d4.e f4043z;

    /* JADX WARN: Illegal instructions before constructor call */
    public j(x xVar, i4.b bVar, h4.e eVar) {
        Paint.Join join;
        Paint.Join join2;
        int i6 = eVar.f12673h;
        if (i6 == 0) {
            throw null;
        }
        int i10 = i6 - 1;
        Paint.Cap cap = i10 != 0 ? i10 != 1 ? Paint.Cap.SQUARE : Paint.Cap.ROUND : Paint.Cap.BUTT;
        int i11 = eVar.f12674i;
        if (i11 == 0) {
            throw null;
        }
        int i12 = i11 - 1;
        if (i12 == 0) {
            join = Paint.Join.MITER;
        } else {
            if (i12 != 1) {
                if (i12 != 2) {
                    join2 = null;
                } else {
                    join = Paint.Join.BEVEL;
                }
                super(xVar, bVar, cap, join2, eVar.f12675j, eVar.f12669d, eVar.f12672g, eVar.f12676k, eVar.f12677l);
                this.f4038t = new androidx.collection.d();
                this.f4039u = new androidx.collection.d();
                this.f4040v = new RectF();
                this.f4036r = eVar.f12666a;
                this.w = eVar.f12667b;
                this.f4037s = eVar.f12678m;
                this.f4041x = (int) (xVar.f133e.b() / 32.0f);
                d4.e eVarO = eVar.f12668c.o();
                this.f4042y = eVarO;
                eVarO.a(this);
                bVar.g(eVarO);
                d4.e eVarO2 = eVar.f12670e.o();
                this.f4043z = eVarO2;
                eVarO2.a(this);
                bVar.g(eVarO2);
                d4.e eVarO3 = eVar.f12671f.o();
                this.A = eVarO3;
                eVarO3.a(this);
                bVar.g(eVarO3);
            }
            join = Paint.Join.ROUND;
        }
        join2 = join;
        super(xVar, bVar, cap, join2, eVar.f12675j, eVar.f12669d, eVar.f12672g, eVar.f12676k, eVar.f12677l);
        this.f4038t = new androidx.collection.d();
        this.f4039u = new androidx.collection.d();
        this.f4040v = new RectF();
        this.f4036r = eVar.f12666a;
        this.w = eVar.f12667b;
        this.f4037s = eVar.f12678m;
        this.f4041x = (int) (xVar.f133e.b() / 32.0f);
        d4.e eVarO4 = eVar.f12668c.o();
        this.f4042y = eVarO4;
        eVarO4.a(this);
        bVar.g(eVarO4);
        d4.e eVarO5 = eVar.f12670e.o();
        this.f4043z = eVarO5;
        eVarO5.a(this);
        bVar.g(eVarO5);
        d4.e eVarO6 = eVar.f12671f.o();
        this.A = eVarO6;
        eVarO6.a(this);
        bVar.g(eVarO6);
    }

    @Override // c4.b, f4.f
    public final void e(fe.g gVar, Object obj) {
        super.e(gVar, obj);
        if (obj == a0.L) {
            d4.t tVar = this.B;
            i4.b bVar = this.f3970f;
            if (tVar != null) {
                bVar.p(tVar);
            }
            if (gVar == null) {
                this.B = null;
                return;
            }
            d4.t tVar2 = new d4.t(gVar, null);
            this.B = tVar2;
            tVar2.a(this);
            bVar.g(this.B);
        }
    }

    public final int[] g(int[] iArr) {
        d4.t tVar = this.B;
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
        return this.f4036r;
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
    @Override // c4.b, c4.f
    public final void h(Canvas canvas, Matrix matrix, int i6) {
        Shader radialGradient;
        if (this.f4037s) {
            return;
        }
        f(this.f4040v, matrix, false);
        int i10 = this.w;
        d4.e eVar = this.f4042y;
        d4.e eVar2 = this.A;
        d4.e eVar3 = this.f4043z;
        if (i10 == 1) {
            long jI = i();
            androidx.collection.d dVar = this.f4038t;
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
            androidx.collection.d dVar2 = this.f4039u;
            radialGradient = (RadialGradient) dVar2.d(null, jI2);
            if (radialGradient == null) {
                PointF pointF3 = (PointF) eVar3.f();
                PointF pointF4 = (PointF) eVar2.f();
                h4.c cVar2 = (h4.c) eVar.f();
                int[] iArrG = g(cVar2.f12657b);
                float[] fArr = cVar2.f12656a;
                float f10 = pointF3.x;
                float f11 = pointF3.y;
                radialGradient = new RadialGradient(f10, f11, (float) Math.hypot(pointF4.x - f10, pointF4.y - f11), iArrG, fArr, Shader.TileMode.CLAMP);
                dVar2.e(radialGradient, jI2);
            }
        }
        radialGradient.setLocalMatrix(matrix);
        this.f3973i.setShader(radialGradient);
        super.h(canvas, matrix, i6);
    }

    public final int i() {
        float f10 = this.f4043z.f8287d;
        int i6 = this.f4041x;
        int iRound = Math.round(f10 * i6);
        int iRound2 = Math.round(this.A.f8287d * i6);
        int iRound3 = Math.round(this.f4042y.f8287d * i6);
        int i10 = iRound != 0 ? 527 * iRound : 17;
        if (iRound2 != 0) {
            i10 = i10 * 31 * iRound2;
        }
        return iRound3 != 0 ? i10 * 31 * iRound3 : i10;
    }
}

package d4;

import a4.a0;
import android.graphics.Matrix;
import android.graphics.PointF;
import f.u0;
import java.util.Collections;

/* JADX INFO: loaded from: classes.dex */
public final class s {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Matrix f8320a = new Matrix();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Matrix f8321b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Matrix f8322c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Matrix f8323d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final float[] f8324e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public e f8325f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public e f8326g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public e f8327h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public e f8328i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public e f8329j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public i f8330k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public i f8331l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public e f8332m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public e f8333n;

    public s(g4.d dVar) {
        u0 u0Var = dVar.f11584a;
        this.f8325f = u0Var == null ? null : u0Var.o();
        g4.e eVar = dVar.f11585b;
        this.f8326g = eVar == null ? null : eVar.o();
        g4.a aVar = dVar.f11586c;
        this.f8327h = aVar == null ? null : aVar.o();
        g4.b bVar = dVar.f11587d;
        this.f8328i = bVar == null ? null : bVar.o();
        g4.b bVar2 = dVar.f11589f;
        i iVar = bVar2 == null ? null : (i) bVar2.o();
        this.f8330k = iVar;
        if (iVar != null) {
            this.f8321b = new Matrix();
            this.f8322c = new Matrix();
            this.f8323d = new Matrix();
            this.f8324e = new float[9];
        } else {
            this.f8321b = null;
            this.f8322c = null;
            this.f8323d = null;
            this.f8324e = null;
        }
        g4.b bVar3 = dVar.f11590g;
        this.f8331l = bVar3 == null ? null : (i) bVar3.o();
        g4.a aVar2 = dVar.f11588e;
        if (aVar2 != null) {
            this.f8329j = aVar2.o();
        }
        g4.b bVar4 = dVar.f11591h;
        if (bVar4 != null) {
            this.f8332m = bVar4.o();
        } else {
            this.f8332m = null;
        }
        g4.b bVar5 = dVar.f11592i;
        if (bVar5 != null) {
            this.f8333n = bVar5.o();
        } else {
            this.f8333n = null;
        }
    }

    public final void a(i4.b bVar) {
        bVar.g(this.f8329j);
        bVar.g(this.f8332m);
        bVar.g(this.f8333n);
        bVar.g(this.f8325f);
        bVar.g(this.f8326g);
        bVar.g(this.f8327h);
        bVar.g(this.f8328i);
        bVar.g(this.f8330k);
        bVar.g(this.f8331l);
    }

    public final void b(a aVar) {
        e eVar = this.f8329j;
        if (eVar != null) {
            eVar.a(aVar);
        }
        e eVar2 = this.f8332m;
        if (eVar2 != null) {
            eVar2.a(aVar);
        }
        e eVar3 = this.f8333n;
        if (eVar3 != null) {
            eVar3.a(aVar);
        }
        e eVar4 = this.f8325f;
        if (eVar4 != null) {
            eVar4.a(aVar);
        }
        e eVar5 = this.f8326g;
        if (eVar5 != null) {
            eVar5.a(aVar);
        }
        e eVar6 = this.f8327h;
        if (eVar6 != null) {
            eVar6.a(aVar);
        }
        e eVar7 = this.f8328i;
        if (eVar7 != null) {
            eVar7.a(aVar);
        }
        i iVar = this.f8330k;
        if (iVar != null) {
            iVar.a(aVar);
        }
        i iVar2 = this.f8331l;
        if (iVar2 != null) {
            iVar2.a(aVar);
        }
    }

    public final boolean c(fe.g gVar, Object obj) {
        if (obj == a0.f27f) {
            e eVar = this.f8325f;
            if (eVar == null) {
                this.f8325f = new t(gVar, new PointF());
                return true;
            }
            eVar.k(gVar);
            return true;
        }
        if (obj == a0.f28g) {
            e eVar2 = this.f8326g;
            if (eVar2 == null) {
                this.f8326g = new t(gVar, new PointF());
                return true;
            }
            eVar2.k(gVar);
            return true;
        }
        if (obj == a0.f29h) {
            e eVar3 = this.f8326g;
            if (eVar3 instanceof p) {
                p pVar = (p) eVar3;
                fe.g gVar2 = pVar.f8315m;
                if (gVar2 != null) {
                    gVar2.f11186i = null;
                }
                pVar.f8315m = gVar;
                if (gVar == null) {
                    return true;
                }
                gVar.f11186i = pVar;
                return true;
            }
        }
        if (obj == a0.f30i) {
            e eVar4 = this.f8326g;
            if (eVar4 instanceof p) {
                p pVar2 = (p) eVar4;
                fe.g gVar3 = pVar2.f8316n;
                if (gVar3 != null) {
                    gVar3.f11186i = null;
                }
                pVar2.f8316n = gVar;
                if (gVar == null) {
                    return true;
                }
                gVar.f11186i = pVar2;
                return true;
            }
        }
        if (obj == a0.f36o) {
            e eVar5 = this.f8327h;
            if (eVar5 == null) {
                this.f8327h = new t(gVar, new n4.c());
                return true;
            }
            eVar5.k(gVar);
            return true;
        }
        if (obj == a0.f37p) {
            e eVar6 = this.f8328i;
            if (eVar6 == null) {
                this.f8328i = new t(gVar, Float.valueOf(0.0f));
                return true;
            }
            eVar6.k(gVar);
            return true;
        }
        if (obj == a0.f24c) {
            e eVar7 = this.f8329j;
            if (eVar7 == null) {
                this.f8329j = new t(gVar, 100);
                return true;
            }
            eVar7.k(gVar);
            return true;
        }
        if (obj == a0.C) {
            e eVar8 = this.f8332m;
            if (eVar8 == null) {
                this.f8332m = new t(gVar, Float.valueOf(100.0f));
                return true;
            }
            eVar8.k(gVar);
            return true;
        }
        if (obj == a0.D) {
            e eVar9 = this.f8333n;
            if (eVar9 == null) {
                this.f8333n = new t(gVar, Float.valueOf(100.0f));
                return true;
            }
            eVar9.k(gVar);
            return true;
        }
        if (obj == a0.f38q) {
            if (this.f8330k == null) {
                this.f8330k = new i(Collections.singletonList(new n4.a(Float.valueOf(0.0f))));
            }
            this.f8330k.k(gVar);
            return true;
        }
        if (obj != a0.f39r) {
            return false;
        }
        if (this.f8331l == null) {
            this.f8331l = new i(Collections.singletonList(new n4.a(Float.valueOf(0.0f))));
        }
        this.f8331l.k(gVar);
        return true;
    }

    public final Matrix d() {
        float[] fArr;
        PointF pointF;
        Matrix matrix = this.f8320a;
        matrix.reset();
        e eVar = this.f8326g;
        if (eVar != null && (pointF = (PointF) eVar.f()) != null) {
            float f10 = pointF.x;
            if (f10 != 0.0f || pointF.y != 0.0f) {
                matrix.preTranslate(f10, pointF.y);
            }
        }
        e eVar2 = this.f8328i;
        if (eVar2 != null) {
            float fFloatValue = eVar2 instanceof t ? ((Float) eVar2.f()).floatValue() : ((i) eVar2).l();
            if (fFloatValue != 0.0f) {
                matrix.preRotate(fFloatValue);
            }
        }
        i iVar = this.f8330k;
        if (iVar != null) {
            i iVar2 = this.f8331l;
            float fCos = iVar2 == null ? 0.0f : (float) Math.cos(Math.toRadians((-iVar2.l()) + 90.0f));
            i iVar3 = this.f8331l;
            float fSin = iVar3 == null ? 1.0f : (float) Math.sin(Math.toRadians((-iVar3.l()) + 90.0f));
            float fTan = (float) Math.tan(Math.toRadians(iVar.l()));
            int i6 = 0;
            while (true) {
                fArr = this.f8324e;
                if (i6 >= 9) {
                    break;
                }
                fArr[i6] = 0.0f;
                i6++;
            }
            fArr[0] = fCos;
            fArr[1] = fSin;
            float f11 = -fSin;
            fArr[3] = f11;
            fArr[4] = fCos;
            fArr[8] = 1.0f;
            Matrix matrix2 = this.f8321b;
            matrix2.setValues(fArr);
            for (int i10 = 0; i10 < 9; i10++) {
                fArr[i10] = 0.0f;
            }
            fArr[0] = 1.0f;
            fArr[3] = fTan;
            fArr[4] = 1.0f;
            fArr[8] = 1.0f;
            Matrix matrix3 = this.f8322c;
            matrix3.setValues(fArr);
            for (int i11 = 0; i11 < 9; i11++) {
                fArr[i11] = 0.0f;
            }
            fArr[0] = fCos;
            fArr[1] = f11;
            fArr[3] = fSin;
            fArr[4] = fCos;
            fArr[8] = 1.0f;
            Matrix matrix4 = this.f8323d;
            matrix4.setValues(fArr);
            matrix3.preConcat(matrix2);
            matrix4.preConcat(matrix3);
            matrix.preConcat(matrix4);
        }
        e eVar3 = this.f8327h;
        if (eVar3 != null) {
            n4.c cVar = (n4.c) eVar3.f();
            float f12 = cVar.f18054a;
            if (f12 != 1.0f || cVar.f18055b != 1.0f) {
                matrix.preScale(f12, cVar.f18055b);
            }
        }
        e eVar4 = this.f8325f;
        if (eVar4 != null) {
            PointF pointF2 = (PointF) eVar4.f();
            float f13 = pointF2.x;
            if (f13 != 0.0f || pointF2.y != 0.0f) {
                matrix.preTranslate(-f13, -pointF2.y);
            }
        }
        return matrix;
    }

    public final Matrix e(float f10) {
        e eVar = this.f8326g;
        PointF pointF = eVar == null ? null : (PointF) eVar.f();
        e eVar2 = this.f8327h;
        n4.c cVar = eVar2 == null ? null : (n4.c) eVar2.f();
        Matrix matrix = this.f8320a;
        matrix.reset();
        if (pointF != null) {
            matrix.preTranslate(pointF.x * f10, pointF.y * f10);
        }
        if (cVar != null) {
            double d3 = f10;
            matrix.preScale((float) Math.pow(cVar.f18054a, d3), (float) Math.pow(cVar.f18055b, d3));
        }
        e eVar3 = this.f8328i;
        if (eVar3 != null) {
            float fFloatValue = ((Float) eVar3.f()).floatValue();
            e eVar4 = this.f8325f;
            PointF pointF2 = eVar4 != null ? (PointF) eVar4.f() : null;
            matrix.preRotate(fFloatValue * f10, pointF2 == null ? 0.0f : pointF2.x, pointF2 != null ? pointF2.y : 0.0f);
        }
        return matrix;
    }
}

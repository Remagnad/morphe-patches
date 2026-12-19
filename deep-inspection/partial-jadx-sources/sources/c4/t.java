package c4;

import a4.a0;
import a4.x;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Matrix;
import android.graphics.Paint;

/* JADX INFO: loaded from: classes.dex */
public final class t extends b {

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final i4.b f4094r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final String f4095s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final boolean f4096t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final d4.e f4097u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public d4.t f4098v;

    /* JADX WARN: Illegal instructions before constructor call */
    public t(x xVar, i4.b bVar, h4.o oVar) {
        Paint.Join join;
        Paint.Join join2;
        int i6 = oVar.f12725g;
        if (i6 == 0) {
            throw null;
        }
        int i10 = i6 - 1;
        Paint.Cap cap = i10 != 0 ? i10 != 1 ? Paint.Cap.SQUARE : Paint.Cap.ROUND : Paint.Cap.BUTT;
        int i11 = oVar.f12726h;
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
                super(xVar, bVar, cap, join2, oVar.f12727i, oVar.f12723e, oVar.f12724f, oVar.f12721c, oVar.f12720b);
                this.f4094r = bVar;
                this.f4095s = oVar.f12719a;
                this.f4096t = oVar.f12728j;
                d4.e eVarO = oVar.f12722d.o();
                this.f4097u = eVarO;
                eVarO.a(this);
                bVar.g(eVarO);
            }
            join = Paint.Join.ROUND;
        }
        join2 = join;
        super(xVar, bVar, cap, join2, oVar.f12727i, oVar.f12723e, oVar.f12724f, oVar.f12721c, oVar.f12720b);
        this.f4094r = bVar;
        this.f4095s = oVar.f12719a;
        this.f4096t = oVar.f12728j;
        d4.e eVarO2 = oVar.f12722d.o();
        this.f4097u = eVarO2;
        eVarO2.a(this);
        bVar.g(eVarO2);
    }

    @Override // c4.b, f4.f
    public final void e(fe.g gVar, Object obj) {
        super.e(gVar, obj);
        Integer num = a0.f23b;
        d4.e eVar = this.f4097u;
        if (obj == num) {
            eVar.k(gVar);
            return;
        }
        if (obj == a0.K) {
            d4.t tVar = this.f4098v;
            i4.b bVar = this.f4094r;
            if (tVar != null) {
                bVar.p(tVar);
            }
            if (gVar == null) {
                this.f4098v = null;
                return;
            }
            d4.t tVar2 = new d4.t(gVar, null);
            this.f4098v = tVar2;
            tVar2.a(this);
            bVar.g(eVar);
        }
    }

    @Override // c4.d
    public final String getName() {
        return this.f4095s;
    }

    @Override // c4.b, c4.f
    public final void h(Canvas canvas, Matrix matrix, int i6) {
        if (this.f4096t) {
            return;
        }
        d4.f fVar = (d4.f) this.f4097u;
        int iL = fVar.l(fVar.b(), fVar.d());
        b4.a aVar = this.f3973i;
        aVar.setColor(iL);
        d4.t tVar = this.f4098v;
        if (tVar != null) {
            aVar.setColorFilter((ColorFilter) tVar.f());
        }
        super.h(canvas, matrix, i6);
    }
}

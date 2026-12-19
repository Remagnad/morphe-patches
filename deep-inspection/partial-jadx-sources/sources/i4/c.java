package i4;

import a4.a0;
import a4.x;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.RectF;
import androidx.appcompat.widget.b3;
import d4.t;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class c extends b {
    public d4.e C;
    public final ArrayList D;
    public final RectF E;
    public final RectF F;
    public final Paint G;
    public boolean H;

    public c(x xVar, f fVar, List list, a4.j jVar) {
        int i6;
        b bVar;
        b cVar;
        super(xVar, fVar);
        this.D = new ArrayList();
        this.E = new RectF();
        this.F = new RectF();
        this.G = new Paint();
        this.H = true;
        g4.b bVar2 = fVar.f14051s;
        if (bVar2 != null) {
            d4.e eVarO = bVar2.o();
            this.C = eVarO;
            g(eVarO);
            this.C.a(this);
        } else {
            this.C = null;
        }
        androidx.collection.d dVar = new androidx.collection.d(jVar.f92i.size());
        int size = list.size() - 1;
        b bVar3 = null;
        while (true) {
            if (size < 0) {
                break;
            }
            f fVar2 = (f) list.get(size);
            int iG = b3.g(fVar2.f14037e);
            if (iG == 0) {
                cVar = new c(xVar, fVar2, (List) jVar.f86c.get(fVar2.f14039g), jVar);
            } else if (iG == 1) {
                cVar = new d(xVar, fVar2, 1);
            } else if (iG == 2) {
                cVar = new d(xVar, fVar2, 0);
            } else if (iG == 3) {
                cVar = new g(xVar, fVar2);
            } else if (iG == 4) {
                cVar = new h(xVar, fVar2, this);
            } else if (iG != 5) {
                m4.b.b("Unknown layer type ".concat(e.y(fVar2.f14037e)));
                cVar = null;
            } else {
                cVar = new j(xVar, fVar2);
            }
            if (cVar != null) {
                dVar.e(cVar, cVar.f14023p.f14036d);
                if (bVar3 != null) {
                    bVar3.f14026s = cVar;
                    bVar3 = null;
                } else {
                    this.D.add(0, cVar);
                    int iG2 = b3.g(fVar2.f14053u);
                    if (iG2 == 1 || iG2 == 2) {
                        bVar3 = cVar;
                    }
                }
            }
            size--;
        }
        for (i6 = 0; i6 < dVar.f(); i6++) {
            if (dVar.f1411e) {
                dVar.c();
            }
            b bVar4 = (b) dVar.d(null, dVar.f1412h[i6]);
            if (bVar4 != null && (bVar = (b) dVar.d(null, bVar4.f14023p.f14038f)) != null) {
                bVar4.f14027t = bVar;
            }
        }
    }

    @Override // i4.b, f4.f
    public final void e(fe.g gVar, Object obj) {
        super.e(gVar, obj);
        if (obj == a0.E) {
            if (gVar == null) {
                d4.e eVar = this.C;
                if (eVar != null) {
                    eVar.k(null);
                    return;
                }
                return;
            }
            t tVar = new t(gVar, null);
            this.C = tVar;
            tVar.a(this);
            g(this.C);
        }
    }

    @Override // i4.b, c4.f
    public final void f(RectF rectF, Matrix matrix, boolean z2) {
        super.f(rectF, matrix, z2);
        ArrayList arrayList = this.D;
        for (int size = arrayList.size() - 1; size >= 0; size--) {
            RectF rectF2 = this.E;
            rectF2.set(0.0f, 0.0f, 0.0f, 0.0f);
            ((b) arrayList.get(size)).f(rectF2, this.f14021n, true);
            rectF.union(rectF2);
        }
    }

    @Override // i4.b
    public final void k(Canvas canvas, Matrix matrix, int i6) {
        RectF rectF = this.F;
        f fVar = this.f14023p;
        rectF.set(0.0f, 0.0f, fVar.f14047o, fVar.f14048p);
        matrix.mapRect(rectF);
        boolean z2 = this.f14022o.w;
        ArrayList arrayList = this.D;
        boolean z3 = z2 && arrayList.size() > 1 && i6 != 255;
        if (z3) {
            Paint paint = this.G;
            paint.setAlpha(i6);
            m4.f fVar2 = m4.g.f17430a;
            canvas.saveLayer(rectF, paint);
            k9.a.w();
        } else {
            canvas.save();
        }
        if (z3) {
            i6 = 255;
        }
        for (int size = arrayList.size() - 1; size >= 0; size--) {
            if (((!this.H && "__container".equals(fVar.f14035c)) || rectF.isEmpty()) ? true : canvas.clipRect(rectF)) {
                ((b) arrayList.get(size)).h(canvas, matrix, i6);
            }
        }
        canvas.restore();
        k9.a.w();
    }

    @Override // i4.b
    public final void q(f4.e eVar, int i6, ArrayList arrayList, f4.e eVar2) {
        int i10 = 0;
        while (true) {
            ArrayList arrayList2 = this.D;
            if (i10 >= arrayList2.size()) {
                return;
            }
            ((b) arrayList2.get(i10)).d(eVar, i6, arrayList, eVar2);
            i10++;
        }
    }

    @Override // i4.b
    public final void r(boolean z2) {
        super.r(z2);
        Iterator it = this.D.iterator();
        while (it.hasNext()) {
            ((b) it.next()).r(z2);
        }
    }

    @Override // i4.b
    public final void s(float f10) {
        super.s(f10);
        d4.e eVar = this.C;
        f fVar = this.f14023p;
        if (eVar != null) {
            a4.j jVar = this.f14022o.f133e;
            f10 = ((((Float) eVar.f()).floatValue() * fVar.f14034b.f96m) - fVar.f14034b.f94k) / ((jVar.f95l - jVar.f94k) + 0.01f);
        }
        if (this.C == null) {
            a4.j jVar2 = fVar.f14034b;
            f10 -= fVar.f14046n / (jVar2.f95l - jVar2.f94k);
        }
        if (fVar.f14045m != 0.0f && !"__container".equals(fVar.f14035c)) {
            f10 /= fVar.f14045m;
        }
        ArrayList arrayList = this.D;
        int size = arrayList.size();
        while (true) {
            size--;
            if (size < 0) {
                return;
            } else {
                ((b) arrayList.get(size)).s(f10);
            }
        }
    }
}

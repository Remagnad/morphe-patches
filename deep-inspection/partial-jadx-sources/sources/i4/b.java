package i4;

import a4.e0;
import a4.x;
import android.graphics.BlurMaskFilter;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.RectF;
import androidx.appcompat.widget.b3;
import com.android.systemui.surfaceeffects.turbulencenoise.TurbulenceNoiseAnimationConfig;
import com.samsung.android.sdk.cover.ScoverState;
import d4.s;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public abstract class b implements c4.f, d4.a, f4.f {
    public float A;
    public BlurMaskFilter B;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Path f14008a = new Path();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Matrix f14009b = new Matrix();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Matrix f14010c = new Matrix();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final b4.a f14011d = new b4.a(1);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final b4.a f14012e = new b4.a(PorterDuff.Mode.DST_IN, 0);

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final b4.a f14013f = new b4.a(PorterDuff.Mode.DST_OUT, 0);

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final b4.a f14014g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final b4.a f14015h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final RectF f14016i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final RectF f14017j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final RectF f14018k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final RectF f14019l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final RectF f14020m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final Matrix f14021n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final x f14022o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final f f14023p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final fe.g f14024q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public d4.i f14025r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public b f14026s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public b f14027t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public List f14028u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final ArrayList f14029v;
    public final s w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public boolean f14030x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public boolean f14031y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public b4.a f14032z;

    public b(x xVar, f fVar) {
        b4.a aVar = new b4.a(1);
        this.f14014g = aVar;
        this.f14015h = new b4.a(PorterDuff.Mode.CLEAR);
        this.f14016i = new RectF();
        this.f14017j = new RectF();
        this.f14018k = new RectF();
        this.f14019l = new RectF();
        this.f14020m = new RectF();
        this.f14021n = new Matrix();
        this.f14029v = new ArrayList();
        this.f14030x = true;
        this.A = 0.0f;
        this.f14022o = xVar;
        this.f14023p = fVar;
        com.honeyspace.ui.common.parser.a.m(new StringBuilder(), fVar.f14035c, "#draw");
        if (fVar.f14053u == 3) {
            aVar.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.DST_OUT));
        } else {
            aVar.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.DST_IN));
        }
        g4.d dVar = fVar.f14041i;
        dVar.getClass();
        s sVar = new s(dVar);
        this.w = sVar;
        sVar.b(this);
        List list = fVar.f14040h;
        if (list != null && !list.isEmpty()) {
            fe.g gVar = new fe.g(list);
            this.f14024q = gVar;
            Iterator it = ((List) gVar.f11185h).iterator();
            while (it.hasNext()) {
                ((d4.e) it.next()).a(this);
            }
            for (d4.e eVar : (List) this.f14024q.f11186i) {
                g(eVar);
                eVar.a(this);
            }
        }
        f fVar2 = this.f14023p;
        if (fVar2.f14052t.isEmpty()) {
            if (true != this.f14030x) {
                this.f14030x = true;
                this.f14022o.invalidateSelf();
                return;
            }
            return;
        }
        d4.i iVar = new d4.i(fVar2.f14052t);
        this.f14025r = iVar;
        iVar.f8285b = true;
        iVar.a(new d4.a() { // from class: i4.a
            @Override // d4.a
            public final void a() {
                b bVar = this.f14007a;
                boolean z2 = bVar.f14025r.l() == 1.0f;
                if (z2 != bVar.f14030x) {
                    bVar.f14030x = z2;
                    bVar.f14022o.invalidateSelf();
                }
            }
        });
        boolean z2 = ((Float) this.f14025r.f()).floatValue() == 1.0f;
        if (z2 != this.f14030x) {
            this.f14030x = z2;
            this.f14022o.invalidateSelf();
        }
        g(this.f14025r);
    }

    @Override // d4.a
    public final void a() {
        this.f14022o.invalidateSelf();
    }

    @Override // c4.d
    public final void c(List list, List list2) {
    }

    @Override // f4.f
    public final void d(f4.e eVar, int i6, ArrayList arrayList, f4.e eVar2) {
        b bVar = this.f14026s;
        f fVar = this.f14023p;
        if (bVar != null) {
            String str = bVar.f14023p.f14035c;
            eVar2.getClass();
            f4.e eVar3 = new f4.e(eVar2);
            eVar3.f10327a.add(str);
            if (eVar.a(i6, this.f14026s.f14023p.f14035c)) {
                b bVar2 = this.f14026s;
                f4.e eVar4 = new f4.e(eVar3);
                eVar4.f10328b = bVar2;
                arrayList.add(eVar4);
            }
            if (eVar.d(i6, fVar.f14035c)) {
                this.f14026s.q(eVar, eVar.b(i6, this.f14026s.f14023p.f14035c) + i6, arrayList, eVar3);
            }
        }
        if (eVar.c(i6, fVar.f14035c)) {
            String str2 = fVar.f14035c;
            if (!"__container".equals(str2)) {
                eVar2.getClass();
                f4.e eVar5 = new f4.e(eVar2);
                eVar5.f10327a.add(str2);
                if (eVar.a(i6, str2)) {
                    f4.e eVar6 = new f4.e(eVar5);
                    eVar6.f10328b = this;
                    arrayList.add(eVar6);
                }
                eVar2 = eVar5;
            }
            if (eVar.d(i6, str2)) {
                q(eVar, eVar.b(i6, str2) + i6, arrayList, eVar2);
            }
        }
    }

    @Override // f4.f
    public void e(fe.g gVar, Object obj) {
        this.w.c(gVar, obj);
    }

    @Override // c4.f
    public void f(RectF rectF, Matrix matrix, boolean z2) {
        this.f14016i.set(0.0f, 0.0f, 0.0f, 0.0f);
        i();
        Matrix matrix2 = this.f14021n;
        matrix2.set(matrix);
        if (z2) {
            List list = this.f14028u;
            if (list != null) {
                int size = list.size();
                while (true) {
                    size--;
                    if (size < 0) {
                        break;
                    } else {
                        matrix2.preConcat(((b) this.f14028u.get(size)).w.d());
                    }
                }
            } else {
                b bVar = this.f14027t;
                if (bVar != null) {
                    matrix2.preConcat(bVar.w.d());
                }
            }
        }
        matrix2.preConcat(this.w.d());
    }

    public final void g(d4.e eVar) {
        if (eVar == null) {
            return;
        }
        this.f14029v.add(eVar);
    }

    @Override // c4.d
    public final String getName() {
        return this.f14023p.f14035c;
    }

    /* JADX WARN: Code duplicated, block: B:55:0x010f  */
    /* JADX WARN: Code duplicated, block: B:56:0x0113  */
    @Override // c4.f
    public final void h(Canvas canvas, Matrix matrix, int i6) {
        float f10;
        RectF rectF;
        b4.a aVar;
        char c3;
        boolean z2;
        if (this.f14030x) {
            f fVar = this.f14023p;
            if (!fVar.f14054v) {
                i();
                Matrix matrix2 = this.f14009b;
                matrix2.reset();
                matrix2.set(matrix);
                int i10 = 1;
                for (int size = this.f14028u.size() - 1; size >= 0; size--) {
                    matrix2.preConcat(((b) this.f14028u.get(size)).w.d());
                }
                k9.a.w();
                s sVar = this.w;
                d4.e eVar = sVar.f8329j;
                int iIntValue = (int) ((((i6 / 255.0f) * (eVar == null ? 100 : ((Integer) eVar.f()).intValue())) / 100.0f) * 255.0f);
                if (!(this.f14026s != null) && !n()) {
                    matrix2.preConcat(sVar.d());
                    k(canvas, matrix2, iIntValue);
                    k9.a.w();
                    k9.a.w();
                    o();
                    return;
                }
                RectF rectF2 = this.f14016i;
                f(rectF2, matrix2, false);
                int i11 = 3;
                if ((this.f14026s != null) && fVar.f14053u != 3) {
                    RectF rectF3 = this.f14019l;
                    rectF3.set(0.0f, 0.0f, 0.0f, 0.0f);
                    this.f14026s.f(rectF3, matrix, true);
                    if (!rectF2.intersect(rectF3)) {
                        rectF2.set(0.0f, 0.0f, 0.0f, 0.0f);
                    }
                }
                matrix2.preConcat(sVar.d());
                RectF rectF4 = this.f14018k;
                rectF4.set(0.0f, 0.0f, 0.0f, 0.0f);
                boolean zN = n();
                Path path = this.f14008a;
                fe.g gVar = this.f14024q;
                int i12 = 2;
                if (zN) {
                    int size2 = ((List) gVar.f11187j).size();
                    int i13 = 0;
                    while (true) {
                        if (i13 < size2) {
                            h4.f fVar2 = (h4.f) ((List) gVar.f11187j).get(i13);
                            Path path2 = (Path) ((d4.e) ((List) gVar.f11185h).get(i13)).f();
                            if (path2 != null) {
                                path.set(path2);
                                path.transform(matrix2);
                                int iG = b3.g(fVar2.f12679a);
                                if (iG != 0) {
                                    if (iG != i10) {
                                        if (iG != i12) {
                                            if (iG == i11) {
                                            }
                                            rectF = this.f14020m;
                                            path.computeBounds(rectF, false);
                                            if (i13 == 0) {
                                                rectF4.set(rectF);
                                            } else {
                                                rectF4.set(Math.min(rectF4.left, rectF.left), Math.min(rectF4.top, rectF.top), Math.max(rectF4.right, rectF.right), Math.max(rectF4.bottom, rectF.bottom));
                                            }
                                        }
                                    }
                                }
                                if (fVar2.f12682d) {
                                }
                                rectF = this.f14020m;
                                path.computeBounds(rectF, false);
                                if (i13 == 0) {
                                    rectF4.set(rectF);
                                } else {
                                    rectF4.set(Math.min(rectF4.left, rectF.left), Math.min(rectF4.top, rectF.top), Math.max(rectF4.right, rectF.right), Math.max(rectF4.bottom, rectF.bottom));
                                }
                            }
                            i13++;
                            i10 = 1;
                            i11 = 3;
                            i12 = 2;
                        } else if (!rectF2.intersect(rectF4)) {
                            f10 = 0.0f;
                            rectF2.set(0.0f, 0.0f, 0.0f, 0.0f);
                            break;
                        }
                        f10 = 0.0f;
                        break;
                    }
                } else {
                    f10 = 0.0f;
                }
                RectF rectF5 = this.f14017j;
                rectF5.set(f10, f10, canvas.getWidth(), canvas.getHeight());
                Matrix matrix3 = this.f14010c;
                canvas.getMatrix(matrix3);
                if (!matrix3.isIdentity()) {
                    matrix3.invert(matrix3);
                    matrix3.mapRect(rectF5);
                }
                if (!rectF2.intersect(rectF5)) {
                    rectF2.set(f10, f10, f10, f10);
                }
                k9.a.w();
                if (rectF2.width() >= 1.0f && rectF2.height() >= 1.0f) {
                    b4.a aVar2 = this.f14011d;
                    aVar2.setAlpha(ScoverState.TYPE_NFC_SMART_COVER);
                    m4.f fVar3 = m4.g.f17430a;
                    canvas.saveLayer(rectF2, aVar2);
                    k9.a.w();
                    k9.a.w();
                    j(canvas);
                    k(canvas, matrix2, iIntValue);
                    k9.a.w();
                    if (n()) {
                        b4.a aVar3 = this.f14012e;
                        canvas.saveLayer(rectF2, aVar3);
                        k9.a.w();
                        k9.a.w();
                        for (int i14 = 0; i14 < ((List) gVar.f11187j).size(); i14++) {
                            h4.f fVar4 = (h4.f) ((List) gVar.f11187j).get(i14);
                            d4.e eVar2 = (d4.e) ((List) gVar.f11185h).get(i14);
                            d4.e eVar3 = (d4.e) ((List) gVar.f11186i).get(i14);
                            int iG2 = b3.g(fVar4.f12679a);
                            b4.a aVar4 = this.f14013f;
                            boolean z3 = fVar4.f12682d;
                            if (iG2 == 0) {
                                c3 = 255;
                                if (z3) {
                                    m4.f fVar5 = m4.g.f17430a;
                                    canvas.saveLayer(rectF2, aVar2);
                                    k9.a.w();
                                    canvas.drawRect(rectF2, aVar2);
                                    path.set((Path) eVar2.f());
                                    path.transform(matrix2);
                                    aVar2.setAlpha((int) (((Integer) eVar3.f()).intValue() * 2.55f));
                                    canvas.drawPath(path, aVar4);
                                    canvas.restore();
                                } else {
                                    path.set((Path) eVar2.f());
                                    path.transform(matrix2);
                                    aVar2.setAlpha((int) (((Integer) eVar3.f()).intValue() * 2.55f));
                                    canvas.drawPath(path, aVar2);
                                }
                            } else if (iG2 != 1) {
                                if (iG2 != 2) {
                                    if (iG2 == 3) {
                                        if (((List) gVar.f11185h).isEmpty()) {
                                            z2 = false;
                                            break;
                                        }
                                        int i15 = 0;
                                        while (true) {
                                            if (i15 >= ((List) gVar.f11187j).size()) {
                                                z2 = true;
                                                break;
                                            } else {
                                                if (((h4.f) ((List) gVar.f11187j).get(i15)).f12679a != 4) {
                                                    z2 = false;
                                                    break;
                                                }
                                                i15++;
                                            }
                                        }
                                        if (z2) {
                                            aVar2.setAlpha(ScoverState.TYPE_NFC_SMART_COVER);
                                            canvas.drawRect(rectF2, aVar2);
                                        }
                                    }
                                } else if (z3) {
                                    m4.f fVar6 = m4.g.f17430a;
                                    canvas.saveLayer(rectF2, aVar3);
                                    k9.a.w();
                                    canvas.drawRect(rectF2, aVar2);
                                    aVar4.setAlpha((int) (((Integer) eVar3.f()).intValue() * 2.55f));
                                    path.set((Path) eVar2.f());
                                    path.transform(matrix2);
                                    canvas.drawPath(path, aVar4);
                                    canvas.restore();
                                } else {
                                    m4.f fVar7 = m4.g.f17430a;
                                    canvas.saveLayer(rectF2, aVar3);
                                    k9.a.w();
                                    path.set((Path) eVar2.f());
                                    path.transform(matrix2);
                                    aVar2.setAlpha((int) (((Integer) eVar3.f()).intValue() * 2.55f));
                                    canvas.drawPath(path, aVar2);
                                    canvas.restore();
                                }
                                c3 = 255;
                            } else {
                                if (i14 == 0) {
                                    aVar2.setColor(TurbulenceNoiseAnimationConfig.DEFAULT_BACKGROUND_COLOR);
                                    c3 = 255;
                                    aVar2.setAlpha(ScoverState.TYPE_NFC_SMART_COVER);
                                    canvas.drawRect(rectF2, aVar2);
                                } else {
                                    c3 = 255;
                                }
                                if (z3) {
                                    m4.f fVar8 = m4.g.f17430a;
                                    canvas.saveLayer(rectF2, aVar4);
                                    k9.a.w();
                                    canvas.drawRect(rectF2, aVar2);
                                    aVar4.setAlpha((int) (((Integer) eVar3.f()).intValue() * 2.55f));
                                    path.set((Path) eVar2.f());
                                    path.transform(matrix2);
                                    canvas.drawPath(path, aVar4);
                                    canvas.restore();
                                } else {
                                    path.set((Path) eVar2.f());
                                    path.transform(matrix2);
                                    canvas.drawPath(path, aVar4);
                                }
                            }
                        }
                        canvas.restore();
                        k9.a.w();
                    }
                    if (this.f14026s != null) {
                        canvas.saveLayer(rectF2, this.f14014g);
                        k9.a.w();
                        k9.a.w();
                        j(canvas);
                        this.f14026s.h(canvas, matrix, iIntValue);
                        canvas.restore();
                        k9.a.w();
                        k9.a.w();
                    }
                    canvas.restore();
                    k9.a.w();
                }
                if (this.f14031y && (aVar = this.f14032z) != null) {
                    aVar.setStyle(Paint.Style.STROKE);
                    this.f14032z.setColor(-251901);
                    this.f14032z.setStrokeWidth(4.0f);
                    canvas.drawRect(rectF2, this.f14032z);
                    this.f14032z.setStyle(Paint.Style.FILL);
                    this.f14032z.setColor(1357638635);
                    canvas.drawRect(rectF2, this.f14032z);
                }
                k9.a.w();
                o();
                return;
            }
        }
        k9.a.w();
    }

    public final void i() {
        if (this.f14028u != null) {
            return;
        }
        if (this.f14027t == null) {
            this.f14028u = Collections.emptyList();
            return;
        }
        this.f14028u = new ArrayList();
        for (b bVar = this.f14027t; bVar != null; bVar = bVar.f14027t) {
            this.f14028u.add(bVar);
        }
    }

    public final void j(Canvas canvas) {
        RectF rectF = this.f14016i;
        canvas.drawRect(rectF.left - 1.0f, rectF.top - 1.0f, rectF.right + 1.0f, rectF.bottom + 1.0f, this.f14015h);
        k9.a.w();
    }

    public abstract void k(Canvas canvas, Matrix matrix, int i6);

    public j4.c l() {
        return this.f14023p.w;
    }

    public w8.h m() {
        return this.f14023p.f14055x;
    }

    public final boolean n() {
        fe.g gVar = this.f14024q;
        return (gVar == null || ((List) gVar.f11185h).isEmpty()) ? false : true;
    }

    public final void o() {
        e0 e0Var = this.f14022o.f133e.f84a;
        String str = this.f14023p.f14035c;
        if (e0Var.f58a) {
            HashMap map = e0Var.f60c;
            m4.d dVar = (m4.d) map.get(str);
            if (dVar == null) {
                dVar = new m4.d();
                map.put(str, dVar);
            }
            int i6 = dVar.f17427a + 1;
            dVar.f17427a = i6;
            if (i6 == Integer.MAX_VALUE) {
                dVar.f17427a = i6 / 2;
            }
            if (str.equals("__container")) {
                Iterator it = e0Var.f59b.iterator();
                if (it.hasNext()) {
                    android.support.v4.media.e.w(it.next());
                    throw null;
                }
            }
        }
    }

    public final void p(d4.e eVar) {
        this.f14029v.remove(eVar);
    }

    public void q(f4.e eVar, int i6, ArrayList arrayList, f4.e eVar2) {
    }

    public void r(boolean z2) {
        if (z2 && this.f14032z == null) {
            this.f14032z = new b4.a();
        }
        this.f14031y = z2;
    }

    public void s(float f10) {
        s sVar = this.w;
        d4.e eVar = sVar.f8329j;
        if (eVar != null) {
            eVar.j(f10);
        }
        d4.e eVar2 = sVar.f8332m;
        if (eVar2 != null) {
            eVar2.j(f10);
        }
        d4.e eVar3 = sVar.f8333n;
        if (eVar3 != null) {
            eVar3.j(f10);
        }
        d4.e eVar4 = sVar.f8325f;
        if (eVar4 != null) {
            eVar4.j(f10);
        }
        d4.e eVar5 = sVar.f8326g;
        if (eVar5 != null) {
            eVar5.j(f10);
        }
        d4.e eVar6 = sVar.f8327h;
        if (eVar6 != null) {
            eVar6.j(f10);
        }
        d4.e eVar7 = sVar.f8328i;
        if (eVar7 != null) {
            eVar7.j(f10);
        }
        d4.i iVar = sVar.f8330k;
        if (iVar != null) {
            iVar.j(f10);
        }
        d4.i iVar2 = sVar.f8331l;
        if (iVar2 != null) {
            iVar2.j(f10);
        }
        fe.g gVar = this.f14024q;
        int i6 = 0;
        if (gVar != null) {
            for (int i10 = 0; i10 < ((List) gVar.f11185h).size(); i10++) {
                ((d4.e) ((List) gVar.f11185h).get(i10)).j(f10);
            }
        }
        d4.i iVar3 = this.f14025r;
        if (iVar3 != null) {
            iVar3.j(f10);
        }
        b bVar = this.f14026s;
        if (bVar != null) {
            bVar.s(f10);
        }
        while (true) {
            ArrayList arrayList = this.f14029v;
            if (i6 >= arrayList.size()) {
                return;
            }
            ((d4.e) arrayList.get(i6)).j(f10);
            i6++;
        }
    }
}

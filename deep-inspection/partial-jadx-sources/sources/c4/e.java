package c4;

import a4.x;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Path;
import android.graphics.RectF;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class e implements f, n, d4.a, f4.f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final b4.a f3983a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final RectF f3984b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Matrix f3985c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Path f3986d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final RectF f3987e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final String f3988f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final boolean f3989g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final List f3990h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final x f3991i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public ArrayList f3992j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final d4.s f3993k;

    public e(x xVar, i4.b bVar, h4.m mVar) {
        g4.d dVar;
        String str = mVar.f12712a;
        boolean z2 = mVar.f12714c;
        List list = mVar.f12713b;
        ArrayList arrayList = new ArrayList(list.size());
        for (int i6 = 0; i6 < list.size(); i6++) {
            d dVarA = ((h4.b) list.get(i6)).a(xVar, bVar);
            if (dVarA != null) {
                arrayList.add(dVarA);
            }
        }
        for (int i10 = 0; i10 < list.size(); i10++) {
            h4.b bVar2 = (h4.b) list.get(i10);
            if (bVar2 instanceof g4.d) {
                dVar = (g4.d) bVar2;
                this(xVar, bVar, str, z2, arrayList, dVar);
            }
        }
        dVar = null;
        this(xVar, bVar, str, z2, arrayList, dVar);
    }

    @Override // d4.a
    public final void a() {
        this.f3991i.invalidateSelf();
    }

    @Override // c4.n
    public final Path b() {
        Matrix matrix = this.f3985c;
        matrix.reset();
        d4.s sVar = this.f3993k;
        if (sVar != null) {
            matrix.set(sVar.d());
        }
        Path path = this.f3986d;
        path.reset();
        if (this.f3989g) {
            return path;
        }
        List list = this.f3990h;
        for (int size = list.size() - 1; size >= 0; size--) {
            d dVar = (d) list.get(size);
            if (dVar instanceof n) {
                path.addPath(((n) dVar).b(), matrix);
            }
        }
        return path;
    }

    @Override // c4.d
    public final void c(List list, List list2) {
        int size = list.size();
        List list3 = this.f3990h;
        ArrayList arrayList = new ArrayList(list3.size() + size);
        arrayList.addAll(list);
        for (int size2 = list3.size() - 1; size2 >= 0; size2--) {
            d dVar = (d) list3.get(size2);
            dVar.c(arrayList, list3.subList(0, size2));
            arrayList.add(dVar);
        }
    }

    @Override // f4.f
    public final void d(f4.e eVar, int i6, ArrayList arrayList, f4.e eVar2) {
        String str = this.f3988f;
        if (!eVar.c(i6, str) && !"__container".equals(str)) {
            return;
        }
        if (!"__container".equals(str)) {
            eVar2.getClass();
            f4.e eVar3 = new f4.e(eVar2);
            eVar3.f10327a.add(str);
            if (eVar.a(i6, str)) {
                f4.e eVar4 = new f4.e(eVar3);
                eVar4.f10328b = this;
                arrayList.add(eVar4);
            }
            eVar2 = eVar3;
        }
        if (!eVar.d(i6, str)) {
            return;
        }
        int iB = eVar.b(i6, str) + i6;
        int i10 = 0;
        while (true) {
            List list = this.f3990h;
            if (i10 >= list.size()) {
                return;
            }
            d dVar = (d) list.get(i10);
            if (dVar instanceof f4.f) {
                ((f4.f) dVar).d(eVar, iB, arrayList, eVar2);
            }
            i10++;
        }
    }

    @Override // f4.f
    public final void e(fe.g gVar, Object obj) {
        d4.s sVar = this.f3993k;
        if (sVar != null) {
            sVar.c(gVar, obj);
        }
    }

    @Override // c4.f
    public final void f(RectF rectF, Matrix matrix, boolean z2) {
        Matrix matrix2 = this.f3985c;
        matrix2.set(matrix);
        d4.s sVar = this.f3993k;
        if (sVar != null) {
            matrix2.preConcat(sVar.d());
        }
        RectF rectF2 = this.f3987e;
        rectF2.set(0.0f, 0.0f, 0.0f, 0.0f);
        List list = this.f3990h;
        int size = list.size();
        while (true) {
            size--;
            if (size < 0) {
                return;
            }
            d dVar = (d) list.get(size);
            if (dVar instanceof f) {
                ((f) dVar).f(rectF2, matrix2, z2);
                rectF.union(rectF2);
            }
        }
    }

    public final List g() {
        if (this.f3992j == null) {
            this.f3992j = new ArrayList();
            int i6 = 0;
            while (true) {
                List list = this.f3990h;
                if (i6 >= list.size()) {
                    break;
                }
                d dVar = (d) list.get(i6);
                if (dVar instanceof n) {
                    this.f3992j.add((n) dVar);
                }
                i6++;
            }
        }
        return this.f3992j;
    }

    @Override // c4.d
    public final String getName() {
        return this.f3988f;
    }

    @Override // c4.f
    public final void h(Canvas canvas, Matrix matrix, int i6) {
        boolean z2;
        if (this.f3989g) {
            return;
        }
        Matrix matrix2 = this.f3985c;
        matrix2.set(matrix);
        d4.s sVar = this.f3993k;
        if (sVar != null) {
            matrix2.preConcat(sVar.d());
            d4.e eVar = sVar.f8329j;
            i6 = (int) (((((eVar == null ? 100 : ((Integer) eVar.f()).intValue()) / 100.0f) * i6) / 255.0f) * 255.0f);
        }
        boolean z3 = this.f3991i.w;
        boolean z9 = false;
        List list = this.f3990h;
        if (z3) {
            int i10 = 0;
            int i11 = 0;
            while (true) {
                if (i10 >= list.size()) {
                    z2 = false;
                    break;
                } else {
                    if ((list.get(i10) instanceof f) && (i11 = i11 + 1) >= 2) {
                        z2 = true;
                        break;
                    }
                    i10++;
                }
            }
            if (z2 && i6 != 255) {
                z9 = true;
            }
        }
        if (z9) {
            RectF rectF = this.f3984b;
            rectF.set(0.0f, 0.0f, 0.0f, 0.0f);
            f(rectF, matrix2, true);
            b4.a aVar = this.f3983a;
            aVar.setAlpha(i6);
            m4.f fVar = m4.g.f17430a;
            canvas.saveLayer(rectF, aVar);
            k9.a.w();
        }
        if (z9) {
            i6 = 255;
        }
        for (int size = list.size() - 1; size >= 0; size--) {
            Object obj = list.get(size);
            if (obj instanceof f) {
                ((f) obj).h(canvas, matrix2, i6);
            }
        }
        if (z9) {
            canvas.restore();
        }
    }

    public e(x xVar, i4.b bVar, String str, boolean z2, ArrayList arrayList, g4.d dVar) {
        this.f3983a = new b4.a();
        this.f3984b = new RectF();
        this.f3985c = new Matrix();
        this.f3986d = new Path();
        this.f3987e = new RectF();
        this.f3988f = str;
        this.f3991i = xVar;
        this.f3989g = z2;
        this.f3990h = arrayList;
        if (dVar != null) {
            d4.s sVar = new d4.s(dVar);
            this.f3993k = sVar;
            sVar.a(bVar);
            sVar.b(this);
        }
        ArrayList arrayList2 = new ArrayList();
        int size = arrayList.size();
        while (true) {
            size--;
            if (size < 0) {
                break;
            }
            d dVar2 = (d) arrayList.get(size);
            if (dVar2 instanceof k) {
                arrayList2.add((k) dVar2);
            }
        }
        int size2 = arrayList2.size();
        while (true) {
            size2--;
            if (size2 < 0) {
                return;
            } else {
                ((k) arrayList2.get(size2)).g(arrayList.listIterator(arrayList.size()));
            }
        }
    }
}

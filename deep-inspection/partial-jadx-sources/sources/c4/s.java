package c4;

import a4.x;
import android.graphics.Path;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class s implements n, d4.a {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f4089b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final x f4090c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final d4.o f4091d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f4092e;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Path f4088a = new Path();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final c f4093f = new c(0);

    public s(x xVar, i4.b bVar, h4.n nVar) {
        nVar.getClass();
        this.f4089b = nVar.f12718d;
        this.f4090c = xVar;
        d4.o oVar = new d4.o((List) nVar.f12717c.f24615h);
        this.f4091d = oVar;
        bVar.g(oVar);
        oVar.a(this);
    }

    @Override // d4.a
    public final void a() {
        this.f4092e = false;
        this.f4090c.invalidateSelf();
    }

    @Override // c4.n
    public final Path b() {
        boolean z2 = this.f4092e;
        Path path = this.f4088a;
        if (z2) {
            return path;
        }
        path.reset();
        if (this.f4089b) {
            this.f4092e = true;
            return path;
        }
        Path path2 = (Path) this.f4091d.f();
        if (path2 == null) {
            return path;
        }
        path.set(path2);
        path.setFillType(Path.FillType.EVEN_ODD);
        this.f4093f.b(path);
        this.f4092e = true;
        return path;
    }

    /* JADX WARN: Code duplicated, block: B:10:0x0028  */
    /* JADX WARN: Code duplicated, block: B:12:0x002c A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:13:0x002e  */
    /* JADX WARN: Code duplicated, block: B:21:0x0038 A[SYNTHETIC] */
    @Override // c4.d
    public final void c(List list, List list2) {
        ArrayList arrayList = null;
        int i6 = 0;
        while (true) {
            ArrayList arrayList2 = (ArrayList) list;
            if (i6 >= arrayList2.size()) {
                this.f4091d.f8310k = arrayList;
                return;
            }
            d dVar = (d) arrayList2.get(i6);
            if (dVar instanceof u) {
                u uVar = (u) dVar;
                if (uVar.f4101c == 1) {
                    this.f4093f.f3982a.add(uVar);
                    uVar.d(this);
                } else if (!(dVar instanceof r)) {
                    if (arrayList == null) {
                        arrayList = new ArrayList();
                    }
                    arrayList.add((r) dVar);
                }
            } else if (!(dVar instanceof r)) {
                if (arrayList == null) {
                    arrayList = new ArrayList();
                }
                arrayList.add((r) dVar);
            }
            i6++;
        }
    }
}

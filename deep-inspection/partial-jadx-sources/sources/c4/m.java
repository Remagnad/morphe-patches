package c4;

import android.graphics.Matrix;
import android.graphics.Path;
import androidx.appcompat.widget.b3;
import java.util.ArrayList;
import java.util.List;
import java.util.ListIterator;

/* JADX INFO: loaded from: classes.dex */
public final class m implements n, k {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Path f4044a = new Path();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Path f4045b = new Path();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Path f4046c = new Path();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final ArrayList f4047d = new ArrayList();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final h4.g f4048e;

    public m(h4.g gVar) {
        gVar.getClass();
        this.f4048e = gVar;
    }

    public final void a(Path.Op op) {
        Matrix matrixD;
        Matrix matrixD2;
        Path path = this.f4045b;
        path.reset();
        Path path2 = this.f4044a;
        path2.reset();
        ArrayList arrayList = this.f4047d;
        for (int size = arrayList.size() - 1; size >= 1; size--) {
            n nVar = (n) arrayList.get(size);
            if (nVar instanceof e) {
                e eVar = (e) nVar;
                ArrayList arrayList2 = (ArrayList) eVar.g();
                for (int size2 = arrayList2.size() - 1; size2 >= 0; size2--) {
                    Path pathB = ((n) arrayList2.get(size2)).b();
                    d4.s sVar = eVar.f3993k;
                    if (sVar != null) {
                        matrixD2 = sVar.d();
                    } else {
                        matrixD2 = eVar.f3985c;
                        matrixD2.reset();
                    }
                    pathB.transform(matrixD2);
                    path.addPath(pathB);
                }
            } else {
                path.addPath(nVar.b());
            }
        }
        int i6 = 0;
        n nVar2 = (n) arrayList.get(0);
        if (nVar2 instanceof e) {
            e eVar2 = (e) nVar2;
            List listG = eVar2.g();
            while (true) {
                ArrayList arrayList3 = (ArrayList) listG;
                if (i6 >= arrayList3.size()) {
                    break;
                }
                Path pathB2 = ((n) arrayList3.get(i6)).b();
                d4.s sVar2 = eVar2.f3993k;
                if (sVar2 != null) {
                    matrixD = sVar2.d();
                } else {
                    matrixD = eVar2.f3985c;
                    matrixD.reset();
                }
                pathB2.transform(matrixD);
                path2.addPath(pathB2);
                i6++;
            }
        } else {
            path2.set(nVar2.b());
        }
        this.f4046c.op(path2, path, op);
    }

    @Override // c4.n
    public final Path b() {
        Path path = this.f4046c;
        path.reset();
        h4.g gVar = this.f4048e;
        if (gVar.f12684b) {
            return path;
        }
        int iG = b3.g(gVar.f12683a);
        if (iG == 0) {
            int i6 = 0;
            while (true) {
                ArrayList arrayList = this.f4047d;
                if (i6 >= arrayList.size()) {
                    break;
                }
                path.addPath(((n) arrayList.get(i6)).b());
                i6++;
            }
        } else if (iG == 1) {
            a(Path.Op.UNION);
        } else if (iG == 2) {
            a(Path.Op.REVERSE_DIFFERENCE);
        } else if (iG == 3) {
            a(Path.Op.INTERSECT);
        } else if (iG == 4) {
            a(Path.Op.XOR);
        }
        return path;
    }

    @Override // c4.d
    public final void c(List list, List list2) {
        int i6 = 0;
        while (true) {
            ArrayList arrayList = this.f4047d;
            if (i6 >= arrayList.size()) {
                return;
            }
            ((n) arrayList.get(i6)).c(list, list2);
            i6++;
        }
    }

    @Override // c4.k
    public final void g(ListIterator listIterator) {
        while (listIterator.hasPrevious() && listIterator.previous() != this) {
        }
        while (listIterator.hasPrevious()) {
            d dVar = (d) listIterator.previous();
            if (dVar instanceof n) {
                this.f4047d.add((n) dVar);
                listIterator.remove();
            }
        }
    }
}

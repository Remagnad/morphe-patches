package pf;

import android.graphics.Point;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final a f20158a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Point f20159b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final List f20160c;

    public l(a aVar, Point point, List list) {
        this.f20158a = aVar;
        this.f20159b = point;
        this.f20160c = list;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof l)) {
            return false;
        }
        l lVar = (l) obj;
        return gi.k.d(this.f20158a, lVar.f20158a) && gi.k.d(this.f20159b, lVar.f20159b) && gi.k.d(this.f20160c, lVar.f20160c);
    }

    public final int hashCode() {
        int iHashCode = this.f20158a.hashCode() * 31;
        Point point = this.f20159b;
        return this.f20160c.hashCode() + ((iHashCode + (point == null ? 0 : point.hashCode())) * 31);
    }

    public final String toString() {
        return "GridData(gridUpdater=" + this.f20158a + ", viewModelGrid=" + this.f20159b + ", viewModelItems=" + this.f20160c + ")";
    }
}

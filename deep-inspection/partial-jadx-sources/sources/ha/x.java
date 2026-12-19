package ha;

import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class x {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final List f13016a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f13017b = false;

    public x(ArrayList arrayList) {
        this.f13016a = arrayList;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof x)) {
            return false;
        }
        x xVar = (x) obj;
        return gi.k.d(this.f13016a, xVar.f13016a) && this.f13017b == xVar.f13017b;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v3, types: [int] */
    /* JADX WARN: Type inference failed for: r1v2, types: [int] */
    /* JADX WARN: Type inference failed for: r1v3 */
    /* JADX WARN: Type inference failed for: r1v4 */
    public final int hashCode() {
        int iHashCode = this.f13016a.hashCode() * 31;
        boolean z2 = this.f13017b;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        return iHashCode + r10;
    }

    public final String toString() {
        return "OverlayAppsSearchResult(searchResultList=" + this.f13016a + ", needSort=" + this.f13017b + ")";
    }
}

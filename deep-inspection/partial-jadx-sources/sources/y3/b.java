package y3;

import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final List f25917a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f25918b;

    public b(List list, boolean z2) {
        this.f25917a = list;
        this.f25918b = z2;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof b)) {
            return false;
        }
        b bVar = (b) obj;
        return gi.k.d(this.f25917a, bVar.f25917a) && this.f25918b == bVar.f25918b;
    }

    public final int hashCode() {
        return Boolean.hashCode(this.f25918b) + (this.f25917a.hashCode() * 31);
    }

    public final String toString() {
        return "ActivityStack{activitiesInProcess=" + this.f25917a + ", isEmpty=" + this.f25918b + '}';
    }
}

package j8;

import java.util.LinkedHashSet;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public final class j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Set f15008a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f15009b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Set f15010c;

    public j(LinkedHashSet linkedHashSet, int i6, LinkedHashSet linkedHashSet2) {
        this.f15008a = linkedHashSet;
        this.f15009b = i6;
        this.f15010c = linkedHashSet2;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof j)) {
            return false;
        }
        j jVar = (j) obj;
        return gi.k.d(this.f15008a, jVar.f15008a) && this.f15009b == jVar.f15009b && gi.k.d(this.f15010c, jVar.f15010c);
    }

    public final int hashCode() {
        return this.f15010c.hashCode() + i4.e.e(this.f15009b, this.f15008a.hashCode() * 31, 31);
    }

    public final String toString() {
        return "ContainersInfo(workspace=" + this.f15008a + ", hotseat=" + this.f15009b + ", applist=" + this.f15010c + ")";
    }
}

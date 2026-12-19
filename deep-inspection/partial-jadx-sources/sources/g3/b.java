package g3;

import gi.k;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f11564a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f11565b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f11566c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final List f11567d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final List f11568e;

    public b(String str, String str2, String str3, List list, List list2) {
        k.m(list, "columnNames");
        k.m(list2, "referenceColumnNames");
        this.f11564a = str;
        this.f11565b = str2;
        this.f11566c = str3;
        this.f11567d = list;
        this.f11568e = list2;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof b)) {
            return false;
        }
        b bVar = (b) obj;
        if (k.d(this.f11564a, bVar.f11564a) && k.d(this.f11565b, bVar.f11565b) && k.d(this.f11566c, bVar.f11566c) && k.d(this.f11567d, bVar.f11567d)) {
            return k.d(this.f11568e, bVar.f11568e);
        }
        return false;
    }

    public final int hashCode() {
        return this.f11568e.hashCode() + com.honeyspace.ui.common.parser.a.d(this.f11567d, i4.e.f(this.f11566c, i4.e.f(this.f11565b, this.f11564a.hashCode() * 31, 31), 31), 31);
    }

    public final String toString() {
        return "ForeignKey{referenceTable='" + this.f11564a + "', onDelete='" + this.f11565b + " +', onUpdate='" + this.f11566c + "', columnNames=" + this.f11567d + ", referenceColumnNames=" + this.f11568e + '}';
    }
}

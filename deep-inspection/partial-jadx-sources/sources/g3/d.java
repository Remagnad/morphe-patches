package g3;

import dn.n;
import gi.k;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f11573a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f11574b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final List f11575c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final List f11576d;

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r4v0, types: [java.util.Collection, java.util.List] */
    /* JADX WARN: Type inference failed for: r4v1, types: [java.util.List] */
    /* JADX WARN: Type inference failed for: r4v2, types: [java.util.ArrayList] */
    public d(String str, boolean z2, List list, List list2) {
        this.f11573a = str;
        this.f11574b = z2;
        this.f11575c = list;
        this.f11576d = list2;
        if (list2.isEmpty()) {
            int size = list.size();
            list2 = new ArrayList(size);
            for (int i6 = 0; i6 < size; i6++) {
                list2.add("ASC");
            }
        }
        this.f11576d = list2;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof d)) {
            return false;
        }
        d dVar = (d) obj;
        if (this.f11574b != dVar.f11574b || !k.d(this.f11575c, dVar.f11575c) || !k.d(this.f11576d, dVar.f11576d)) {
            return false;
        }
        String str = this.f11573a;
        boolean zF0 = n.F0(str, "index_");
        String str2 = dVar.f11573a;
        return zF0 ? n.F0(str2, "index_") : k.d(str, str2);
    }

    public final int hashCode() {
        String str = this.f11573a;
        return this.f11576d.hashCode() + com.honeyspace.ui.common.parser.a.d(this.f11575c, (((n.F0(str, "index_") ? -1184239155 : str.hashCode()) * 31) + (this.f11574b ? 1 : 0)) * 31, 31);
    }

    public final String toString() {
        return "Index{name='" + this.f11573a + "', unique=" + this.f11574b + ", columns=" + this.f11575c + ", orders=" + this.f11576d + "'}";
    }
}

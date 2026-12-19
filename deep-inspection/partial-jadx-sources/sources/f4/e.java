package f4;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class e {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final e f10326c = new e("COMPOSITION");

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final List f10327a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public f f10328b;

    public e(String... strArr) {
        this.f10327a = Arrays.asList(strArr);
    }

    public final boolean a(int i6, String str) {
        List list = this.f10327a;
        if (i6 >= list.size()) {
            return false;
        }
        boolean z2 = i6 == list.size() - 1;
        String str2 = (String) list.get(i6);
        if (!str2.equals("**")) {
            return (z2 || (i6 == list.size() + (-2) && ((String) list.get(list.size() + (-1))).equals("**"))) && (str2.equals(str) || str2.equals("*"));
        }
        if (!z2 && ((String) list.get(i6 + 1)).equals(str)) {
            return i6 == list.size() + (-2) || (i6 == list.size() + (-3) && ((String) list.get(list.size() + (-1))).equals("**"));
        }
        if (z2) {
            return true;
        }
        int i10 = i6 + 1;
        if (i10 < list.size() - 1) {
            return false;
        }
        return ((String) list.get(i10)).equals(str);
    }

    public final int b(int i6, String str) {
        if ("__container".equals(str)) {
            return 0;
        }
        List list = this.f10327a;
        if (((String) list.get(i6)).equals("**")) {
            return (i6 != list.size() - 1 && ((String) list.get(i6 + 1)).equals(str)) ? 2 : 0;
        }
        return 1;
    }

    public final boolean c(int i6, String str) {
        if ("__container".equals(str)) {
            return true;
        }
        List list = this.f10327a;
        if (i6 >= list.size()) {
            return false;
        }
        return ((String) list.get(i6)).equals(str) || ((String) list.get(i6)).equals("**") || ((String) list.get(i6)).equals("*");
    }

    public final boolean d(int i6, String str) {
        if ("__container".equals(str)) {
            return true;
        }
        List list = this.f10327a;
        return i6 < list.size() - 1 || ((String) list.get(i6)).equals("**");
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || e.class != obj.getClass()) {
            return false;
        }
        e eVar = (e) obj;
        if (!this.f10327a.equals(eVar.f10327a)) {
            return false;
        }
        f fVar = this.f10328b;
        if (fVar != null) {
            return fVar.equals(eVar.f10328b);
        }
        return eVar.f10328b == null;
    }

    public final int hashCode() {
        int iHashCode = this.f10327a.hashCode() * 31;
        f fVar = this.f10328b;
        return iHashCode + (fVar != null ? fVar.hashCode() : 0);
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("KeyPath{keys=");
        sb2.append(this.f10327a);
        sb2.append(",resolved=");
        sb2.append(this.f10328b != null);
        sb2.append('}');
        return sb2.toString();
    }

    public e(e eVar) {
        this.f10327a = new ArrayList(eVar.f10327a);
        this.f10328b = eVar.f10328b;
    }
}

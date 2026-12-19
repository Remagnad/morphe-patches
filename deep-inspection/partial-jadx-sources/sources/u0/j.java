package u0;

import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public final class j {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final j f23486b = new j(new l(i.a(new Locale[0])));

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final k f23487a;

    public j(l lVar) {
        this.f23487a = lVar;
    }

    public static j a(String str) {
        if (str == null || str.isEmpty()) {
            return f23486b;
        }
        String[] strArrSplit = str.split(",", -1);
        int length = strArrSplit.length;
        Locale[] localeArr = new Locale[length];
        for (int i6 = 0; i6 < length; i6++) {
            localeArr[i6] = h.a(strArrSplit[i6]);
        }
        return new j(new l(i.a(localeArr)));
    }

    public final boolean equals(Object obj) {
        if (obj instanceof j) {
            if (this.f23487a.equals(((j) obj).f23487a)) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        return this.f23487a.hashCode();
    }

    public final String toString() {
        return this.f23487a.toString();
    }
}

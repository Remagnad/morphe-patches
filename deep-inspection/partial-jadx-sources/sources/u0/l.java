package u0;

import android.os.LocaleList;

/* JADX INFO: loaded from: classes.dex */
public final class l implements k {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final LocaleList f23488a;

    public l(Object obj) {
        this.f23488a = (LocaleList) obj;
    }

    @Override // u0.k
    public final Object a() {
        return this.f23488a;
    }

    public final boolean equals(Object obj) {
        return this.f23488a.equals(((k) obj).a());
    }

    public final int hashCode() {
        return this.f23488a.hashCode();
    }

    public final String toString() {
        return this.f23488a.toString();
    }
}

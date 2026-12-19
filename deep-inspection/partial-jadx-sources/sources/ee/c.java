package ee;

import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f9711a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f9712b;

    public c(String str, String str2) {
        k.m(str, "lockId");
        this.f9711a = str;
        this.f9712b = str2;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof c)) {
            return false;
        }
        c cVar = (c) obj;
        return k.d(this.f9711a, cVar.f9711a) && k.d(this.f9712b, cVar.f9712b);
    }

    public final int hashCode() {
        int iHashCode = this.f9711a.hashCode() * 31;
        String str = this.f9712b;
        return iHashCode + (str == null ? 0 : str.hashCode());
    }

    public final String toString() {
        return "TaskLockData(lockId=" + this.f9711a + ", affinityName=" + this.f9712b + ")";
    }

    public /* synthetic */ c(String str) {
        this(str, "");
    }
}

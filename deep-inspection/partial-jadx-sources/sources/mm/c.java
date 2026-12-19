package mm;

import com.samsung.android.sdk.cover.ScoverState;

/* JADX INFO: loaded from: classes2.dex */
public final class c implements Comparable {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final c f17964h = new c();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f17965e;

    public c() {
        boolean z2 = false;
        if (new an.c(0, ScoverState.TYPE_NFC_SMART_COVER).v(1) && new an.c(0, ScoverState.TYPE_NFC_SMART_COVER).v(8) && new an.c(0, ScoverState.TYPE_NFC_SMART_COVER).v(20)) {
            z2 = true;
        }
        if (!z2) {
            throw new IllegalArgumentException("Version components are out of range: 1.8.20".toString());
        }
        this.f17965e = 67604;
    }

    @Override // java.lang.Comparable
    public final int compareTo(Object obj) {
        c cVar = (c) obj;
        gi.k.m(cVar, "other");
        return this.f17965e - cVar.f17965e;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        c cVar = obj instanceof c ? (c) obj : null;
        return cVar != null && this.f17965e == cVar.f17965e;
    }

    public final int hashCode() {
        return this.f17965e;
    }

    public final String toString() {
        return "1.8.20";
    }
}

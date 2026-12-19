package im;

/* JADX INFO: loaded from: classes2.dex */
public final class o implements Comparable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final o f14636e = new o();

    @Override // java.lang.Comparable
    public final int compareTo(Object obj) {
        ((o) obj).getClass();
        return 0;
    }

    public final boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof o)) {
            return false;
        }
        ((o) obj).getClass();
        return true;
    }

    public final int hashCode() {
        int i6 = (int) 0;
        return ((i6 + 31) * 31) + i6;
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("TraceId{traceId=");
        char[] cArr = new char[32];
        c.b(cArr, 0);
        c.b(cArr, 16);
        sb2.append(new String(cArr));
        sb2.append("}");
        return sb2.toString();
    }
}

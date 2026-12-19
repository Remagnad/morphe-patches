package im;

/* JADX INFO: loaded from: classes2.dex */
public final class k implements Comparable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final k f14605e = new k();

    @Override // java.lang.Comparable
    public final int compareTo(Object obj) {
        ((k) obj).getClass();
        return 0;
    }

    public final boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof k)) {
            return false;
        }
        ((k) obj).getClass();
        return true;
    }

    public final int hashCode() {
        return (int) 0;
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("SpanId{spanId=");
        char[] cArr = new char[16];
        c.b(cArr, 0);
        sb2.append(new String(cArr));
        sb2.append("}");
        return sb2.toString();
    }
}

package y3;

/* JADX INFO: loaded from: classes.dex */
public final class u {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final u f25961b = new u(0);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final u f25962c = new u(1);

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final u f25963d = new u(2);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f25964a;

    public u(int i6) {
        this.f25964a = i6;
    }

    public final String toString() {
        int i6 = this.f25964a;
        if (i6 == 0) {
            return "SplitSupportStatus: AVAILABLE";
        }
        if (i6 != 1) {
            return i6 != 2 ? "UNKNOWN" : "SplitSupportStatus: ERROR_SPLIT_PROPERTY_NOT_DECLARED";
        }
        return "SplitSupportStatus: UNAVAILABLE";
    }
}

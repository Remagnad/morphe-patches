package c0;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final int[] f3913b = {18, 20, 17, 15};

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final int[] f3914c = {65535, 262143, 32767, 8191};

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final int[] f3915d = {32767, 8191, 65535, 262143};

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long f3916a;

    public final boolean equals(Object obj) {
        if (obj instanceof a) {
            return this.f3916a == ((a) obj).f3916a;
        }
        return false;
    }

    public final int hashCode() {
        return Long.hashCode(this.f3916a);
    }

    public final String toString() {
        int[] iArr = f3914c;
        long j10 = this.f3916a;
        int i6 = (int) (3 & j10);
        int i10 = iArr[i6] & ((int) (j10 >> 33));
        int i11 = i10 == 0 ? Integer.MAX_VALUE : i10 - 1;
        String strValueOf = i11 == Integer.MAX_VALUE ? "Infinity" : String.valueOf(i11);
        int[] iArr2 = f3915d;
        int i12 = iArr2[i6];
        int[] iArr3 = f3913b;
        int i13 = i12 & ((int) (j10 >> (iArr3[i6] + 31)));
        int i14 = i13 == 0 ? Integer.MAX_VALUE : i13 - 1;
        return "Constraints(minWidth = " + (iArr[i6] & ((int) (j10 >> 2))) + ", maxWidth = " + strValueOf + ", minHeight = " + (((int) (j10 >> iArr3[i6])) & iArr2[i6]) + ", maxHeight = " + (i14 != Integer.MAX_VALUE ? String.valueOf(i14) : "Infinity") + ')';
    }
}

package f3;

/* JADX INFO: loaded from: classes.dex */
public final class r {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long[] f10262a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean[] f10263b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int[] f10264c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f10265d;

    public r(int i6) {
        this.f10262a = new long[i6];
        this.f10263b = new boolean[i6];
        this.f10264c = new int[i6];
    }

    public final int[] a() {
        synchronized (this) {
            if (!this.f10265d) {
                return null;
            }
            long[] jArr = this.f10262a;
            int length = jArr.length;
            int i6 = 0;
            int i10 = 0;
            while (i6 < length) {
                int i11 = i10 + 1;
                int i12 = 1;
                boolean z2 = jArr[i6] > 0;
                boolean[] zArr = this.f10263b;
                if (z2 != zArr[i10]) {
                    int[] iArr = this.f10264c;
                    if (!z2) {
                        i12 = 2;
                    }
                    iArr[i10] = i12;
                } else {
                    this.f10264c[i10] = 0;
                }
                zArr[i10] = z2;
                i6++;
                i10 = i11;
            }
            this.f10265d = false;
            return (int[]) this.f10264c.clone();
        }
    }
}

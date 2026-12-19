package androidx.recyclerview.widget;

import android.util.SparseIntArray;

/* JADX INFO: loaded from: classes.dex */
public abstract class i0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final SparseIntArray f3252a = new SparseIntArray();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final SparseIntArray f3253b = new SparseIntArray();

    public final int a(int i6, int i10) {
        int iC = c(i6);
        int i11 = 0;
        int i12 = 0;
        for (int i13 = 0; i13 < i6; i13++) {
            int iC2 = c(i13);
            i11 += iC2;
            if (i11 == i10) {
                i12++;
                i11 = 0;
            } else if (i11 > i10) {
                i12++;
                i11 = iC2;
            }
        }
        return i11 + iC > i10 ? i12 + 1 : i12;
    }

    public int b(int i6, int i10) {
        int iC = c(i6);
        if (iC == i10) {
            return 0;
        }
        int i11 = 0;
        for (int i12 = 0; i12 < i6; i12++) {
            int iC2 = c(i12);
            i11 += iC2;
            if (i11 == i10) {
                i11 = 0;
            } else if (i11 > i10) {
                i11 = iC2;
            }
        }
        if (iC + i11 <= i10) {
            return i11;
        }
        return 0;
    }

    public abstract int c(int i6);

    public final void d() {
        this.f3252a.clear();
    }
}

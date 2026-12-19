package jn;

import java.util.Arrays;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends s0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public boolean[] f15767a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f15768b;

    public e(boolean[] zArr) {
        gi.k.m(zArr, "bufferWithData");
        this.f15767a = zArr;
        this.f15768b = zArr.length;
        b(10);
    }

    @Override // jn.s0
    public final Object a() {
        boolean[] zArrCopyOf = Arrays.copyOf(this.f15767a, this.f15768b);
        gi.k.l(zArrCopyOf, "java.util.Arrays.copyOf(this, newSize)");
        return zArrCopyOf;
    }

    @Override // jn.s0
    public final void b(int i6) {
        boolean[] zArr = this.f15767a;
        if (zArr.length < i6) {
            int length = zArr.length * 2;
            if (i6 < length) {
                i6 = length;
            }
            boolean[] zArrCopyOf = Arrays.copyOf(zArr, i6);
            gi.k.l(zArrCopyOf, "java.util.Arrays.copyOf(this, newSize)");
            this.f15767a = zArrCopyOf;
        }
    }

    @Override // jn.s0
    public final int d() {
        return this.f15768b;
    }
}

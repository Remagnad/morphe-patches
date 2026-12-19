package jn;

import java.util.Arrays;

/* JADX INFO: loaded from: classes2.dex */
public final class g0 extends s0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public long[] f15780a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f15781b;

    public g0(long[] jArr) {
        gi.k.m(jArr, "bufferWithData");
        this.f15780a = jArr;
        this.f15781b = jArr.length;
        b(10);
    }

    @Override // jn.s0
    public final Object a() {
        long[] jArrCopyOf = Arrays.copyOf(this.f15780a, this.f15781b);
        gi.k.l(jArrCopyOf, "java.util.Arrays.copyOf(this, newSize)");
        return jArrCopyOf;
    }

    @Override // jn.s0
    public final void b(int i6) {
        long[] jArr = this.f15780a;
        if (jArr.length < i6) {
            int length = jArr.length * 2;
            if (i6 < length) {
                i6 = length;
            }
            long[] jArrCopyOf = Arrays.copyOf(jArr, i6);
            gi.k.l(jArrCopyOf, "java.util.Arrays.copyOf(this, newSize)");
            this.f15780a = jArrCopyOf;
        }
    }

    @Override // jn.s0
    public final int d() {
        return this.f15781b;
    }
}

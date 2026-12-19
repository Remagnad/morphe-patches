package jn;

import java.util.Arrays;

/* JADX INFO: loaded from: classes2.dex */
public final class o extends s0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public double[] f15814a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f15815b;

    public o(double[] dArr) {
        gi.k.m(dArr, "bufferWithData");
        this.f15814a = dArr;
        this.f15815b = dArr.length;
        b(10);
    }

    @Override // jn.s0
    public final Object a() {
        double[] dArrCopyOf = Arrays.copyOf(this.f15814a, this.f15815b);
        gi.k.l(dArrCopyOf, "java.util.Arrays.copyOf(this, newSize)");
        return dArrCopyOf;
    }

    @Override // jn.s0
    public final void b(int i6) {
        double[] dArr = this.f15814a;
        if (dArr.length < i6) {
            int length = dArr.length * 2;
            if (i6 < length) {
                i6 = length;
            }
            double[] dArrCopyOf = Arrays.copyOf(dArr, i6);
            gi.k.l(dArrCopyOf, "java.util.Arrays.copyOf(this, newSize)");
            this.f15814a = dArrCopyOf;
        }
    }

    @Override // jn.s0
    public final int d() {
        return this.f15815b;
    }
}

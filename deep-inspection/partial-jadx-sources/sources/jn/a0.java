package jn;

import java.util.Arrays;

/* JADX INFO: loaded from: classes2.dex */
public final class a0 extends s0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int[] f15750a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f15751b;

    public a0(int[] iArr) {
        gi.k.m(iArr, "bufferWithData");
        this.f15750a = iArr;
        this.f15751b = iArr.length;
        b(10);
    }

    @Override // jn.s0
    public final Object a() {
        int[] iArrCopyOf = Arrays.copyOf(this.f15750a, this.f15751b);
        gi.k.l(iArrCopyOf, "java.util.Arrays.copyOf(this, newSize)");
        return iArrCopyOf;
    }

    @Override // jn.s0
    public final void b(int i6) {
        int[] iArr = this.f15750a;
        if (iArr.length < i6) {
            int length = iArr.length * 2;
            if (i6 < length) {
                i6 = length;
            }
            int[] iArrCopyOf = Arrays.copyOf(iArr, i6);
            gi.k.l(iArrCopyOf, "java.util.Arrays.copyOf(this, newSize)");
            this.f15750a = iArrCopyOf;
        }
    }

    @Override // jn.s0
    public final int d() {
        return this.f15751b;
    }
}

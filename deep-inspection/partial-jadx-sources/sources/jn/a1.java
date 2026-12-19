package jn;

import java.util.Arrays;

/* JADX INFO: loaded from: classes2.dex */
public final class a1 extends s0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public short[] f15752a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f15753b;

    public a1(short[] sArr) {
        gi.k.m(sArr, "bufferWithData");
        this.f15752a = sArr;
        this.f15753b = sArr.length;
        b(10);
    }

    @Override // jn.s0
    public final Object a() {
        short[] sArrCopyOf = Arrays.copyOf(this.f15752a, this.f15753b);
        gi.k.l(sArrCopyOf, "java.util.Arrays.copyOf(this, newSize)");
        return sArrCopyOf;
    }

    @Override // jn.s0
    public final void b(int i6) {
        short[] sArr = this.f15752a;
        if (sArr.length < i6) {
            int length = sArr.length * 2;
            if (i6 < length) {
                i6 = length;
            }
            short[] sArrCopyOf = Arrays.copyOf(sArr, i6);
            gi.k.l(sArrCopyOf, "java.util.Arrays.copyOf(this, newSize)");
            this.f15752a = sArrCopyOf;
        }
    }

    @Override // jn.s0
    public final int d() {
        return this.f15753b;
    }
}

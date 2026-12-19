package jn;

import java.util.Arrays;

/* JADX INFO: loaded from: classes2.dex */
public final class l extends s0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public char[] f15801a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f15802b;

    public l(char[] cArr) {
        gi.k.m(cArr, "bufferWithData");
        this.f15801a = cArr;
        this.f15802b = cArr.length;
        b(10);
    }

    @Override // jn.s0
    public final Object a() {
        char[] cArrCopyOf = Arrays.copyOf(this.f15801a, this.f15802b);
        gi.k.l(cArrCopyOf, "java.util.Arrays.copyOf(this, newSize)");
        return cArrCopyOf;
    }

    @Override // jn.s0
    public final void b(int i6) {
        char[] cArr = this.f15801a;
        if (cArr.length < i6) {
            int length = cArr.length * 2;
            if (i6 < length) {
                i6 = length;
            }
            char[] cArrCopyOf = Arrays.copyOf(cArr, i6);
            gi.k.l(cArrCopyOf, "java.util.Arrays.copyOf(this, newSize)");
            this.f15801a = cArrCopyOf;
        }
    }

    @Override // jn.s0
    public final int d() {
        return this.f15802b;
    }
}

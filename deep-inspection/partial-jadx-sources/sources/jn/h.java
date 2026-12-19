package jn;

import java.util.Arrays;

/* JADX INFO: loaded from: classes2.dex */
public final class h extends s0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public byte[] f15783a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f15784b;

    public h(byte[] bArr) {
        gi.k.m(bArr, "bufferWithData");
        this.f15783a = bArr;
        this.f15784b = bArr.length;
        b(10);
    }

    @Override // jn.s0
    public final Object a() {
        byte[] bArrCopyOf = Arrays.copyOf(this.f15783a, this.f15784b);
        gi.k.l(bArrCopyOf, "java.util.Arrays.copyOf(this, newSize)");
        return bArrCopyOf;
    }

    @Override // jn.s0
    public final void b(int i6) {
        byte[] bArr = this.f15783a;
        if (bArr.length < i6) {
            int length = bArr.length * 2;
            if (i6 < length) {
                i6 = length;
            }
            byte[] bArrCopyOf = Arrays.copyOf(bArr, i6);
            gi.k.l(bArrCopyOf, "java.util.Arrays.copyOf(this, newSize)");
            this.f15783a = bArrCopyOf;
        }
    }

    @Override // jn.s0
    public final int d() {
        return this.f15784b;
    }
}

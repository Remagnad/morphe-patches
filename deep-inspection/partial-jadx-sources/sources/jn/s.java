package jn;

import java.util.Arrays;

/* JADX INFO: loaded from: classes2.dex */
public final class s extends s0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public float[] f15839a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f15840b;

    public s(float[] fArr) {
        gi.k.m(fArr, "bufferWithData");
        this.f15839a = fArr;
        this.f15840b = fArr.length;
        b(10);
    }

    @Override // jn.s0
    public final Object a() {
        float[] fArrCopyOf = Arrays.copyOf(this.f15839a, this.f15840b);
        gi.k.l(fArrCopyOf, "java.util.Arrays.copyOf(this, newSize)");
        return fArrCopyOf;
    }

    @Override // jn.s0
    public final void b(int i6) {
        float[] fArr = this.f15839a;
        if (fArr.length < i6) {
            int length = fArr.length * 2;
            if (i6 < length) {
                i6 = length;
            }
            float[] fArrCopyOf = Arrays.copyOf(fArr, i6);
            gi.k.l(fArrCopyOf, "java.util.Arrays.copyOf(this, newSize)");
            this.f15839a = fArrCopyOf;
        }
    }

    @Override // jn.s0
    public final int d() {
        return this.f15840b;
    }
}

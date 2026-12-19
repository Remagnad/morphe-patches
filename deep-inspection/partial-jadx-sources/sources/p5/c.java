package p5;

import java.io.OutputStream;
import java.util.LinkedList;

/* JADX INFO: loaded from: classes.dex */
public final class c extends OutputStream {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final byte[] f19697k = new byte[0];

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final LinkedList f19698e = new LinkedList();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f19699h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public byte[] f19700i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f19701j;

    public c(byte[] bArr, int i6) {
        this.f19700i = bArr;
        this.f19701j = i6;
    }

    public final void N() {
        int length = this.f19699h + this.f19700i.length;
        if (length < 0) {
            throw new IllegalStateException("Maximum Java array size (2GB) exceeded by `ByteArrayBuilder`");
        }
        this.f19699h = length;
        int iMax = Math.max(length >> 1, 1000);
        if (iMax > 131072) {
            iMax = 131072;
        }
        this.f19698e.add(this.f19700i);
        this.f19700i = new byte[iMax];
        this.f19701j = 0;
    }

    @Override // java.io.OutputStream, java.io.Closeable, java.lang.AutoCloseable
    public final void close() {
    }

    @Override // java.io.OutputStream, java.io.Flushable
    public final void flush() {
    }

    @Override // java.io.OutputStream
    public final void write(int i6) {
        if (this.f19701j >= this.f19700i.length) {
            N();
        }
        byte[] bArr = this.f19700i;
        int i10 = this.f19701j;
        this.f19701j = i10 + 1;
        bArr[i10] = (byte) i6;
    }

    @Override // java.io.OutputStream
    public final void write(byte[] bArr) {
        write(bArr, 0, bArr.length);
    }

    @Override // java.io.OutputStream
    public final void write(byte[] bArr, int i6, int i10) {
        while (true) {
            int iMin = Math.min(this.f19700i.length - this.f19701j, i10);
            if (iMin > 0) {
                System.arraycopy(bArr, i6, this.f19700i, this.f19701j, iMin);
                i6 += iMin;
                this.f19701j += iMin;
                i10 -= iMin;
            }
            if (i10 <= 0) {
                return;
            } else {
                N();
            }
        }
    }
}

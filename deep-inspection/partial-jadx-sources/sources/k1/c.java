package k1;

import java.nio.ByteBuffer;
import w6.e;

/* JADX INFO: loaded from: classes.dex */
public abstract class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f16021a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public ByteBuffer f16022b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f16023c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f16024d;

    public c() {
        if (e.f24680h == null) {
            e.f24680h = new e();
        }
    }

    public final int a(int i6) {
        if (i6 < this.f16024d) {
            return this.f16022b.getShort(this.f16023c + i6);
        }
        return 0;
    }

    public final void b(int i6, ByteBuffer byteBuffer) {
        this.f16022b = byteBuffer;
        if (byteBuffer == null) {
            this.f16021a = 0;
            this.f16023c = 0;
            this.f16024d = 0;
        } else {
            this.f16021a = i6;
            int i10 = i6 - byteBuffer.getInt(i6);
            this.f16023c = i10;
            this.f16024d = this.f16022b.getShort(i10);
        }
    }
}

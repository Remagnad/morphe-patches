package g1;

import com.honeyspace.common.log.LoggingConstants;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.OutputStream;

/* JADX INFO: loaded from: classes.dex */
public final class q extends OutputStream {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final FileOutputStream f11521e;

    public q(FileOutputStream fileOutputStream) {
        this.f11521e = fileOutputStream;
    }

    @Override // java.io.OutputStream, java.io.Closeable, java.lang.AutoCloseable
    public final void close() {
    }

    @Override // java.io.OutputStream, java.io.Flushable
    public final void flush() throws IOException {
        this.f11521e.flush();
    }

    @Override // java.io.OutputStream
    public final void write(int i6) throws IOException {
        this.f11521e.write(i6);
    }

    @Override // java.io.OutputStream
    public final void write(byte[] bArr) throws IOException {
        gi.k.m(bArr, LoggingConstants.VALUE_B);
        this.f11521e.write(bArr);
    }

    @Override // java.io.OutputStream
    public final void write(byte[] bArr, int i6, int i10) throws IOException {
        gi.k.m(bArr, "bytes");
        this.f11521e.write(bArr, i6, i10);
    }
}

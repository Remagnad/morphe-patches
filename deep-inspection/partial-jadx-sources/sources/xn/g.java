package xn;

import java.nio.channels.WritableByteChannel;

/* JADX INFO: loaded from: classes2.dex */
public interface g extends u, WritableByteChannel {
    g D(String str);

    g I(long j10);

    g P(byte[] bArr);

    @Override // xn.u, java.io.Flushable
    void flush();

    g j(int i6);

    g o(int i6);

    g r(int i6);
}

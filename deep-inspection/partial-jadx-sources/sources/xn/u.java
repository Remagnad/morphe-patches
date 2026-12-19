package xn;

import java.io.Closeable;
import java.io.Flushable;

/* JADX INFO: loaded from: classes2.dex */
public interface u extends Closeable, Flushable {
    void R(f fVar, long j10);

    x a();

    @Override // java.io.Closeable, java.lang.AutoCloseable
    void close();

    void flush();
}

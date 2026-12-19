package j5;

import java.io.Closeable;
import java.io.Flushable;
import java.math.BigDecimal;
import java.math.BigInteger;

/* JADX INFO: loaded from: classes.dex */
public abstract class e implements Closeable, Flushable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public m f14813e;

    public static void N(String str) throws c {
        throw new c(str);
    }

    public abstract void U(boolean z2);

    public abstract void Y();

    public abstract void Z();

    public abstract void a0(String str);

    public abstract void b0();

    public abstract void c0(double d3);

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public abstract void close();

    public abstract void d0(float f10);

    public abstract void e0(int i6);

    public abstract void f0(long j10);

    @Override // java.io.Flushable
    public abstract void flush();

    public abstract void g0(String str);

    public abstract void h0(BigDecimal bigDecimal);

    public abstract void i0(BigInteger bigInteger);

    public abstract void j0(char c3);

    public abstract void k0(n nVar);

    public abstract void l0(String str);

    public abstract void m0(char[] cArr, int i6);

    public abstract void n0();

    public abstract void o0();

    public abstract void p0(String str);
}

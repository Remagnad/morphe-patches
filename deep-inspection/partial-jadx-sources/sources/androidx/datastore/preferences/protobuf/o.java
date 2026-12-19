package androidx.datastore.preferences.protobuf;

import java.util.logging.Level;
import java.util.logging.Logger;

/* JADX INFO: loaded from: classes.dex */
public abstract class o extends t0 {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final Logger f1832d = Logger.getLogger(o.class.getName());

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final boolean f1833e = u1.f1880f;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public j4.c f1834c;

    public static int A(int i6, int i10) {
        return B(i10) + z(i6);
    }

    public static int B(int i6) {
        if ((i6 & (-128)) == 0) {
            return 1;
        }
        if ((i6 & (-16384)) == 0) {
            return 2;
        }
        if (((-2097152) & i6) == 0) {
            return 3;
        }
        return (i6 & (-268435456)) == 0 ? 4 : 5;
    }

    public static int C(int i6, long j10) {
        return D(j10) + z(i6);
    }

    public static int D(long j10) {
        int i6;
        if (((-128) & j10) == 0) {
            return 1;
        }
        if (j10 < 0) {
            return 10;
        }
        if (((-34359738368L) & j10) != 0) {
            j10 >>>= 28;
            i6 = 6;
        } else {
            i6 = 2;
        }
        if (((-2097152) & j10) != 0) {
            i6 += 2;
            j10 >>>= 14;
        }
        return (j10 & (-16384)) != 0 ? i6 + 1 : i6;
    }

    public static int i(int i6) {
        return z(i6) + 1;
    }

    public static int j(int i6, h hVar) {
        int iZ = z(i6);
        int size = hVar.size();
        return B(size) + size + iZ;
    }

    public static int k(int i6) {
        return z(i6) + 8;
    }

    public static int l(int i6, int i10) {
        return r(i10) + z(i6);
    }

    public static int m(int i6) {
        return z(i6) + 4;
    }

    public static int n(int i6) {
        return z(i6) + 8;
    }

    public static int o(int i6) {
        return z(i6) + 4;
    }

    public static int p(int i6, b bVar, d1 d1Var) {
        return bVar.b(d1Var) + (z(i6) * 2);
    }

    public static int q(int i6, int i10) {
        return r(i10) + z(i6);
    }

    public static int r(int i6) {
        if (i6 >= 0) {
            return B(i6);
        }
        return 10;
    }

    public static int s(int i6, long j10) {
        return D(j10) + z(i6);
    }

    public static int t(int i6) {
        return z(i6) + 4;
    }

    public static int u(int i6) {
        return z(i6) + 8;
    }

    public static int v(int i6, int i10) {
        return B((i10 >> 31) ^ (i10 << 1)) + z(i6);
    }

    public static int w(int i6, long j10) {
        return D((j10 >> 63) ^ (j10 << 1)) + z(i6);
    }

    public static int x(int i6, String str) {
        return y(str) + z(i6);
    }

    public static int y(String str) {
        int length;
        try {
            length = x1.b(str);
        } catch (w1 unused) {
            length = str.getBytes(b0.f1730a).length;
        }
        return B(length) + length;
    }

    public static int z(int i6) {
        return B((i6 << 3) | 0);
    }

    public final void E(String str, w1 w1Var) throws m {
        f1832d.log(Level.WARNING, "Converting ill-formed UTF-16. Your Protocol Buffer will not round trip correctly!", (Throwable) w1Var);
        byte[] bytes = str.getBytes(b0.f1730a);
        try {
            W(bytes.length);
            h(bytes, 0, bytes.length);
        } catch (m e3) {
            throw e3;
        } catch (IndexOutOfBoundsException e10) {
            throw new m(e10);
        }
    }

    public abstract void F(byte b3);

    public abstract void G(int i6, boolean z2);

    public abstract void H(byte[] bArr, int i6);

    public abstract void I(int i6, h hVar);

    public abstract void J(h hVar);

    public abstract void K(int i6, int i10);

    public abstract void L(int i6);

    public abstract void M(int i6, long j10);

    public abstract void N(long j10);

    public abstract void O(int i6, int i10);

    public abstract void P(int i6);

    public abstract void Q(int i6, b bVar, d1 d1Var);

    public abstract void R(b bVar);

    public abstract void S(int i6, String str);

    public abstract void T(String str);

    public abstract void U(int i6, int i10);

    public abstract void V(int i6, int i10);

    public abstract void W(int i6);

    public abstract void X(int i6, long j10);

    public abstract void Y(long j10);
}

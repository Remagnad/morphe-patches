package nn;

import java.io.Closeable;
import java.nio.charset.Charset;

/* JADX INFO: loaded from: classes2.dex */
public abstract class c0 implements Closeable {
    public abstract xn.h N();

    public final String U() {
        r rVarA;
        Charset charsetForName;
        xn.h hVar = ((b0) this).f18349i;
        try {
            b0 b0Var = (b0) this;
            int i6 = b0Var.f18347e;
            Object obj = b0Var.f18350j;
            switch (i6) {
                case 0:
                    rVarA = (r) obj;
                    break;
                default:
                    String str = (String) obj;
                    if (str == null) {
                        rVarA = null;
                    } else {
                        try {
                            rVarA = r.a(str);
                        } catch (IllegalArgumentException unused) {
                            rVarA = null;
                        }
                    }
                    break;
            }
            if (rVarA != null) {
                charsetForName = on.c.f19553i;
                try {
                    String str2 = rVarA.f18451b;
                    if (str2 != null) {
                        charsetForName = Charset.forName(str2);
                    }
                } catch (IllegalArgumentException unused2) {
                }
            } else {
                charsetForName = on.c.f19553i;
            }
            return hVar.E(on.c.b(hVar, charsetForName));
        } finally {
            on.c.d(hVar);
        }
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public final void close() {
        on.c.d(N());
    }
}

package i1;

import androidx.datastore.preferences.protobuf.b1;
import androidx.datastore.preferences.protobuf.d0;
import androidx.datastore.preferences.protobuf.d1;
import androidx.datastore.preferences.protobuf.j;
import androidx.datastore.preferences.protobuf.k1;
import androidx.datastore.preferences.protobuf.l;
import androidx.datastore.preferences.protobuf.o0;
import androidx.datastore.preferences.protobuf.q;
import androidx.datastore.preferences.protobuf.w;
import androidx.datastore.preferences.protobuf.x;
import androidx.datastore.preferences.protobuf.y;
import androidx.datastore.preferences.protobuf.y0;
import androidx.datastore.preferences.protobuf.z;
import androidx.datastore.preferences.protobuf.z0;
import java.io.FileInputStream;
import java.io.IOException;
import java.util.Collections;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class e extends z {
    private static final e DEFAULT_INSTANCE;
    private static volatile y0 PARSER = null;
    public static final int PREFERENCES_FIELD_NUMBER = 1;
    private o0 preferences_ = o0.f1835h;

    static {
        e eVar = new e();
        DEFAULT_INSTANCE = eVar;
        z.h(e.class, eVar);
    }

    public static o0 j(e eVar) {
        o0 o0Var = eVar.preferences_;
        if (!o0Var.f1836e) {
            eVar.preferences_ = o0Var.b();
        }
        return eVar.preferences_;
    }

    public static c l() {
        return (c) ((w) DEFAULT_INSTANCE.d(y.NEW_BUILDER));
    }

    public static e m(FileInputStream fileInputStream) {
        e eVar = DEFAULT_INSTANCE;
        j jVar = new j(fileInputStream);
        q qVarA = q.a();
        z zVar = (z) eVar.d(y.NEW_MUTABLE_INSTANCE);
        try {
            z0 z0Var = z0.f1901c;
            z0Var.getClass();
            d1 d1VarA = z0Var.a(zVar.getClass());
            l lVar = jVar.f1810d;
            if (lVar == null) {
                lVar = new l(jVar);
            }
            d1VarA.a(zVar, lVar, qVarA);
            d1VarA.d(zVar);
            if (zVar.g()) {
                return (e) zVar;
            }
            throw new d0(new k1().getMessage());
        } catch (IOException e3) {
            if (e3.getCause() instanceof d0) {
                throw ((d0) e3.getCause());
            }
            throw new d0(e3.getMessage());
        } catch (RuntimeException e10) {
            if (e10.getCause() instanceof d0) {
                throw ((d0) e10.getCause());
            }
            throw e10;
        }
    }

    @Override // androidx.datastore.preferences.protobuf.z
    public final Object d(y yVar) {
        switch (yVar) {
            case GET_MEMOIZED_IS_INITIALIZED:
                return (byte) 1;
            case SET_MEMOIZED_IS_INITIALIZED:
                return null;
            case BUILD_MESSAGE_INFO:
                return new b1(DEFAULT_INSTANCE, "\u0001\u0001\u0000\u0000\u0001\u0001\u0001\u0001\u0000\u0000\u00012", new Object[]{"preferences_", d.f14004a});
            case NEW_MUTABLE_INSTANCE:
                return new e();
            case NEW_BUILDER:
                return new c();
            case GET_DEFAULT_INSTANCE:
                return DEFAULT_INSTANCE;
            case GET_PARSER:
                y0 xVar = PARSER;
                if (xVar == null) {
                    synchronized (e.class) {
                        try {
                            xVar = PARSER;
                            if (xVar == null) {
                                xVar = new x();
                                PARSER = xVar;
                            }
                        } catch (Throwable th2) {
                            throw th2;
                        }
                        break;
                    }
                }
                return xVar;
            default:
                throw new UnsupportedOperationException();
        }
    }

    public final Map k() {
        return Collections.unmodifiableMap(this.preferences_);
    }
}

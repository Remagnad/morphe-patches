package b8;

import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.Method;

/* JADX INFO: loaded from: classes.dex */
public final class a extends g.b {
    public a() {
        super((com.honeyspace.ui.common.parser.a) null);
    }

    @Override // g.b
    public final Method d(Class cls, Field field) {
        throw new UnsupportedOperationException("Records are not supported on this JVM, this method should not be called");
    }

    @Override // g.b
    public final Constructor e(Class cls) {
        throw new UnsupportedOperationException("Records are not supported on this JVM, this method should not be called");
    }

    @Override // g.b
    public final String[] i(Class cls) {
        throw new UnsupportedOperationException("Records are not supported on this JVM, this method should not be called");
    }

    @Override // g.b
    public final boolean m(Class cls) {
        return false;
    }
}

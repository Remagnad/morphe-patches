package kotlin.jvm.internal;

import java.util.Collections;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final b0 f16605a;

    static {
        b0 b0Var = null;
        try {
            b0Var = (b0) Class.forName("kotlin.reflect.jvm.internal.ReflectionFactoryImpl").newInstance();
        } catch (ClassCastException | ClassNotFoundException | IllegalAccessException | InstantiationException unused) {
        }
        if (b0Var == null) {
            b0Var = new b0();
        }
        f16605a = b0Var;
    }

    public static e a(Class cls) {
        f16605a.getClass();
        return new e(cls);
    }

    public static void b(q qVar) {
        f16605a.getClass();
    }

    public static c0 c(Class cls) {
        e eVarA = a(cls);
        List listEmptyList = Collections.emptyList();
        f16605a.getClass();
        return new c0(eVarA, listEmptyList);
    }
}

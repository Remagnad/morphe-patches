package p7;

import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;

/* JADX INFO: loaded from: classes.dex */
public abstract class k {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Object f19746a;

    static {
        Object objInvoke;
        Method method;
        Object objInvoke2 = null;
        try {
            objInvoke = Class.forName("sun.misc.SharedSecrets", false, null).getMethod("getJavaLangAccess", new Class[0]).invoke(null, new Object[0]);
        } catch (ThreadDeath e3) {
            throw e3;
        } catch (Throwable unused) {
            objInvoke = null;
        }
        f19746a = objInvoke;
        if (objInvoke != null) {
            try {
                Class.forName("sun.misc.JavaLangAccess", false, null).getMethod("getStackTraceElement", Throwable.class, Integer.TYPE);
            } catch (ThreadDeath e10) {
                throw e10;
            } catch (Throwable unused2) {
            }
        }
        if (objInvoke == null) {
            return;
        }
        try {
            try {
                method = Class.forName("sun.misc.JavaLangAccess", false, null).getMethod("getStackTraceDepth", Throwable.class);
            } catch (ThreadDeath e11) {
                throw e11;
            } catch (Throwable unused3) {
                method = null;
            }
            if (method == null) {
                return;
            }
            try {
                objInvoke2 = Class.forName("sun.misc.SharedSecrets", false, null).getMethod("getJavaLangAccess", new Class[0]).invoke(null, new Object[0]);
            } catch (ThreadDeath e12) {
                throw e12;
            } catch (Throwable unused4) {
            }
            method.invoke(objInvoke2, new Throwable());
        } catch (IllegalAccessException | UnsupportedOperationException | InvocationTargetException unused5) {
        }
    }

    public static void a(Throwable th2) {
        th2.getClass();
        if (th2 instanceof RuntimeException) {
            throw ((RuntimeException) th2);
        }
        if (th2 instanceof Error) {
            throw ((Error) th2);
        }
    }
}

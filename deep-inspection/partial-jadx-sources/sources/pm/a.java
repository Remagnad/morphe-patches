package pm;

import gi.k;
import java.lang.reflect.Method;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Method f20415a;

    /* JADX WARN: Code duplicated, block: B:13:0x0035  */
    static {
        Method method;
        boolean z2;
        Method[] methods = Throwable.class.getMethods();
        k.l(methods, "throwableMethods");
        int length = methods.length;
        int i6 = 0;
        while (true) {
            method = null;
            if (i6 >= length) {
                break;
            }
            Method method2 = methods[i6];
            if (k.d(method2.getName(), "addSuppressed")) {
                Class<?>[] parameterTypes = method2.getParameterTypes();
                k.l(parameterTypes, "it.parameterTypes");
                z2 = k.d(parameterTypes.length == 1 ? parameterTypes[0] : null, Throwable.class);
            }
            if (z2) {
                method = method2;
                break;
            }
            i6++;
        }
        f20415a = method;
        int length2 = methods.length;
        for (int i10 = 0; i10 < length2 && !k.d(methods[i10].getName(), "getSuppressed"); i10++) {
        }
    }
}

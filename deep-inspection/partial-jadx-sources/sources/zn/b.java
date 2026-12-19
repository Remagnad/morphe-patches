package zn;

import android.support.v4.media.e;
import androidx.fragment.app.y;
import java.lang.invoke.MethodHandles;
import java.lang.reflect.AccessibleObject;
import java.lang.reflect.Constructor;
import java.lang.reflect.Member;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.util.Arrays;
import java.util.Optional;

/* JADX INFO: loaded from: classes2.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Class f26471a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object f26472b;

    static {
        try {
            try {
                Optional.class.getMethod("stream", new Class[0]);
            } catch (NoSuchMethodException unused) {
                Constructor declaredConstructor = MethodHandles.Lookup.class.getDeclaredConstructor(Class.class);
                if (!declaredConstructor.isAccessible()) {
                    declaredConstructor.setAccessible(true);
                }
            }
        } catch (Throwable unused2) {
        }
    }

    public b(Class cls, Object obj) {
        this.f26471a = cls;
        this.f26472b = obj;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static AccessibleObject a(AccessibleObject accessibleObject) {
        if (accessibleObject == 0) {
            return null;
        }
        if (accessibleObject instanceof Member) {
            Member member = (Member) accessibleObject;
            if (Modifier.isPublic(member.getModifiers()) && Modifier.isPublic(member.getDeclaringClass().getModifiers())) {
                return accessibleObject;
            }
        }
        if (!accessibleObject.isAccessible()) {
            accessibleObject.setAccessible(true);
        }
        return accessibleObject;
    }

    public static boolean c(Method method, String str, Class[] clsArr) {
        boolean z2;
        if (!method.getName().equals(str)) {
            return false;
        }
        Class<?>[] parameterTypes = method.getParameterTypes();
        if (parameterTypes.length != clsArr.length) {
            z2 = false;
            break;
        }
        int i6 = 0;
        while (true) {
            if (i6 >= clsArr.length) {
                z2 = true;
                break;
            }
            if (clsArr[i6] != a.class && !g(parameterTypes[i6]).isAssignableFrom(g(clsArr[i6]))) {
                z2 = false;
                break;
            }
            i6++;
        }
        return z2;
    }

    public static b d(Object obj) {
        return new b(obj == null ? Object.class : obj.getClass(), obj);
    }

    public static b e(Object obj, Method method, Object... objArr) {
        try {
            a(method);
            if (method.getReturnType() != Void.TYPE) {
                return d(method.invoke(obj, objArr));
            }
            method.invoke(obj, objArr);
            return d(obj);
        } catch (Exception e3) {
            throw new y(e3);
        }
    }

    public static Class g(Class cls) {
        if (cls == null) {
            return null;
        }
        if (!cls.isPrimitive()) {
            return cls;
        }
        if (Boolean.TYPE == cls) {
            return Boolean.class;
        }
        if (Integer.TYPE == cls) {
            return Integer.class;
        }
        if (Long.TYPE == cls) {
            return Long.class;
        }
        if (Short.TYPE == cls) {
            return Short.class;
        }
        if (Byte.TYPE == cls) {
            return Byte.class;
        }
        if (Double.TYPE == cls) {
            return Double.class;
        }
        if (Float.TYPE == cls) {
            return Float.class;
        }
        if (Character.TYPE == cls) {
            return Character.class;
        }
        return Void.TYPE == cls ? Void.class : cls;
    }

    public final b b(String str, Object... objArr) {
        Method declaredMethod;
        Object obj = this.f26472b;
        Class<?>[] clsArr = new Class[objArr.length];
        for (int i6 = 0; i6 < objArr.length; i6++) {
            Object obj2 = objArr[i6];
            clsArr[i6] = obj2 == null ? a.class : obj2.getClass();
        }
        try {
            Class superclass = this.f26471a;
            try {
                declaredMethod = superclass.getMethod(str, clsArr);
            } catch (NoSuchMethodException unused) {
                do {
                    try {
                        try {
                            declaredMethod = superclass.getDeclaredMethod(str, clsArr);
                        } catch (NoSuchMethodException unused2) {
                            superclass = superclass.getSuperclass();
                            if (superclass == null) {
                                throw new NoSuchMethodException();
                            }
                        }
                    } catch (NoSuchMethodException e3) {
                        throw new y(e3);
                    }
                } while (superclass == null);
                throw new NoSuchMethodException();
            }
            return e(obj, declaredMethod, objArr);
        } catch (NoSuchMethodException unused3) {
            return e(obj, f(str, clsArr), objArr);
        }
    }

    public final boolean equals(Object obj) {
        if (!(obj instanceof b)) {
            return false;
        }
        return this.f26472b.equals(((b) obj).f26472b);
    }

    public final Method f(String str, Class[] clsArr) throws NoSuchMethodException {
        Class cls = this.f26471a;
        for (Method method : cls.getMethods()) {
            if (c(method, str, clsArr)) {
                return method;
            }
        }
        Class superclass = cls;
        do {
            for (Method method2 : superclass.getDeclaredMethods()) {
                if (c(method2, str, clsArr)) {
                    return method2;
                }
            }
            superclass = superclass.getSuperclass();
        } while (superclass != null);
        StringBuilder sbT = e.t("No similar method ", str, " with params ");
        sbT.append(Arrays.toString(clsArr));
        sbT.append(" could be found on type ");
        sbT.append(cls);
        sbT.append(".");
        throw new NoSuchMethodException(sbT.toString());
    }

    public final int hashCode() {
        return this.f26472b.hashCode();
    }

    public final String toString() {
        return String.valueOf(this.f26472b);
    }
}

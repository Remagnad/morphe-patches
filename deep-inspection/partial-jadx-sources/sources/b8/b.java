package b8;

import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.Method;

/* JADX INFO: loaded from: classes.dex */
public final class b extends g.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Method f3638a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Method f3639b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Method f3640c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Method f3641d;

    public b() throws NoSuchMethodException {
        super((com.honeyspace.ui.common.parser.a) null);
        this.f3638a = Class.class.getMethod("isRecord", new Class[0]);
        Method method = Class.class.getMethod("getRecordComponents", new Class[0]);
        this.f3639b = method;
        Class<?> componentType = method.getReturnType().getComponentType();
        this.f3640c = componentType.getMethod("getName", new Class[0]);
        this.f3641d = componentType.getMethod("getType", new Class[0]);
    }

    @Override // g.b
    public final Method d(Class cls, Field field) {
        try {
            return cls.getMethod(field.getName(), new Class[0]);
        } catch (ReflectiveOperationException e3) {
            throw new RuntimeException("Unexpected ReflectiveOperationException occurred (Gson 2.10). To support Java records, reflection is utilized to read out information about records. All these invocations happens after it is established that records exist in the JVM. This exception is unexpected behavior.", e3);
        }
    }

    @Override // g.b
    public final Constructor e(Class cls) {
        try {
            Object[] objArr = (Object[]) this.f3639b.invoke(cls, new Object[0]);
            Class<?>[] clsArr = new Class[objArr.length];
            for (int i6 = 0; i6 < objArr.length; i6++) {
                clsArr[i6] = (Class) this.f3641d.invoke(objArr[i6], new Object[0]);
            }
            return cls.getDeclaredConstructor(clsArr);
        } catch (ReflectiveOperationException e3) {
            throw new RuntimeException("Unexpected ReflectiveOperationException occurred (Gson 2.10). To support Java records, reflection is utilized to read out information about records. All these invocations happens after it is established that records exist in the JVM. This exception is unexpected behavior.", e3);
        }
    }

    @Override // g.b
    public final String[] i(Class cls) {
        try {
            Object[] objArr = (Object[]) this.f3639b.invoke(cls, new Object[0]);
            String[] strArr = new String[objArr.length];
            for (int i6 = 0; i6 < objArr.length; i6++) {
                strArr[i6] = (String) this.f3640c.invoke(objArr[i6], new Object[0]);
            }
            return strArr;
        } catch (ReflectiveOperationException e3) {
            throw new RuntimeException("Unexpected ReflectiveOperationException occurred (Gson 2.10). To support Java records, reflection is utilized to read out information about records. All these invocations happens after it is established that records exist in the JVM. This exception is unexpected behavior.", e3);
        }
    }

    @Override // g.b
    public final boolean m(Class cls) {
        try {
            return ((Boolean) this.f3638a.invoke(cls, new Object[0])).booleanValue();
        } catch (ReflectiveOperationException e3) {
            throw new RuntimeException("Unexpected ReflectiveOperationException occurred (Gson 2.10). To support Java records, reflection is utilized to read out information about records. All these invocations happens after it is established that records exist in the JVM. This exception is unexpected behavior.", e3);
        }
    }
}

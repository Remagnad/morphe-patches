package androidx.datastore.preferences.protobuf;

import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

/* JADX INFO: loaded from: classes.dex */
public abstract class z extends b {
    private static Map<Object, z> defaultInstanceMap = new ConcurrentHashMap();
    protected l1 unknownFields = l1.f1816f;
    protected int memoizedSerializedSize = -1;

    public static z e(Class cls) {
        z zVar = defaultInstanceMap.get(cls);
        if (zVar == null) {
            try {
                Class.forName(cls.getName(), true, cls.getClassLoader());
                zVar = defaultInstanceMap.get(cls);
            } catch (ClassNotFoundException e3) {
                throw new IllegalStateException("Class initialization cannot fail.", e3);
            }
        }
        if (zVar == null) {
            zVar = (z) ((z) u1.a(cls)).d(y.GET_DEFAULT_INSTANCE);
            if (zVar == null) {
                throw new IllegalStateException();
            }
            defaultInstanceMap.put(cls, zVar);
        }
        return zVar;
    }

    public static Object f(Object obj, Method method, Object... objArr) {
        try {
            return method.invoke(obj, objArr);
        } catch (IllegalAccessException e3) {
            throw new RuntimeException("Couldn't use Java reflection to implement protocol message reflection.", e3);
        } catch (InvocationTargetException e10) {
            Throwable cause = e10.getCause();
            if (cause instanceof RuntimeException) {
                throw ((RuntimeException) cause);
            }
            if (cause instanceof Error) {
                throw ((Error) cause);
            }
            throw new RuntimeException("Unexpected exception thrown by generated accessor method.", cause);
        }
    }

    public static void h(Class cls, z zVar) {
        defaultInstanceMap.put(cls, zVar);
    }

    @Override // androidx.datastore.preferences.protobuf.b
    public final int a() {
        if (this.memoizedSerializedSize == -1) {
            z0 z0Var = z0.f1901c;
            z0Var.getClass();
            this.memoizedSerializedSize = z0Var.a(getClass()).g(this);
        }
        return this.memoizedSerializedSize;
    }

    @Override // androidx.datastore.preferences.protobuf.b
    public final void c(o oVar) {
        z0 z0Var = z0.f1901c;
        z0Var.getClass();
        d1 d1VarA = z0Var.a(getClass());
        j4.c cVar = oVar.f1834c;
        if (cVar == null) {
            cVar = new j4.c(oVar);
        }
        d1VarA.b(this, cVar);
    }

    public abstract Object d(y yVar);

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!((z) d(y.GET_DEFAULT_INSTANCE)).getClass().isInstance(obj)) {
            return false;
        }
        z0 z0Var = z0.f1901c;
        z0Var.getClass();
        return z0Var.a(getClass()).f(this, (z) obj);
    }

    public final boolean g() {
        byte bByteValue = ((Byte) d(y.GET_MEMOIZED_IS_INITIALIZED)).byteValue();
        if (bByteValue == 1) {
            return true;
        }
        if (bByteValue == 0) {
            return false;
        }
        z0 z0Var = z0.f1901c;
        z0Var.getClass();
        boolean zE = z0Var.a(getClass()).e(this);
        d(y.SET_MEMOIZED_IS_INITIALIZED);
        return zE;
    }

    public final int hashCode() {
        int i6 = this.memoizedHashCode;
        if (i6 != 0) {
            return i6;
        }
        z0 z0Var = z0.f1901c;
        z0Var.getClass();
        int i10 = z0Var.a(getClass()).i(this);
        this.memoizedHashCode = i10;
        return i10;
    }

    public final String toString() {
        String string = super.toString();
        StringBuilder sb2 = new StringBuilder();
        sb2.append("# ");
        sb2.append(string);
        t0.g(this, sb2, 0);
        return sb2.toString();
    }
}

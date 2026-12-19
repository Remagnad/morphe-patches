package y7;

import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.Collections;
import java.util.HashMap;
import java.util.Map;
import u7.b;

/* JADX INFO: loaded from: classes.dex */
public abstract class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Map f25970a = Collections.synchronizedMap(new HashMap());

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final HashMap f25971b;

    static {
        HashMap map = new HashMap();
        map.put(Boolean.TYPE, Boolean.class);
        map.put(Integer.TYPE, Integer.class);
        map.put(Byte.TYPE, Byte.class);
        map.put(Long.TYPE, Long.class);
        map.put(Short.TYPE, Short.class);
        map.put(Float.TYPE, Float.class);
        map.put(Double.TYPE, Double.class);
        map.put(Character.TYPE, Character.class);
        f25971b = new HashMap();
        for (Map.Entry entry : map.entrySet()) {
            b bVarA = b.a((Class) entry.getKey());
            b bVarA2 = b.a((Class) entry.getValue());
            f25971b.put(bVarA, bVarA2.b(bVarA2, "valueOf", bVarA));
        }
        HashMap map2 = new HashMap();
        map2.put(Boolean.TYPE, b.a(Boolean.class).b(b.f23688d, "booleanValue", new b[0]));
        map2.put(Integer.TYPE, b.a(Integer.class).b(b.f23693i, "intValue", new b[0]));
        map2.put(Byte.TYPE, b.a(Byte.class).b(b.f23689e, "byteValue", new b[0]));
        map2.put(Long.TYPE, b.a(Long.class).b(b.f23694j, "longValue", new b[0]));
        map2.put(Short.TYPE, b.a(Short.class).b(b.f23695k, "shortValue", new b[0]));
        map2.put(Float.TYPE, b.a(Float.class).b(b.f23692h, "floatValue", new b[0]));
        map2.put(Double.TYPE, b.a(Double.class).b(b.f23691g, "doubleValue", new b[0]));
        map2.put(Character.TYPE, b.a(Character.class).b(b.f23690f, "charValue", new b[0]));
    }

    public static Object a(Object obj, Method method, Object... objArr) throws Throwable {
        try {
            return obj.getClass().getMethod("super$" + method.getName() + "$" + method.getReturnType().getName().replace('.', '_').replace('[', '_').replace(';', '_'), method.getParameterTypes()).invoke(obj, objArr);
        } catch (InvocationTargetException e3) {
            throw e3.getCause();
        }
    }
}

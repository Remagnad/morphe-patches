package ck;

import android.util.Log;
import java.lang.reflect.InvocationHandler;
import java.lang.reflect.Method;
import k.d;

/* JADX INFO: loaded from: classes2.dex */
public final class a implements InvocationHandler {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ d f4641a;

    public a(d dVar) {
        this.f4641a = dVar;
    }

    @Override // java.lang.reflect.InvocationHandler
    public final Object invoke(Object obj, Method method, Object[] objArr) {
        boolean zEquals = "hashCode".equals(method.getName());
        d dVar = this.f4641a;
        if (!zEquals) {
            return dVar.g(obj, method, objArr);
        }
        Log.i("Edge.AbstractProxyReflection", "Create reflection hash code : " + ((String) dVar.f15877a));
        Object obj2 = dVar.f15879c;
        String[] strArr = new String[0];
        ThreadLocal threadLocal = yn.a.f26181c;
        Object[] objArr2 = new Object[0];
        if (!(obj2 != null)) {
            throw new IllegalArgumentException(String.format("The object to build a hash code for must not be null", objArr2));
        }
        yn.a aVar = new yn.a();
        Class<?> superclass = obj2.getClass();
        yn.a.b(obj2, superclass, aVar, strArr);
        while (superclass.getSuperclass() != null) {
            superclass = superclass.getSuperclass();
            yn.a.b(obj2, superclass, aVar, strArr);
        }
        return Integer.valueOf(aVar.f26183b);
    }
}

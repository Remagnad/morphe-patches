package un;

import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;
import java.util.List;
import javax.net.ssl.SSLSocket;

/* JADX INFO: loaded from: classes2.dex */
public final class g extends h {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Method f24153c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Method f24154d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Method f24155e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final Class f24156f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final Class f24157g;

    public g(Method method, Method method2, Method method3, Class cls, Class cls2) {
        this.f24153c = method;
        this.f24154d = method2;
        this.f24155e = method3;
        this.f24156f = cls;
        this.f24157g = cls2;
    }

    @Override // un.h
    public final void a(SSLSocket sSLSocket) {
        try {
            this.f24155e.invoke(null, sSLSocket);
        } catch (IllegalAccessException | InvocationTargetException e3) {
            throw on.c.a("unable to remove alpn", e3);
        }
    }

    @Override // un.h
    public final void f(SSLSocket sSLSocket, String str, List list) {
        try {
            this.f24153c.invoke(null, sSLSocket, Proxy.newProxyInstance(h.class.getClassLoader(), new Class[]{this.f24156f, this.f24157g}, new f(h.b(list))));
        } catch (IllegalAccessException | InvocationTargetException e3) {
            throw on.c.a("unable to set alpn", e3);
        }
    }

    @Override // un.h
    public final String i(SSLSocket sSLSocket) {
        try {
            f fVar = (f) Proxy.getInvocationHandler(this.f24154d.invoke(null, sSLSocket));
            boolean z2 = fVar.f24151b;
            if (!z2 && fVar.f24152c == null) {
                h.f24158a.l(4, "ALPN callback dropped: HTTP/2 is disabled. Is alpn-boot on the boot class path?", null);
                return null;
            }
            if (z2) {
                return null;
            }
            return fVar.f24152c;
        } catch (IllegalAccessException | InvocationTargetException e3) {
            throw on.c.a("unable to get selected protocol", e3);
        }
    }
}

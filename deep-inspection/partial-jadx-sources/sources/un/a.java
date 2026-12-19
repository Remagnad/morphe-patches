package un;

import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.security.cert.X509Certificate;
import java.util.List;
import javax.net.ssl.SSLPeerUnverifiedException;
import xn.s;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends s {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final Object f24139l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final Method f24140m;

    public a(Object obj, Method method) {
        this.f24139l = obj;
        this.f24140m = method;
    }

    public final boolean equals(Object obj) {
        return obj instanceof a;
    }

    public final int hashCode() {
        return 0;
    }

    @Override // xn.s
    public final List k(String str, List list) throws SSLPeerUnverifiedException {
        try {
            return (List) this.f24140m.invoke(this.f24139l, (X509Certificate[]) list.toArray(new X509Certificate[list.size()]), "RSA", str);
        } catch (IllegalAccessException e3) {
            throw new AssertionError(e3);
        } catch (InvocationTargetException e10) {
            SSLPeerUnverifiedException sSLPeerUnverifiedException = new SSLPeerUnverifiedException(e10.getMessage());
            sSLPeerUnverifiedException.initCause(e10);
            throw sSLPeerUnverifiedException;
        }
    }
}

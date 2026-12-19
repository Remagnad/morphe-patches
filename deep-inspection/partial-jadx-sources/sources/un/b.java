package un;

import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.security.cert.TrustAnchor;
import java.security.cert.X509Certificate;
import javax.net.ssl.X509TrustManager;

/* JADX INFO: loaded from: classes2.dex */
public final class b implements wn.d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final X509TrustManager f24141a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Method f24142b;

    public b(X509TrustManager x509TrustManager, Method method) {
        this.f24142b = method;
        this.f24141a = x509TrustManager;
    }

    @Override // wn.d
    public final X509Certificate a(X509Certificate x509Certificate) {
        try {
            TrustAnchor trustAnchor = (TrustAnchor) this.f24142b.invoke(this.f24141a, x509Certificate);
            if (trustAnchor != null) {
                return trustAnchor.getTrustedCert();
            }
        } catch (IllegalAccessException e3) {
            throw on.c.a("unable to get issues and signature", e3);
        } catch (InvocationTargetException unused) {
        }
        return null;
    }

    public final boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof b)) {
            return false;
        }
        b bVar = (b) obj;
        return this.f24141a.equals(bVar.f24141a) && this.f24142b.equals(bVar.f24142b);
    }

    public final int hashCode() {
        return (this.f24142b.hashCode() * 31) + this.f24141a.hashCode();
    }
}

package nn;

import java.net.ProxySelector;
import java.security.GeneralSecurityException;
import java.security.KeyStore;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;
import javax.net.SocketFactory;
import javax.net.ssl.SSLContext;
import javax.net.ssl.SSLSocketFactory;
import javax.net.ssl.TrustManager;
import javax.net.ssl.TrustManagerFactory;
import javax.net.ssl.X509TrustManager;

/* JADX INFO: loaded from: classes2.dex */
public final class t implements Cloneable {
    public static final List E = on.c.n(u.HTTP_2, u.HTTP_1_1);
    public static final List F = on.c.n(i.f18408e, i.f18409f);
    public final int A;
    public final int B;
    public final int C;
    public final int D;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final l f18474e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final List f18475h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final List f18476i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final List f18477j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final List f18478k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final r6.c f18479l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final ProxySelector f18480m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final qh.a f18481n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final SocketFactory f18482o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final SSLSocketFactory f18483p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final xn.s f18484q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final wn.c f18485r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final f f18486s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final qh.a f18487t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final qh.a f18488u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final h f18489v;
    public final qh.a w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final boolean f18490x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final boolean f18491y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final boolean f18492z;

    static {
        qh.a.f20936h = new qh.a();
    }

    public t(s sVar) {
        boolean z2;
        this.f18474e = sVar.f18452a;
        this.f18475h = sVar.f18453b;
        List list = sVar.f18454c;
        this.f18476i = list;
        this.f18477j = on.c.m(sVar.f18455d);
        this.f18478k = on.c.m(sVar.f18456e);
        this.f18479l = sVar.f18457f;
        this.f18480m = sVar.f18458g;
        this.f18481n = sVar.f18459h;
        this.f18482o = sVar.f18460i;
        Iterator it = list.iterator();
        loop0: while (true) {
            z2 = false;
            while (true) {
                if (!it.hasNext()) {
                    break loop0;
                } else {
                    z2 = (z2 || ((i) it.next()).f18410a) ? true : z2;
                }
            }
        }
        if (z2) {
            try {
                TrustManagerFactory trustManagerFactory = TrustManagerFactory.getInstance(TrustManagerFactory.getDefaultAlgorithm());
                trustManagerFactory.init((KeyStore) null);
                TrustManager[] trustManagers = trustManagerFactory.getTrustManagers();
                if (trustManagers.length == 1) {
                    TrustManager trustManager = trustManagers[0];
                    if (trustManager instanceof X509TrustManager) {
                        X509TrustManager x509TrustManager = (X509TrustManager) trustManager;
                        try {
                            un.h hVar = un.h.f24158a;
                            SSLContext sSLContextH = hVar.h();
                            sSLContextH.init(null, new TrustManager[]{x509TrustManager}, null);
                            this.f18483p = sSLContextH.getSocketFactory();
                            this.f18484q = hVar.c(x509TrustManager);
                        } catch (GeneralSecurityException e3) {
                            throw on.c.a("No System TLS", e3);
                        }
                    }
                }
                throw new IllegalStateException("Unexpected default trust managers:" + Arrays.toString(trustManagers));
            } catch (GeneralSecurityException e10) {
                throw on.c.a("No System TLS", e10);
            }
        }
        this.f18483p = null;
        this.f18484q = null;
        SSLSocketFactory sSLSocketFactory = this.f18483p;
        if (sSLSocketFactory != null) {
            un.h.f24158a.e(sSLSocketFactory);
        }
        this.f18485r = sVar.f18461j;
        xn.s sVar2 = this.f18484q;
        f fVar = sVar.f18462k;
        this.f18486s = on.c.j(fVar.f18379b, sVar2) ? fVar : new f(fVar.f18378a, sVar2);
        this.f18487t = sVar.f18463l;
        this.f18488u = sVar.f18464m;
        this.f18489v = sVar.f18465n;
        this.w = sVar.f18466o;
        this.f18490x = sVar.f18467p;
        this.f18491y = sVar.f18468q;
        this.f18492z = sVar.f18469r;
        this.A = sVar.f18470s;
        this.B = sVar.f18471t;
        this.C = sVar.f18472u;
        this.D = sVar.f18473v;
        if (this.f18477j.contains(null)) {
            throw new IllegalStateException("Null interceptor: " + this.f18477j);
        }
        if (this.f18478k.contains(null)) {
            throw new IllegalStateException("Null network interceptor: " + this.f18478k);
        }
    }
}

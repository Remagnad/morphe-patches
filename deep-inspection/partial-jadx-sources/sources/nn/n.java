package nn;

import java.io.IOException;
import java.security.cert.Certificate;
import java.util.Collections;
import java.util.List;
import javax.net.ssl.SSLPeerUnverifiedException;
import javax.net.ssl.SSLSession;

/* JADX INFO: loaded from: classes2.dex */
public final class n {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final e0 f18433a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final g f18434b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final List f18435c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final List f18436d;

    public n(e0 e0Var, g gVar, List list, List list2) {
        this.f18433a = e0Var;
        this.f18434b = gVar;
        this.f18435c = list;
        this.f18436d = list2;
    }

    public static n a(SSLSession sSLSession) throws IOException {
        Certificate[] peerCertificates;
        String cipherSuite = sSLSession.getCipherSuite();
        if (cipherSuite == null) {
            throw new IllegalStateException("cipherSuite == null");
        }
        if ("SSL_NULL_WITH_NULL_NULL".equals(cipherSuite)) {
            throw new IOException("cipherSuite == SSL_NULL_WITH_NULL_NULL");
        }
        g gVarA = g.a(cipherSuite);
        String protocol = sSLSession.getProtocol();
        if (protocol == null) {
            throw new IllegalStateException("tlsVersion == null");
        }
        if ("NONE".equals(protocol)) {
            throw new IOException("tlsVersion == NONE");
        }
        e0 e0VarA = e0.a(protocol);
        try {
            peerCertificates = sSLSession.getPeerCertificates();
        } catch (SSLPeerUnverifiedException unused) {
            peerCertificates = null;
        }
        List listN = peerCertificates != null ? on.c.n(peerCertificates) : Collections.emptyList();
        Certificate[] localCertificates = sSLSession.getLocalCertificates();
        return new n(e0VarA, gVarA, listN, localCertificates != null ? on.c.n(localCertificates) : Collections.emptyList());
    }

    public final boolean equals(Object obj) {
        if (!(obj instanceof n)) {
            return false;
        }
        n nVar = (n) obj;
        return this.f18433a.equals(nVar.f18433a) && this.f18434b.equals(nVar.f18434b) && this.f18435c.equals(nVar.f18435c) && this.f18436d.equals(nVar.f18436d);
    }

    public final int hashCode() {
        return this.f18436d.hashCode() + ((this.f18435c.hashCode() + ((this.f18434b.hashCode() + ((this.f18433a.hashCode() + 527) * 31)) * 31)) * 31);
    }
}

package wn;

import java.security.GeneralSecurityException;
import java.security.cert.X509Certificate;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import javax.net.ssl.SSLPeerUnverifiedException;
import xn.s;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends s {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final d f25121l;

    public a(d dVar) {
        this.f25121l = dVar;
    }

    public final boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        return (obj instanceof a) && ((a) obj).f25121l.equals(this.f25121l);
    }

    public final int hashCode() {
        return this.f25121l.hashCode();
    }

    @Override // xn.s
    public final List k(String str, List list) throws SSLPeerUnverifiedException {
        X509Certificate x509Certificate;
        boolean z2;
        boolean z3;
        ArrayDeque arrayDeque = new ArrayDeque(list);
        ArrayList arrayList = new ArrayList();
        arrayList.add(arrayDeque.removeFirst());
        boolean z9 = false;
        for (int i6 = 0; i6 < 9; i6++) {
            X509Certificate x509Certificate2 = (X509Certificate) arrayList.get(arrayList.size() - 1);
            X509Certificate x509CertificateA = this.f25121l.a(x509Certificate2);
            if (x509CertificateA != null) {
                if (arrayList.size() > 1 || !x509Certificate2.equals(x509CertificateA)) {
                    arrayList.add(x509CertificateA);
                }
                if (x509CertificateA.getIssuerDN().equals(x509CertificateA.getSubjectDN())) {
                    try {
                        x509CertificateA.verify(x509CertificateA.getPublicKey());
                        z3 = true;
                    } catch (GeneralSecurityException unused) {
                        z3 = false;
                    }
                } else {
                    z3 = false;
                }
                if (z3) {
                    return arrayList;
                }
                z9 = true;
            } else {
                Iterator it = arrayDeque.iterator();
                do {
                    if (!it.hasNext()) {
                        if (z9) {
                            return arrayList;
                        }
                        throw new SSLPeerUnverifiedException("Failed to find a trusted cert that signed " + x509Certificate2);
                    }
                    x509Certificate = (X509Certificate) it.next();
                    if (x509Certificate2.getIssuerDN().equals(x509Certificate.getSubjectDN())) {
                        try {
                            x509Certificate2.verify(x509Certificate.getPublicKey());
                            z2 = true;
                        } catch (GeneralSecurityException unused2) {
                            z2 = false;
                        }
                    } else {
                        z2 = false;
                    }
                } while (!z2);
                it.remove();
                arrayList.add(x509Certificate);
            }
        }
        throw new SSLPeerUnverifiedException("Certificate chain too long: " + arrayList);
    }
}

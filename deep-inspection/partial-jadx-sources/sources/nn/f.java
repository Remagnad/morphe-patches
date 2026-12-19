package nn;

import com.honeyspace.sdk.source.entity.PairAppsItem;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.security.cert.X509Certificate;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;
import javax.net.ssl.SSLPeerUnverifiedException;

/* JADX INFO: loaded from: classes2.dex */
public final class f {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final f f18377c = new f(new LinkedHashSet(new ArrayList()), null);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Set f18378a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final xn.s f18379b;

    public f(Set set, xn.s sVar) {
        this.f18378a = set;
        this.f18379b = sVar;
    }

    public static String b(X509Certificate x509Certificate) {
        if (!(x509Certificate instanceof X509Certificate)) {
            throw new IllegalArgumentException("Certificate pinning requires X509 certificates");
        }
        StringBuilder sb2 = new StringBuilder("sha256/");
        try {
            sb2.append(xn.i.g(MessageDigest.getInstance("SHA-256").digest(xn.i.g(x509Certificate.getPublicKey().getEncoded()).f25773e)).a());
            return sb2.toString();
        } catch (NoSuchAlgorithmException e3) {
            throw new AssertionError(e3);
        }
    }

    public final void a(String str, List list) throws SSLPeerUnverifiedException {
        List listEmptyList = Collections.emptyList();
        Iterator it = this.f18378a.iterator();
        if (it.hasNext()) {
            android.support.v4.media.e.w(it.next());
            throw null;
        }
        if (listEmptyList.isEmpty()) {
            return;
        }
        xn.s sVar = this.f18379b;
        if (sVar != null) {
            list = sVar.k(str, list);
        }
        int size = list.size();
        for (int i6 = 0; i6 < size; i6++) {
            if (listEmptyList.size() > 0) {
                android.support.v4.media.e.w(listEmptyList.get(0));
                throw null;
            }
        }
        StringBuilder sb2 = new StringBuilder("Certificate pinning failure!\n  Peer certificate chain:");
        int size2 = list.size();
        for (int i10 = 0; i10 < size2; i10++) {
            X509Certificate x509Certificate = (X509Certificate) list.get(i10);
            sb2.append("\n    ");
            sb2.append(b(x509Certificate));
            sb2.append(": ");
            sb2.append(x509Certificate.getSubjectDN().getName());
        }
        sb2.append("\n  Pinned certificates for ");
        sb2.append(str);
        sb2.append(PairAppsItem.DELIMITER_USER_ID);
        int size3 = listEmptyList.size();
        for (int i11 = 0; i11 < size3; i11++) {
            android.support.v4.media.e.w(listEmptyList.get(i11));
            sb2.append("\n    null");
        }
        throw new SSLPeerUnverifiedException(sb2.toString());
    }

    public final boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (obj instanceof f) {
            f fVar = (f) obj;
            if (on.c.j(this.f18379b, fVar.f18379b) && this.f18378a.equals(fVar.f18378a)) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        xn.s sVar = this.f18379b;
        return this.f18378a.hashCode() + ((sVar != null ? sVar.hashCode() : 0) * 31);
    }
}

package nn;

import androidx.appcompat.widget.v4;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import java.net.Proxy;
import java.net.ProxySelector;
import java.util.List;
import javax.net.SocketFactory;
import javax.net.ssl.HostnameVerifier;
import javax.net.ssl.SSLSocketFactory;

/* JADX INFO: loaded from: classes2.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final p f18323a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final m f18324b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final SocketFactory f18325c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final b f18326d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final List f18327e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final List f18328f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final ProxySelector f18329g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Proxy f18330h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final SSLSocketFactory f18331i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final HostnameVerifier f18332j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final f f18333k;

    public a(String str, int i6, qh.a aVar, SocketFactory socketFactory, SSLSocketFactory sSLSocketFactory, wn.c cVar, f fVar, qh.a aVar2, List list, List list2, ProxySelector proxySelector) {
        v4 v4Var = new v4();
        String str2 = sSLSocketFactory != null ? "https" : "http";
        if (str2.equalsIgnoreCase("http")) {
            v4Var.f1338c = "http";
        } else {
            if (!str2.equalsIgnoreCase("https")) {
                throw new IllegalArgumentException("unexpected scheme: ".concat(str2));
            }
            v4Var.f1338c = "https";
        }
        if (str == null) {
            throw new NullPointerException("host == null");
        }
        String strC = on.c.c(p.i(str, 0, false, str.length()));
        if (strC == null) {
            throw new IllegalArgumentException("unexpected host: ".concat(str));
        }
        v4Var.f1341f = strC;
        if (i6 <= 0 || i6 > 65535) {
            throw new IllegalArgumentException(android.support.v4.media.e.l("unexpected port: ", i6));
        }
        v4Var.f1337b = i6;
        this.f18323a = v4Var.a();
        if (aVar == null) {
            throw new NullPointerException("dns == null");
        }
        this.f18324b = aVar;
        if (socketFactory == null) {
            throw new NullPointerException("socketFactory == null");
        }
        this.f18325c = socketFactory;
        if (aVar2 == null) {
            throw new NullPointerException("proxyAuthenticator == null");
        }
        this.f18326d = aVar2;
        if (list == null) {
            throw new NullPointerException("protocols == null");
        }
        this.f18327e = on.c.m(list);
        if (list2 == null) {
            throw new NullPointerException("connectionSpecs == null");
        }
        this.f18328f = on.c.m(list2);
        if (proxySelector == null) {
            throw new NullPointerException("proxySelector == null");
        }
        this.f18329g = proxySelector;
        this.f18330h = null;
        this.f18331i = sSLSocketFactory;
        this.f18332j = cVar;
        this.f18333k = fVar;
    }

    public final boolean a(a aVar) {
        return this.f18324b.equals(aVar.f18324b) && this.f18326d.equals(aVar.f18326d) && this.f18327e.equals(aVar.f18327e) && this.f18328f.equals(aVar.f18328f) && this.f18329g.equals(aVar.f18329g) && on.c.j(this.f18330h, aVar.f18330h) && on.c.j(this.f18331i, aVar.f18331i) && on.c.j(this.f18332j, aVar.f18332j) && on.c.j(this.f18333k, aVar.f18333k) && this.f18323a.f18443e == aVar.f18323a.f18443e;
    }

    public final boolean equals(Object obj) {
        if (obj instanceof a) {
            a aVar = (a) obj;
            if (this.f18323a.equals(aVar.f18323a) && a(aVar)) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        int iHashCode = (this.f18329g.hashCode() + ((this.f18328f.hashCode() + ((this.f18327e.hashCode() + ((this.f18326d.hashCode() + ((this.f18324b.hashCode() + ((this.f18323a.hashCode() + 527) * 31)) * 31)) * 31)) * 31)) * 31)) * 31;
        Proxy proxy = this.f18330h;
        int iHashCode2 = (iHashCode + (proxy != null ? proxy.hashCode() : 0)) * 31;
        SSLSocketFactory sSLSocketFactory = this.f18331i;
        int iHashCode3 = (iHashCode2 + (sSLSocketFactory != null ? sSLSocketFactory.hashCode() : 0)) * 31;
        HostnameVerifier hostnameVerifier = this.f18332j;
        int iHashCode4 = (iHashCode3 + (hostnameVerifier != null ? hostnameVerifier.hashCode() : 0)) * 31;
        f fVar = this.f18333k;
        return iHashCode4 + (fVar != null ? fVar.hashCode() : 0);
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("Address{");
        p pVar = this.f18323a;
        sb2.append(pVar.f18442d);
        sb2.append(PairAppsItem.DELIMITER_USER_ID);
        sb2.append(pVar.f18443e);
        Proxy proxy = this.f18330h;
        if (proxy != null) {
            sb2.append(", proxy=");
            sb2.append(proxy);
        } else {
            sb2.append(", proxySelector=");
            sb2.append(this.f18329g);
        }
        sb2.append("}");
        return sb2.toString();
    }
}

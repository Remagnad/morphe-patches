package nn;

import java.net.InetSocketAddress;
import java.net.Proxy;

/* JADX INFO: loaded from: classes2.dex */
public final class d0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final a f18367a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Proxy f18368b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final InetSocketAddress f18369c;

    public d0(a aVar, Proxy proxy, InetSocketAddress inetSocketAddress) {
        if (aVar == null) {
            throw new NullPointerException("address == null");
        }
        if (inetSocketAddress == null) {
            throw new NullPointerException("inetSocketAddress == null");
        }
        this.f18367a = aVar;
        this.f18368b = proxy;
        this.f18369c = inetSocketAddress;
    }

    public final boolean equals(Object obj) {
        if (obj instanceof d0) {
            d0 d0Var = (d0) obj;
            if (d0Var.f18367a.equals(this.f18367a) && d0Var.f18368b.equals(this.f18368b) && d0Var.f18369c.equals(this.f18369c)) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        return this.f18369c.hashCode() + ((this.f18368b.hashCode() + ((this.f18367a.hashCode() + 527) * 31)) * 31);
    }

    public final String toString() {
        return "Route{" + this.f18369c + "}";
    }
}

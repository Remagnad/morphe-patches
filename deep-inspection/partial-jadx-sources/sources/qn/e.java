package qn;

import androidx.appcompat.widget.v4;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import java.io.IOException;
import java.lang.ref.Reference;
import java.net.InetAddress;
import java.net.InetSocketAddress;
import java.net.Proxy;
import java.net.Socket;
import java.net.SocketAddress;
import java.net.SocketException;
import java.net.SocketTimeoutException;
import java.net.UnknownHostException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.NoSuchElementException;
import java.util.Set;
import nn.d0;
import nn.h;
import nn.p;
import nn.x;
import tn.u;

/* JADX INFO: loaded from: classes2.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final nn.a f21057a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public r5.d f21058b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public d0 f21059c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final h f21060d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final x f21061e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final qh.a f21062f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final Object f21063g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final v4 f21064h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f21065i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public b f21066j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f21067k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f21068l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f21069m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public rn.d f21070n;

    public e(h hVar, nn.a aVar, x xVar, qh.a aVar2, Object obj) {
        this.f21060d = hVar;
        this.f21057a = aVar;
        this.f21061e = xVar;
        this.f21062f = aVar2;
        qh.a.f20936h.getClass();
        this.f21064h = new v4(aVar, hVar.f18406e, xVar, aVar2);
        this.f21063g = obj;
    }

    public final void a(b bVar, boolean z2) {
        if (this.f21066j != null) {
            throw new IllegalStateException();
        }
        this.f21066j = bVar;
        this.f21067k = z2;
        bVar.f21052n.add(new d(this, this.f21063g));
    }

    public final synchronized b b() {
        return this.f21066j;
    }

    /* JADX WARN: Code duplicated, block: B:33:0x006f  */
    public final Socket c(boolean z2, boolean z3, boolean z9) {
        Socket socket;
        if (z9) {
            this.f21070n = null;
        }
        boolean z10 = true;
        if (z3) {
            this.f21068l = true;
        }
        b bVar = this.f21066j;
        if (bVar == null) {
            return null;
        }
        if (z2) {
            bVar.f21049k = true;
        }
        if (this.f21070n != null) {
            return null;
        }
        if (!this.f21068l && !bVar.f21049k) {
            return null;
        }
        ArrayList arrayList = bVar.f21052n;
        int size = arrayList.size();
        for (int i6 = 0; i6 < size; i6++) {
            if (((Reference) arrayList.get(i6)).get() == this) {
                arrayList.remove(i6);
                if (this.f21066j.f21052n.isEmpty()) {
                    this.f21066j.f21053o = System.nanoTime();
                    qh.a aVar = qh.a.f20936h;
                    b bVar2 = this.f21066j;
                    aVar.getClass();
                    h hVar = this.f21060d;
                    hVar.getClass();
                    if (bVar2.f21049k || hVar.f18402a == 0) {
                        hVar.f18405d.remove(bVar2);
                    } else {
                        hVar.notifyAll();
                        z10 = false;
                    }
                    if (z10) {
                        socket = this.f21066j.f21043e;
                    } else {
                        socket = null;
                    }
                } else {
                    socket = null;
                }
                this.f21066j = null;
                return socket;
            }
        }
        throw new IllegalStateException();
    }

    /* JADX WARN: Code duplicated, block: B:133:0x0279  */
    public final b d(int i6, int i10, int i11, boolean z2) throws Throwable {
        b bVar;
        Socket socketC;
        b bVar2;
        boolean z3;
        d0 d0Var;
        boolean z9;
        Socket socketS;
        String hostName;
        int port;
        boolean zContains;
        synchronized (this.f21060d) {
            if (this.f21068l) {
                throw new IllegalStateException("released");
            }
            if (this.f21070n != null) {
                throw new IllegalStateException("codec != null");
            }
            if (this.f21069m) {
                throw new IOException("Canceled");
            }
            bVar = this.f21066j;
            socketC = (bVar == null || !bVar.f21049k) ? null : c(false, false, true);
            bVar2 = this.f21066j;
            if (bVar2 != null) {
                bVar = null;
            } else {
                bVar2 = null;
            }
            if (!this.f21067k) {
                bVar = null;
            }
            if (bVar2 == null) {
                qh.a aVar = qh.a.f20936h;
                h hVar = this.f21060d;
                nn.a aVar2 = this.f21057a;
                aVar.getClass();
                qh.a.u(hVar, aVar2, this, null);
                b bVar3 = this.f21066j;
                if (bVar3 != null) {
                    bVar2 = bVar3;
                    z3 = true;
                } else {
                    d0Var = this.f21059c;
                    z3 = false;
                }
            } else {
                z3 = false;
            }
            d0Var = null;
        }
        on.c.e(socketC);
        if (bVar != null) {
            this.f21062f.getClass();
        }
        if (z3) {
            this.f21062f.getClass();
        }
        if (bVar2 != null) {
            this.f21059c = this.f21066j.f21041c;
            return bVar2;
        }
        if (d0Var != null) {
            z9 = false;
        } else {
            r5.d dVar = this.f21058b;
            if (dVar != null) {
                if (dVar.f21202b < dVar.f21201a.size()) {
                    z9 = false;
                }
            }
            v4 v4Var = this.f21064h;
            if (!((v4Var.f1337b < ((List) v4Var.f1342g).size()) || !((List) v4Var.f1344i).isEmpty())) {
                throw new NoSuchElementException();
            }
            ArrayList arrayList = new ArrayList();
            do {
                if (!(v4Var.f1337b < ((List) v4Var.f1342g).size())) {
                    break;
                }
                if (!(v4Var.f1337b < ((List) v4Var.f1342g).size())) {
                    throw new SocketException("No route to " + ((nn.a) v4Var.f1338c).f18323a.f18442d + "; exhausted proxy configurations: " + ((List) v4Var.f1342g));
                }
                List list = (List) v4Var.f1342g;
                int i12 = v4Var.f1337b;
                v4Var.f1337b = i12 + 1;
                Proxy proxy = (Proxy) list.get(i12);
                v4Var.f1343h = new ArrayList();
                if (proxy.type() == Proxy.Type.DIRECT || proxy.type() == Proxy.Type.SOCKS) {
                    p pVar = ((nn.a) v4Var.f1338c).f18323a;
                    hostName = pVar.f18442d;
                    port = pVar.f18443e;
                } else {
                    SocketAddress socketAddressAddress = proxy.address();
                    if (!(socketAddressAddress instanceof InetSocketAddress)) {
                        throw new IllegalArgumentException("Proxy.address() is not an InetSocketAddress: " + socketAddressAddress.getClass());
                    }
                    InetSocketAddress inetSocketAddress = (InetSocketAddress) socketAddressAddress;
                    InetAddress address = inetSocketAddress.getAddress();
                    hostName = address == null ? inetSocketAddress.getHostName() : address.getHostAddress();
                    port = inetSocketAddress.getPort();
                }
                if (port < 1 || port > 65535) {
                    throw new SocketException("No route to " + hostName + PairAppsItem.DELIMITER_USER_ID + port + "; port is out of range");
                }
                if (proxy.type() == Proxy.Type.SOCKS) {
                    ((List) v4Var.f1343h).add(InetSocketAddress.createUnresolved(hostName, port));
                } else {
                    ((qh.a) v4Var.f1341f).getClass();
                    ((qh.a) ((nn.a) v4Var.f1338c).f18324b).getClass();
                    if (hostName == null) {
                        throw new UnknownHostException("hostname == null");
                    }
                    try {
                        List listAsList = Arrays.asList(InetAddress.getAllByName(hostName));
                        if (listAsList.isEmpty()) {
                            throw new UnknownHostException(((nn.a) v4Var.f1338c).f18324b + " returned no addresses for " + hostName);
                        }
                        ((qh.a) v4Var.f1341f).getClass();
                        int size = listAsList.size();
                        for (int i13 = 0; i13 < size; i13++) {
                            ((List) v4Var.f1343h).add(new InetSocketAddress((InetAddress) listAsList.get(i13), port));
                        }
                    } catch (NullPointerException e3) {
                        UnknownHostException unknownHostException = new UnknownHostException("Broken system behaviour for dns lookup of ".concat(hostName));
                        unknownHostException.initCause(e3);
                        throw unknownHostException;
                    }
                }
                int size2 = ((List) v4Var.f1343h).size();
                for (int i14 = 0; i14 < size2; i14++) {
                    d0 d0Var2 = new d0((nn.a) v4Var.f1338c, proxy, (InetSocketAddress) ((List) v4Var.f1343h).get(i14));
                    r6.c cVar = (r6.c) v4Var.f1339d;
                    synchronized (cVar) {
                        zContains = ((Set) cVar.f21244h).contains(d0Var2);
                    }
                    if (zContains) {
                        ((List) v4Var.f1344i).add(d0Var2);
                    } else {
                        arrayList.add(d0Var2);
                    }
                }
            } while (arrayList.isEmpty());
            if (arrayList.isEmpty()) {
                arrayList.addAll((List) v4Var.f1344i);
                ((List) v4Var.f1344i).clear();
            }
            this.f21058b = new r5.d(arrayList);
            z9 = true;
        }
        synchronized (this.f21060d) {
            if (this.f21069m) {
                throw new IOException("Canceled");
            }
            if (z9) {
                r5.d dVar2 = this.f21058b;
                dVar2.getClass();
                ArrayList arrayList2 = new ArrayList(dVar2.f21201a);
                int size3 = arrayList2.size();
                for (int i15 = 0; i15 < size3; i15++) {
                    d0 d0Var3 = (d0) arrayList2.get(i15);
                    qh.a aVar3 = qh.a.f20936h;
                    h hVar2 = this.f21060d;
                    nn.a aVar4 = this.f21057a;
                    aVar3.getClass();
                    qh.a.u(hVar2, aVar4, this, d0Var3);
                    b bVar4 = this.f21066j;
                    if (bVar4 != null) {
                        this.f21059c = d0Var3;
                        z3 = true;
                        bVar2 = bVar4;
                        break;
                    }
                }
            }
            if (!z3) {
                if (d0Var == null) {
                    r5.d dVar3 = this.f21058b;
                    if (!(dVar3.f21202b < dVar3.f21201a.size())) {
                        throw new NoSuchElementException();
                    }
                    List list2 = dVar3.f21201a;
                    int i16 = dVar3.f21202b;
                    dVar3.f21202b = i16 + 1;
                    d0Var = (d0) list2.get(i16);
                }
                this.f21059c = d0Var;
                this.f21065i = 0;
                bVar2 = new b(this.f21060d, d0Var);
                a(bVar2, false);
            }
        }
        if (z3) {
            this.f21062f.getClass();
            return bVar2;
        }
        bVar2.c(i6, i10, i11, z2, this.f21062f);
        qh.a.f20936h.getClass();
        this.f21060d.f18406e.h(bVar2.f21041c);
        synchronized (this.f21060d) {
            try {
                this.f21067k = true;
                qh.a aVar5 = qh.a.f20936h;
                h hVar3 = this.f21060d;
                aVar5.getClass();
                if (!hVar3.f18407f) {
                    hVar3.f18407f = true;
                    h.f18401g.execute(hVar3.f18404c);
                }
                hVar3.f18405d.add(bVar2);
                if (bVar2.f21046h != null) {
                    qh.a aVar6 = qh.a.f20936h;
                    h hVar4 = this.f21060d;
                    nn.a aVar7 = this.f21057a;
                    aVar6.getClass();
                    socketS = qh.a.s(hVar4, aVar7, this);
                    bVar2 = this.f21066j;
                } else {
                    socketS = null;
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        on.c.e(socketS);
        this.f21062f.getClass();
        return bVar2;
    }

    public final b e(int i6, int i10, int i11, boolean z2, boolean z3) throws Throwable {
        boolean z9;
        boolean z10;
        while (true) {
            b bVarD = d(i6, i10, i11, z2);
            synchronized (this.f21060d) {
                if (bVarD.f21050l == 0) {
                    return bVarD;
                }
                if (bVarD.f21043e.isClosed() || bVarD.f21043e.isInputShutdown() || bVarD.f21043e.isOutputShutdown()) {
                    z9 = false;
                } else {
                    u uVar = bVarD.f21046h;
                    z9 = true;
                    if (uVar != null) {
                        synchronized (uVar) {
                            z10 = uVar.f23436m;
                        }
                        z9 = true ^ z10;
                    } else if (z3) {
                        try {
                            int soTimeout = bVarD.f21043e.getSoTimeout();
                            try {
                                bVarD.f21043e.setSoTimeout(1);
                                if (bVarD.f21047i.q()) {
                                    bVarD.f21043e.setSoTimeout(soTimeout);
                                    z9 = false;
                                } else {
                                    bVarD.f21043e.setSoTimeout(soTimeout);
                                }
                            } catch (Throwable th2) {
                                bVarD.f21043e.setSoTimeout(soTimeout);
                                throw th2;
                            }
                        } catch (SocketTimeoutException unused) {
                        } catch (IOException unused2) {
                        }
                    }
                }
                if (z9) {
                    return bVarD;
                }
                f();
            }
        }
    }

    public final void f() {
        b bVar;
        Socket socketC;
        synchronized (this.f21060d) {
            bVar = this.f21066j;
            socketC = c(true, false, false);
            if (this.f21066j != null) {
                bVar = null;
            }
        }
        on.c.e(socketC);
        if (bVar != null) {
            this.f21062f.getClass();
        }
    }

    public final void g() {
        b bVar;
        Socket socketC;
        synchronized (this.f21060d) {
            bVar = this.f21066j;
            socketC = c(false, true, false);
            if (this.f21066j != null) {
                bVar = null;
            }
        }
        on.c.e(socketC);
        if (bVar != null) {
            qh.a aVar = qh.a.f20936h;
            x xVar = this.f21061e;
            aVar.getClass();
            xVar.g(null);
            this.f21062f.getClass();
            this.f21062f.getClass();
        }
    }

    /* JADX WARN: Code duplicated, block: B:33:0x0049  */
    public final void h(IOException iOException) {
        b bVar;
        boolean z2;
        Socket socketC;
        synchronized (this.f21060d) {
            try {
                bVar = null;
                if (iOException instanceof tn.d0) {
                    tn.b bVar2 = ((tn.d0) iOException).f23371e;
                    if (bVar2 == tn.b.REFUSED_STREAM) {
                        int i6 = this.f21065i + 1;
                        this.f21065i = i6;
                        if (i6 > 1) {
                            this.f21059c = null;
                            z2 = true;
                        } else {
                            z2 = false;
                        }
                    } else if (bVar2 != tn.b.CANCEL) {
                        this.f21059c = null;
                        z2 = true;
                    } else {
                        z2 = false;
                    }
                } else {
                    b bVar3 = this.f21066j;
                    if (bVar3 != null) {
                        if (!(bVar3.f21046h != null) || (iOException instanceof tn.a)) {
                            if (bVar3.f21050l == 0) {
                                d0 d0Var = this.f21059c;
                                if (d0Var != null && iOException != null) {
                                    this.f21064h.b(d0Var, iOException);
                                }
                                this.f21059c = null;
                            }
                            z2 = true;
                        }
                    }
                    z2 = false;
                }
                b bVar4 = this.f21066j;
                socketC = c(z2, false, true);
                if (this.f21066j == null && this.f21067k) {
                    bVar = bVar4;
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        on.c.e(socketC);
        if (bVar != null) {
            this.f21062f.getClass();
        }
    }

    public final void i(boolean z2, rn.d dVar, IOException iOException) {
        b bVar;
        Socket socketC;
        boolean z3;
        this.f21062f.getClass();
        synchronized (this.f21060d) {
            if (dVar != null) {
                if (dVar == this.f21070n) {
                    if (!z2) {
                        this.f21066j.f21050l++;
                    }
                    bVar = this.f21066j;
                    socketC = c(z2, false, true);
                    if (this.f21066j != null) {
                        bVar = null;
                    }
                    z3 = this.f21068l;
                }
            }
            throw new IllegalStateException("expected " + this.f21070n + " but was " + dVar);
        }
        on.c.e(socketC);
        if (bVar != null) {
            this.f21062f.getClass();
        }
        if (iOException != null) {
            qh.a aVar = qh.a.f20936h;
            x xVar = this.f21061e;
            aVar.getClass();
            xVar.g(iOException);
            this.f21062f.getClass();
            return;
        }
        if (z3) {
            qh.a aVar2 = qh.a.f20936h;
            x xVar2 = this.f21061e;
            aVar2.getClass();
            xVar2.g(null);
            this.f21062f.getClass();
        }
    }

    public final String toString() {
        b bVarB = b();
        return bVarB != null ? bVarB.toString() : this.f21057a.toString();
    }
}

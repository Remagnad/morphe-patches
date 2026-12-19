package qn;

import com.google.api.client.http.HttpMethods;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import f.o;
import java.io.IOException;
import java.io.InterruptedIOException;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.net.ConnectException;
import java.net.InetSocketAddress;
import java.net.ProtocolException;
import java.net.Proxy;
import java.net.Socket;
import java.net.SocketException;
import java.net.UnknownServiceException;
import java.security.cert.CertificateException;
import java.security.cert.X509Certificate;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.TimeUnit;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.net.ssl.SSLException;
import javax.net.ssl.SSLHandshakeException;
import javax.net.ssl.SSLPeerUnverifiedException;
import javax.net.ssl.SSLProtocolException;
import javax.net.ssl.SSLSession;
import javax.net.ssl.SSLSocket;
import javax.net.ssl.SSLSocketFactory;
import nn.a0;
import nn.d0;
import nn.h;
import nn.i;
import nn.n;
import nn.t;
import nn.u;
import nn.y;
import rn.f;
import sn.g;
import tn.p;
import tn.z;
import xn.m;
import xn.q;
import xn.x;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends p {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final h f21040b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final d0 f21041c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public Socket f21042d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Socket f21043e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public n f21044f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public u f21045g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public tn.u f21046h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public q f21047i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public xn.p f21048j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f21049k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f21050l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f21051m = 1;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final ArrayList f21052n = new ArrayList();

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public long f21053o = Long.MAX_VALUE;

    public b(h hVar, d0 d0Var) {
        this.f21040b = hVar;
        this.f21041c = d0Var;
    }

    @Override // tn.p
    public final void a(tn.u uVar) {
        int i6;
        synchronized (this.f21040b) {
            try {
                synchronized (uVar) {
                    o oVar = uVar.f23444u;
                    i6 = (oVar.f10081e & 16) != 0 ? ((int[]) oVar.f10082h)[4] : Integer.MAX_VALUE;
                }
                this.f21051m = i6;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // tn.p
    public final void b(z zVar) {
        zVar.c(tn.b.REFUSED_STREAM);
    }

    public final void c(int i6, int i10, int i11, boolean z2, qh.a aVar) throws Throwable {
        boolean z3;
        int i12;
        if (this.f21045g != null) {
            throw new IllegalStateException("already connected");
        }
        nn.a aVar2 = this.f21041c.f18367a;
        List list = aVar2.f18328f;
        a aVar3 = new a(list);
        if (aVar2.f18331i == null) {
            if (!list.contains(i.f18409f)) {
                throw new c(new UnknownServiceException("CLEARTEXT communication not enabled for client"));
            }
            String str = this.f21041c.f18367a.f18323a.f18442d;
            if (!un.h.f24158a.k(str)) {
                throw new c(new UnknownServiceException(android.support.v4.media.e.r("CLEARTEXT communication to ", str, " not permitted by network security policy")));
            }
        } else if (aVar2.f18327e.contains(u.H2_PRIOR_KNOWLEDGE)) {
            throw new c(new UnknownServiceException("H2_PRIOR_KNOWLEDGE cannot be used with HTTPS"));
        }
        c cVar = null;
        while (true) {
            boolean z9 = true;
            try {
                d0 d0Var = this.f21041c;
                if (d0Var.f18367a.f18331i != null && d0Var.f18368b.type() == Proxy.Type.HTTP) {
                    e(i6, i10, i11, aVar);
                    if (this.f21042d != null) {
                        break;
                    } else {
                        break;
                    }
                }
                d(i6, i10, aVar);
                f(aVar3, aVar);
                InetSocketAddress inetSocketAddress = this.f21041c.f18369c;
                aVar.getClass();
                break;
            } catch (IOException e3) {
                on.c.e(this.f21043e);
                on.c.e(this.f21042d);
                this.f21043e = null;
                this.f21042d = null;
                this.f21047i = null;
                this.f21048j = null;
                this.f21044f = null;
                this.f21045g = null;
                this.f21046h = null;
                InetSocketAddress inetSocketAddress2 = this.f21041c.f18369c;
                aVar.getClass();
                if (cVar == null) {
                    cVar = new c(e3);
                } else {
                    IOException iOException = cVar.f21054e;
                    Method method = on.c.f19560p;
                    if (method != null) {
                        try {
                            method.invoke(iOException, e3);
                        } catch (IllegalAccessException | InvocationTargetException unused) {
                        }
                    }
                    cVar.f21055h = e3;
                }
                if (!z2) {
                    throw cVar;
                }
                aVar3.f21039d = true;
                if (!aVar3.f21038c || (e3 instanceof ProtocolException) || (e3 instanceof InterruptedIOException) || ((((z3 = e3 instanceof SSLHandshakeException)) && (e3.getCause() instanceof CertificateException)) || (e3 instanceof SSLPeerUnverifiedException) || (!z3 && !(e3 instanceof SSLProtocolException) && !(e3 instanceof SSLException)))) {
                    z9 = false;
                }
                if (!z9) {
                    throw cVar;
                }
            }
        }
        d0 d0Var2 = this.f21041c;
        if ((d0Var2.f18367a.f18331i != null && d0Var2.f18368b.type() == Proxy.Type.HTTP) && this.f21042d == null) {
            throw new c(new ProtocolException("Too many tunnel connections attempted: 21"));
        }
        if (this.f21046h != null) {
            synchronized (this.f21040b) {
                tn.u uVar = this.f21046h;
                synchronized (uVar) {
                    o oVar = uVar.f23444u;
                    i12 = (oVar.f10081e & 16) != 0 ? ((int[]) oVar.f10082h)[4] : Integer.MAX_VALUE;
                }
                this.f21051m = i12;
            }
        }
    }

    public final void d(int i6, int i10, qh.a aVar) throws IOException {
        d0 d0Var = this.f21041c;
        Proxy proxy = d0Var.f18368b;
        InetSocketAddress inetSocketAddress = d0Var.f18369c;
        this.f21042d = (proxy.type() == Proxy.Type.DIRECT || proxy.type() == Proxy.Type.HTTP) ? d0Var.f18367a.f18325c.createSocket() : new Socket(proxy);
        aVar.getClass();
        this.f21042d.setSoTimeout(i10);
        try {
            un.h.f24158a.g(this.f21042d, inetSocketAddress, i6);
            try {
                this.f21047i = new q(m.b(this.f21042d));
                this.f21048j = new xn.p(m.a(this.f21042d));
            } catch (NullPointerException e3) {
                if ("throw with null exception".equals(e3.getMessage())) {
                    throw new IOException(e3);
                }
            }
        } catch (ConnectException e10) {
            ConnectException connectException = new ConnectException("Failed to connect to " + inetSocketAddress);
            connectException.initCause(e10);
            throw connectException;
        }
    }

    public final void e(int i6, int i10, int i11, qh.a aVar) throws IOException {
        w8.h hVar = new w8.h();
        d0 d0Var = this.f21041c;
        hVar.i(d0Var.f18367a.f18323a);
        hVar.g(HttpMethods.CONNECT, null);
        nn.a aVar2 = d0Var.f18367a;
        ((c4.c) hVar.f24856j).d("Host", on.c.l(aVar2.f18323a, true));
        ((c4.c) hVar.f24856j).d("Proxy-Connection", "Keep-Alive");
        ((c4.c) hVar.f24856j).d("User-Agent", "okhttp/3.12.6");
        y yVarA = hVar.a();
        nn.z zVar = new nn.z();
        zVar.f18518a = yVarA;
        zVar.f18519b = u.HTTP_1_1;
        zVar.f18520c = 407;
        zVar.f18521d = "Preemptive Authenticate";
        zVar.f18524g = on.c.f19547c;
        zVar.f18528k = -1L;
        zVar.f18529l = -1L;
        zVar.f18523f.d("Proxy-Authenticate", "OkHttp-Preemptive");
        zVar.a();
        aVar2.f18326d.getClass();
        d(i6, i10, aVar);
        String str = "CONNECT " + on.c.l(yVarA.f18512a, true) + " HTTP/1.1";
        q qVar = this.f21047i;
        g gVar = new g(null, null, qVar, this.f21048j);
        x xVarA = qVar.a();
        long j10 = i10;
        TimeUnit timeUnit = TimeUnit.MILLISECONDS;
        xVarA.g(j10, timeUnit);
        this.f21048j.a().g(i11, timeUnit);
        gVar.i(yVarA.f18514c, str);
        gVar.a();
        nn.z zVarC = gVar.c(false);
        zVarC.f18518a = yVarA;
        a0 a0VarA = zVarC.a();
        long jA = f.a(a0VarA);
        if (jA == -1) {
            jA = 0;
        }
        sn.e eVarG = gVar.g(jA);
        on.c.r(eVarG, Integer.MAX_VALUE, timeUnit);
        eVarG.close();
        int i12 = a0VarA.f18336i;
        if (i12 != 200) {
            if (i12 != 407) {
                throw new IOException(android.support.v4.media.e.l("Unexpected response code for CONNECT: ", i12));
            }
            aVar2.f18326d.getClass();
            throw new IOException("Failed to authenticate with proxy");
        }
        if (!this.f21047i.f25798e.q() || !this.f21048j.f25795e.q()) {
            throw new IOException("TLS tunnel buffered too many bytes!");
        }
    }

    public final void f(a aVar, qh.a aVar2) throws Throwable {
        SSLSocket sSLSocket;
        d0 d0Var = this.f21041c;
        nn.a aVar3 = d0Var.f18367a;
        SSLSocketFactory sSLSocketFactory = aVar3.f18331i;
        u uVarA = u.HTTP_1_1;
        if (sSLSocketFactory == null) {
            u uVar = u.H2_PRIOR_KNOWLEDGE;
            if (!aVar3.f18327e.contains(uVar)) {
                this.f21043e = this.f21042d;
                this.f21045g = uVarA;
                return;
            } else {
                this.f21043e = this.f21042d;
                this.f21045g = uVar;
                i();
                return;
            }
        }
        aVar2.getClass();
        nn.a aVar4 = d0Var.f18367a;
        SSLSocketFactory sSLSocketFactory2 = aVar4.f18331i;
        nn.p pVar = aVar4.f18323a;
        try {
            try {
                sSLSocket = (SSLSocket) sSLSocketFactory2.createSocket(this.f21042d, pVar.f18442d, pVar.f18443e, true);
                try {
                    i iVarA = aVar.a(sSLSocket);
                    String str = pVar.f18442d;
                    boolean z2 = iVarA.f18411b;
                    if (z2) {
                        un.h.f24158a.f(sSLSocket, str, aVar4.f18327e);
                    }
                    sSLSocket.startHandshake();
                    SSLSession session = sSLSocket.getSession();
                    n nVarA = n.a(session);
                    boolean zVerify = aVar4.f18332j.verify(str, session);
                    List list = nVarA.f18435c;
                    if (zVerify) {
                        aVar4.f18333k.a(str, list);
                        String strI = z2 ? un.h.f24158a.i(sSLSocket) : null;
                        this.f21043e = sSLSocket;
                        this.f21047i = new q(m.b(sSLSocket));
                        this.f21048j = new xn.p(m.a(this.f21043e));
                        this.f21044f = nVarA;
                        if (strI != null) {
                            uVarA = u.a(strI);
                        }
                        this.f21045g = uVarA;
                        un.h.f24158a.a(sSLSocket);
                        if (this.f21045g == u.HTTP_2) {
                            i();
                            return;
                        }
                        return;
                    }
                    if (list.isEmpty()) {
                        throw new SSLPeerUnverifiedException("Hostname " + str + " not verified (no certificates)");
                    }
                    X509Certificate x509Certificate = (X509Certificate) list.get(0);
                    throw new SSLPeerUnverifiedException("Hostname " + str + " not verified:\n    certificate: " + nn.f.b(x509Certificate) + "\n    DN: " + x509Certificate.getSubjectDN().getName() + "\n    subjectAltNames: " + wn.c.a(x509Certificate));
                } catch (AssertionError e3) {
                    e = e3;
                    if (!on.c.p(e)) {
                        throw e;
                    }
                    throw new IOException(e);
                } catch (Throwable th2) {
                    th = th2;
                    if (sSLSocket != null) {
                        un.h.f24158a.a(sSLSocket);
                    }
                    on.c.e(sSLSocket);
                    throw th;
                }
            } catch (AssertionError e10) {
                e = e10;
            }
        } catch (Throwable th3) {
            th = th3;
            sSLSocket = null;
        }
    }

    public final boolean g(nn.a aVar, d0 d0Var) {
        if (this.f21052n.size() < this.f21051m && !this.f21049k) {
            qh.a aVar2 = qh.a.f20936h;
            d0 d0Var2 = this.f21041c;
            nn.a aVar3 = d0Var2.f18367a;
            aVar2.getClass();
            if (!aVar3.a(aVar)) {
                return false;
            }
            nn.p pVar = aVar.f18323a;
            if (pVar.f18442d.equals(d0Var2.f18367a.f18323a.f18442d)) {
                return true;
            }
            if (this.f21046h == null || d0Var == null || d0Var.f18368b.type() != Proxy.Type.DIRECT || d0Var2.f18368b.type() != Proxy.Type.DIRECT || !d0Var2.f18369c.equals(d0Var.f18369c) || d0Var.f18367a.f18332j != wn.c.f25123a || !j(pVar)) {
                return false;
            }
            try {
                aVar.f18333k.a(pVar.f18442d, this.f21044f.f18435c);
                return true;
            } catch (SSLPeerUnverifiedException unused) {
            }
        }
        return false;
    }

    public final rn.d h(t tVar, rn.g gVar, e eVar) throws SocketException {
        if (this.f21046h != null) {
            return new tn.i(tVar, gVar, eVar, this.f21046h);
        }
        Socket socket = this.f21043e;
        int i6 = gVar.f21838j;
        socket.setSoTimeout(i6);
        TimeUnit timeUnit = TimeUnit.MILLISECONDS;
        this.f21047i.a().g(i6, timeUnit);
        this.f21048j.a().g(gVar.f21839k, timeUnit);
        return new g(tVar, eVar, this.f21047i, this.f21048j);
    }

    public final void i() throws SocketException {
        int i6;
        this.f21043e.setSoTimeout(0);
        tn.n nVar = new tn.n();
        Socket socket = this.f21043e;
        String str = this.f21041c.f18367a.f18323a.f18442d;
        q qVar = this.f21047i;
        xn.p pVar = this.f21048j;
        nVar.f23411a = socket;
        nVar.f23412b = str;
        nVar.f23413c = qVar;
        nVar.f23414d = pVar;
        nVar.f23415e = this;
        nVar.f23416f = 0;
        tn.u uVar = new tn.u(nVar);
        this.f21046h = uVar;
        tn.a0 a0Var = uVar.w;
        synchronized (a0Var) {
            if (a0Var.f23339k) {
                throw new IOException("closed");
            }
            if (a0Var.f23336h) {
                Logger logger = tn.a0.f23334m;
                if (logger.isLoggable(Level.FINE)) {
                    logger.fine(on.c.k(">> CONNECTION %s", tn.g.f23382a.f()));
                }
                a0Var.f23335e.P((byte[]) tn.g.f23382a.f25773e.clone());
                a0Var.f23335e.flush();
            }
        }
        tn.a0 a0Var2 = uVar.w;
        o oVar = uVar.f23443t;
        synchronized (a0Var2) {
            if (a0Var2.f23339k) {
                throw new IOException("closed");
            }
            a0Var2.Y(0, Integer.bitCount(oVar.f10081e) * 6, (byte) 4, (byte) 0);
            int i10 = 0;
            while (i10 < 10) {
                if (((1 << i10) & oVar.f10081e) != 0) {
                    if (i10 == 4) {
                        i6 = 3;
                    } else {
                        i6 = i10 == 7 ? 4 : i10;
                    }
                    a0Var2.f23335e.j(i6);
                    a0Var2.f23335e.o(((int[]) oVar.f10082h)[i10]);
                }
                i10++;
            }
            a0Var2.f23335e.flush();
        }
        int iC = uVar.f23443t.c();
        if (iC != 65535) {
            uVar.w.d0(0, iC - 65535);
        }
        new Thread(uVar.f23446x).start();
    }

    public final boolean j(nn.p pVar) {
        int i6 = pVar.f18443e;
        nn.p pVar2 = this.f21041c.f18367a.f18323a;
        if (i6 != pVar2.f18443e) {
            return false;
        }
        String str = pVar.f18442d;
        if (str.equals(pVar2.f18442d)) {
            return true;
        }
        n nVar = this.f21044f;
        return nVar != null && wn.c.c(str, (X509Certificate) nVar.f18435c.get(0));
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("Connection{");
        d0 d0Var = this.f21041c;
        sb2.append(d0Var.f18367a.f18323a.f18442d);
        sb2.append(PairAppsItem.DELIMITER_USER_ID);
        sb2.append(d0Var.f18367a.f18323a.f18443e);
        sb2.append(", proxy=");
        sb2.append(d0Var.f18368b);
        sb2.append(" hostAddress=");
        sb2.append(d0Var.f18369c);
        sb2.append(" cipherSuite=");
        n nVar = this.f21044f;
        sb2.append(nVar != null ? nVar.f18434b : "none");
        sb2.append(" protocol=");
        sb2.append(this.f21045g);
        sb2.append('}');
        return sb2.toString();
    }
}

package rn;

import androidx.appcompat.widget.v4;
import com.google.api.client.http.HttpMethods;
import com.honeyspace.common.log.SALogging;
import gi.k;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.InterruptedIOException;
import java.net.ProtocolException;
import java.net.Proxy;
import java.net.SocketTimeoutException;
import java.security.cert.CertificateException;
import java.util.List;
import javax.net.ssl.SSLHandshakeException;
import javax.net.ssl.SSLPeerUnverifiedException;
import javax.net.ssl.SSLSocketFactory;
import nn.a0;
import nn.d0;
import nn.p;
import nn.q;
import nn.t;
import nn.x;
import nn.y;
import nn.z;

/* JADX INFO: loaded from: classes2.dex */
public final class h implements q {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final t f21841a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public volatile qn.e f21842b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Object f21843c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public volatile boolean f21844d;

    public h(t tVar) {
        this.f21841a = tVar;
    }

    public static int e(a0 a0Var, int i6) {
        String strN = a0Var.N("Retry-After");
        if (strN == null) {
            return i6;
        }
        if (strN.matches("\\d+")) {
            return Integer.valueOf(strN).intValue();
        }
        return Integer.MAX_VALUE;
    }

    public static boolean f(a0 a0Var, p pVar) {
        p pVar2 = a0Var.f18334e.f18512a;
        return pVar2.f18442d.equals(pVar.f18442d) && pVar2.f18443e == pVar.f18443e && pVar2.f18439a.equals(pVar.f18439a);
    }

    @Override // nn.q
    public final a0 a(g gVar) throws IOException {
        d dVar;
        y yVar = gVar.f21834f;
        x xVar = gVar.f21835g;
        qh.a aVar = gVar.f21836h;
        qn.e eVar = new qn.e(this.f21841a.f18489v, b(yVar.f18512a), xVar, aVar, this.f21843c);
        this.f21842b = eVar;
        int i6 = 0;
        a0 a0Var = null;
        while (!this.f21844d) {
            try {
                try {
                    try {
                        a0 a0VarA = gVar.a(yVar, eVar, null, null);
                        if (a0Var != null) {
                            z zVar = new z(a0VarA);
                            z zVar2 = new z(a0Var);
                            zVar2.f18524g = null;
                            a0 a0VarA2 = zVar2.a();
                            if (a0VarA2.f18340m != null) {
                                throw new IllegalArgumentException("priorResponse.body != null");
                            }
                            zVar.f18527j = a0VarA2;
                            a0VarA = zVar.a();
                        }
                        try {
                            y yVarC = c(a0VarA, eVar.f21059c);
                            if (yVarC == null) {
                                eVar.g();
                                return a0VarA;
                            }
                            on.c.d(a0VarA.f18340m);
                            int i10 = i6 + 1;
                            if (i10 > 20) {
                                eVar.g();
                                throw new ProtocolException(android.support.v4.media.e.l("Too many follow-up requests: ", i10));
                            }
                            if (f(a0VarA, yVarC.f18512a)) {
                                synchronized (eVar.f21060d) {
                                    dVar = eVar.f21070n;
                                }
                                if (dVar != null) {
                                    throw new IllegalStateException("Closing the body of " + a0VarA + " didn't close its backing stream. Bad interceptor?");
                                }
                            } else {
                                eVar.g();
                                eVar = new qn.e(this.f21841a.f18489v, b(yVarC.f18512a), xVar, aVar, this.f21843c);
                                this.f21842b = eVar;
                            }
                            a0Var = a0VarA;
                            yVar = yVarC;
                            i6 = i10;
                        } catch (IOException e3) {
                            eVar.g();
                            throw e3;
                        }
                    } catch (IOException e10) {
                        if (!d(e10, eVar, !(e10 instanceof tn.a), yVar)) {
                            throw e10;
                        }
                    }
                } catch (qn.c e11) {
                    if (!d(e11.f21055h, eVar, false, yVar)) {
                        throw e11.f21054e;
                    }
                }
            } catch (Throwable th2) {
                eVar.h(null);
                eVar.g();
                throw th2;
            }
        }
        eVar.g();
        throw new IOException("Canceled");
    }

    public final nn.a b(p pVar) {
        SSLSocketFactory sSLSocketFactory;
        wn.c cVar;
        nn.f fVar;
        boolean zEquals = pVar.f18439a.equals("https");
        t tVar = this.f21841a;
        if (zEquals) {
            sSLSocketFactory = tVar.f18483p;
            cVar = tVar.f18485r;
            fVar = tVar.f18486s;
        } else {
            sSLSocketFactory = null;
            cVar = null;
            fVar = null;
        }
        return new nn.a(pVar.f18442d, pVar.f18443e, tVar.w, tVar.f18482o, sSLSocketFactory, cVar, fVar, tVar.f18487t, tVar.f18475h, tVar.f18476i, tVar.f18480m);
    }

    public final y c(a0 a0Var, d0 d0Var) throws ProtocolException {
        String strN;
        v4 v4Var;
        y yVar = a0Var.f18334e;
        String str = yVar.f18513b;
        t tVar = this.f21841a;
        int i6 = a0Var.f18336i;
        if (i6 == 307 || i6 == 308) {
            if (!str.equals(HttpMethods.GET) && !str.equals(HttpMethods.HEAD)) {
                return null;
            }
        } else {
            if (i6 == 401) {
                tVar.f18488u.getClass();
                return null;
            }
            a0 a0Var2 = a0Var.f18343p;
            if (i6 == 503) {
                if ((a0Var2 == null || a0Var2.f18336i != 503) && e(a0Var, Integer.MAX_VALUE) == 0) {
                    return yVar;
                }
                return null;
            }
            if (i6 == 407) {
                if (d0Var.f18368b.type() != Proxy.Type.HTTP) {
                    throw new ProtocolException("Received HTTP_PROXY_AUTH (407) code while not using proxy");
                }
                tVar.f18487t.getClass();
                return null;
            }
            if (i6 == 408) {
                if (!tVar.f18492z) {
                    return null;
                }
                if ((a0Var2 == null || a0Var2.f18336i != 408) && e(a0Var, 0) <= 0) {
                    return yVar;
                }
                return null;
            }
            switch (i6) {
                case 300:
                case 301:
                case 302:
                case 303:
                    break;
                default:
                    return null;
            }
        }
        if (!tVar.f18491y || (strN = a0Var.N(SALogging.Constants.Detail.KEY_LOCATION)) == null) {
            return null;
        }
        p pVar = yVar.f18512a;
        pVar.getClass();
        try {
            v4Var = new v4();
            v4Var.e(pVar, strN);
        } catch (IllegalArgumentException unused) {
            v4Var = null;
        }
        p pVarA = v4Var != null ? v4Var.a() : null;
        if (pVarA == null) {
            return null;
        }
        if (!pVarA.f18439a.equals(pVar.f18439a) && !tVar.f18490x) {
            return null;
        }
        w8.h hVar = new w8.h(yVar);
        if (k.L(str)) {
            boolean zEquals = str.equals("PROPFIND");
            if (!str.equals("PROPFIND")) {
                hVar.g(HttpMethods.GET, null);
            } else {
                hVar.g(str, zEquals ? yVar.f18515d : null);
            }
            if (!zEquals) {
                hVar.h("Transfer-Encoding");
                hVar.h("Content-Length");
                hVar.h("Content-Type");
            }
        }
        if (!f(a0Var, pVarA)) {
            hVar.h("Authorization");
        }
        hVar.i(pVarA);
        return hVar.a();
    }

    /* JADX WARN: Code duplicated, block: B:38:0x0051  */
    /* JADX WARN: Code duplicated, block: B:40:0x005f  */
    /* JADX WARN: Code duplicated, block: B:41:0x0061  */
    /* JADX WARN: Code duplicated, block: B:47:0x0071  */
    /* JADX WARN: Code duplicated, block: B:50:0x0075  */
    /* JADX WARN: Code duplicated, block: B:51:0x0077  */
    public final boolean d(IOException iOException, qn.e eVar, boolean z2, y yVar) {
        boolean z3;
        v4 v4Var;
        boolean z9;
        boolean z10;
        eVar.h(iOException);
        if (!this.f21841a.f18492z) {
            return false;
        }
        if (z2 && (iOException instanceof FileNotFoundException)) {
            return false;
        }
        if (!(!(iOException instanceof ProtocolException) && (!(iOException instanceof InterruptedIOException) ? ((iOException instanceof SSLHandshakeException) && (iOException.getCause() instanceof CertificateException)) || (iOException instanceof SSLPeerUnverifiedException) : !((iOException instanceof SocketTimeoutException) && !z2)))) {
            return false;
        }
        if (eVar.f21059c != null) {
            z3 = true;
        } else {
            r5.d dVar = eVar.f21058b;
            if (dVar == null) {
                v4Var = eVar.f21064h;
                if (v4Var.f1337b < ((List) v4Var.f1342g).size()) {
                    z9 = true;
                } else {
                    z9 = false;
                }
                if (z9 && ((List) v4Var.f1344i).isEmpty()) {
                    z10 = false;
                } else {
                    z10 = true;
                }
                if (z10) {
                    z3 = true;
                } else {
                    z3 = false;
                }
            } else {
                if (dVar.f21202b < dVar.f21201a.size()) {
                    z3 = true;
                } else {
                    v4Var = eVar.f21064h;
                    if (v4Var.f1337b < ((List) v4Var.f1342g).size()) {
                        z9 = true;
                    } else {
                        z9 = false;
                    }
                    if (z9) {
                        z10 = true;
                    } else {
                        z10 = true;
                    }
                    if (z10) {
                        z3 = true;
                    } else {
                        z3 = false;
                    }
                }
            }
        }
        return z3;
    }
}

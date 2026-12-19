package un;

import java.io.IOException;
import java.net.InetSocketAddress;
import java.net.Socket;
import java.security.NoSuchAlgorithmException;
import java.security.Security;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.net.ssl.SSLContext;
import javax.net.ssl.SSLParameters;
import javax.net.ssl.SSLSocket;
import javax.net.ssl.SSLSocketFactory;
import javax.net.ssl.X509TrustManager;
import nn.t;
import nn.u;
import xn.s;

/* JADX INFO: loaded from: classes2.dex */
public class h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final h f24158a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final Logger f24159b;

    static {
        h hVar;
        boolean z2;
        fe.g gVar;
        fe.g gVar2;
        Class<byte[]> cls = byte[].class;
        g gVar3 = null;
        try {
            try {
                Class.forName("com.android.org.conscrypt.SSLParametersImpl");
            } catch (ClassNotFoundException unused) {
                hVar = null;
            }
        } catch (ClassNotFoundException unused2) {
            Class.forName("org.apache.harmony.xnet.provider.jsse.SSLParametersImpl");
        }
        int i6 = 18;
        fe.g gVar4 = new fe.g(gVar3, "setUseSessionTickets", new Class[]{Boolean.TYPE}, i6);
        fe.g gVar5 = new fe.g(gVar3, "setHostname", new Class[]{String.class}, i6);
        if (Security.getProvider("GMSCore_OpenSSL") == null) {
            try {
                Class.forName("android.net.Network");
            } catch (ClassNotFoundException unused3) {
                z2 = false;
            }
        }
        z2 = true;
        if (z2) {
            gVar = new fe.g(cls, "getAlpnSelectedProtocol", new Class[0], i6);
            gVar2 = new fe.g(gVar3, "setAlpnProtocols", new Class[]{byte[].class}, i6);
        } else {
            gVar = null;
            gVar2 = null;
        }
        hVar = new c(gVar4, gVar5, gVar, gVar2);
        if (hVar == null) {
            if (!("conscrypt".equals(System.getProperty("okhttp.platform")) ? true : "Conscrypt".equals(Security.getProviders()[0].getName())) || (hVar = d.n()) == null) {
                try {
                    hVar = new e(SSLParameters.class.getMethod("setApplicationProtocols", String[].class), SSLSocket.class.getMethod("getApplicationProtocol", new Class[0]));
                } catch (NoSuchMethodException unused4) {
                    hVar = null;
                }
                if (hVar == null) {
                    try {
                        Class<?> cls2 = Class.forName("org.eclipse.jetty.alpn.ALPN");
                        gVar3 = new g(cls2.getMethod("put", SSLSocket.class, Class.forName("org.eclipse.jetty.alpn.ALPN$Provider")), cls2.getMethod("get", SSLSocket.class), cls2.getMethod("remove", SSLSocket.class), Class.forName("org.eclipse.jetty.alpn.ALPN$ClientProvider"), Class.forName("org.eclipse.jetty.alpn.ALPN$ServerProvider"));
                    } catch (ClassNotFoundException | NoSuchMethodException unused5) {
                    }
                    hVar = gVar3 != null ? gVar3 : new h();
                }
            }
        }
        f24158a = hVar;
        f24159b = Logger.getLogger(t.class.getName());
    }

    public static ArrayList b(List list) {
        ArrayList arrayList = new ArrayList(list.size());
        int size = list.size();
        for (int i6 = 0; i6 < size; i6++) {
            u uVar = (u) list.get(i6);
            if (uVar != u.HTTP_1_0) {
                arrayList.add(uVar.f18500e);
            }
        }
        return arrayList;
    }

    public void a(SSLSocket sSLSocket) {
    }

    public s c(X509TrustManager x509TrustManager) {
        return new wn.a(d(x509TrustManager));
    }

    public wn.d d(X509TrustManager x509TrustManager) {
        return new wn.b(x509TrustManager.getAcceptedIssuers());
    }

    public void e(SSLSocketFactory sSLSocketFactory) {
    }

    public void f(SSLSocket sSLSocket, String str, List list) {
    }

    public void g(Socket socket, InetSocketAddress inetSocketAddress, int i6) throws IOException {
        socket.connect(inetSocketAddress, i6);
    }

    public SSLContext h() {
        if ("1.7".equals(System.getProperty("java.specification.version"))) {
            try {
                return SSLContext.getInstance("TLSv1.2");
            } catch (NoSuchAlgorithmException unused) {
            }
        }
        try {
            return SSLContext.getInstance("TLS");
        } catch (NoSuchAlgorithmException e3) {
            throw new IllegalStateException("No TLS provider", e3);
        }
    }

    public String i(SSLSocket sSLSocket) {
        return null;
    }

    public Object j() {
        if (f24159b.isLoggable(Level.FINE)) {
            return new Throwable("response.body().close()");
        }
        return null;
    }

    public boolean k(String str) {
        return true;
    }

    public void l(int i6, String str, Throwable th2) {
        f24159b.log(i6 == 5 ? Level.WARNING : Level.INFO, str, th2);
    }

    public void m(Object obj, String str) {
        if (obj == null) {
            str = com.honeyspace.ui.common.parser.a.j(str, " To see where this was allocated, set the OkHttpClient logger level to FINE: Logger.getLogger(OkHttpClient.class.getName()).setLevel(Level.FINE);");
        }
        l(5, str, (Throwable) obj);
    }

    public final String toString() {
        return getClass().getSimpleName();
    }
}

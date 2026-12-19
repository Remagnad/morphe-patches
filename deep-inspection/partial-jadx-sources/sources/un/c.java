package un;

import android.util.Log;
import com.samsung.android.lib.episode.EternalContract;
import java.io.EOFException;
import java.io.IOException;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.net.InetSocketAddress;
import java.net.Socket;
import java.security.NoSuchAlgorithmException;
import java.security.cert.X509Certificate;
import java.util.List;
import javax.net.ssl.SSLContext;
import javax.net.ssl.SSLSocket;
import javax.net.ssl.X509TrustManager;
import nn.u;
import xn.s;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends h {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final fe.g f24143c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final fe.g f24144d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final fe.g f24145e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final fe.g f24146f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final fe.g f24147g;

    public c(fe.g gVar, fe.g gVar2, fe.g gVar3, fe.g gVar4) {
        Method method;
        Method method2;
        Method method3;
        try {
            Class<?> cls = Class.forName("dalvik.system.CloseGuard");
            method = cls.getMethod("get", new Class[0]);
            method3 = cls.getMethod(EternalContract.METHOD_OPEN, String.class);
            method2 = cls.getMethod("warnIfOpen", new Class[0]);
        } catch (Exception unused) {
            method = null;
            method2 = null;
            method3 = null;
        }
        this.f24147g = new fe.g(method, method3, method2, 17);
        this.f24143c = gVar;
        this.f24144d = gVar2;
        this.f24145e = gVar3;
        this.f24146f = gVar4;
    }

    public static boolean n(String str, Class cls, Object obj) {
        try {
            try {
                return ((Boolean) cls.getMethod("isCleartextTrafficPermitted", String.class).invoke(obj, str)).booleanValue();
            } catch (NoSuchMethodException unused) {
                return ((Boolean) cls.getMethod("isCleartextTrafficPermitted", new Class[0]).invoke(obj, new Object[0])).booleanValue();
            }
        } catch (NoSuchMethodException unused2) {
            return true;
        }
    }

    @Override // un.h
    public final s c(X509TrustManager x509TrustManager) {
        try {
            Class<?> cls = Class.forName("android.net.http.X509TrustManagerExtensions");
            return new a(cls.getConstructor(X509TrustManager.class).newInstance(x509TrustManager), cls.getMethod("checkServerTrusted", X509Certificate[].class, String.class, String.class));
        } catch (Exception unused) {
            return super.c(x509TrustManager);
        }
    }

    @Override // un.h
    public final wn.d d(X509TrustManager x509TrustManager) {
        try {
            Method declaredMethod = x509TrustManager.getClass().getDeclaredMethod("findTrustAnchorByIssuerAndSignature", X509Certificate.class);
            declaredMethod.setAccessible(true);
            return new b(x509TrustManager, declaredMethod);
        } catch (NoSuchMethodException unused) {
            return new wn.b(x509TrustManager.getAcceptedIssuers());
        }
    }

    @Override // un.h
    public final void f(SSLSocket sSLSocket, String str, List list) {
        if (str != null) {
            this.f24143c.h(sSLSocket, Boolean.TRUE);
            this.f24144d.h(sSLSocket, str);
        }
        fe.g gVar = this.f24146f;
        if (gVar != null) {
            if (gVar.d(sSLSocket.getClass()) != null) {
                Object[] objArr = new Object[1];
                xn.f fVar = new xn.f();
                int size = list.size();
                for (int i6 = 0; i6 < size; i6++) {
                    u uVar = (u) list.get(i6);
                    if (uVar != u.HTTP_1_0) {
                        fVar.k0(uVar.f18500e.length());
                        String str2 = uVar.f18500e;
                        fVar.o0(0, str2.length(), str2);
                    }
                }
                try {
                    objArr[0] = fVar.c0(fVar.f25770h);
                    try {
                        gVar.g(sSLSocket, objArr);
                    } catch (InvocationTargetException e3) {
                        Throwable targetException = e3.getTargetException();
                        if (targetException instanceof RuntimeException) {
                            throw ((RuntimeException) targetException);
                        }
                        AssertionError assertionError = new AssertionError("Unexpected exception");
                        assertionError.initCause(targetException);
                        throw assertionError;
                    }
                } catch (EOFException e10) {
                    throw new AssertionError(e10);
                }
            }
        }
    }

    @Override // un.h
    public final void g(Socket socket, InetSocketAddress inetSocketAddress, int i6) throws IOException {
        try {
            socket.connect(inetSocketAddress, i6);
        } catch (AssertionError e3) {
            if (!on.c.p(e3)) {
                throw e3;
            }
            throw new IOException(e3);
        } catch (ClassCastException e10) {
            throw e10;
        } catch (SecurityException e11) {
            IOException iOException = new IOException("Exception in connect");
            iOException.initCause(e11);
            throw iOException;
        }
    }

    @Override // un.h
    public final SSLContext h() {
        try {
            return SSLContext.getInstance("TLS");
        } catch (NoSuchAlgorithmException e3) {
            throw new IllegalStateException("No TLS provider", e3);
        }
    }

    @Override // un.h
    public final String i(SSLSocket sSLSocket) {
        fe.g gVar = this.f24145e;
        if (gVar == null) {
            return null;
        }
        if (!(gVar.d(sSLSocket.getClass()) != null)) {
            return null;
        }
        try {
            byte[] bArr = (byte[]) gVar.g(sSLSocket, new Object[0]);
            if (bArr != null) {
                return new String(bArr, on.c.f19553i);
            }
            return null;
        } catch (InvocationTargetException e3) {
            Throwable targetException = e3.getTargetException();
            if (targetException instanceof RuntimeException) {
                throw ((RuntimeException) targetException);
            }
            AssertionError assertionError = new AssertionError("Unexpected exception");
            assertionError.initCause(targetException);
            throw assertionError;
        }
    }

    @Override // un.h
    public final Object j() {
        fe.g gVar = this.f24147g;
        Object obj = gVar.f11185h;
        if (((Method) obj) == null) {
            return null;
        }
        try {
            Object objInvoke = ((Method) obj).invoke(null, new Object[0]);
            ((Method) gVar.f11186i).invoke(objInvoke, "response.body().close()");
            return objInvoke;
        } catch (Exception unused) {
            return null;
        }
    }

    @Override // un.h
    public final boolean k(String str) {
        try {
            Class<?> cls = Class.forName("android.security.NetworkSecurityPolicy");
            return n(str, cls, cls.getMethod("getInstance", new Class[0]).invoke(null, new Object[0]));
        } catch (ClassNotFoundException | NoSuchMethodException unused) {
            return true;
        } catch (IllegalAccessException | IllegalArgumentException | InvocationTargetException e3) {
            throw on.c.a("unable to determine cleartext support", e3);
        }
    }

    @Override // un.h
    public final void l(int i6, String str, Throwable th2) {
        int iMin;
        int i10 = i6 != 5 ? 3 : 5;
        if (th2 != null) {
            str = str + '\n' + Log.getStackTraceString(th2);
        }
        int length = str.length();
        int i11 = 0;
        while (i11 < length) {
            int iIndexOf = str.indexOf(10, i11);
            if (iIndexOf == -1) {
                iIndexOf = length;
            }
            while (true) {
                iMin = Math.min(iIndexOf, i11 + 4000);
                Log.println(i10, "OkHttp", str.substring(i11, iMin));
                if (iMin >= iIndexOf) {
                    break;
                } else {
                    i11 = iMin;
                }
            }
            i11 = iMin + 1;
        }
    }

    @Override // un.h
    public final void m(Object obj, String str) {
        fe.g gVar = this.f24147g;
        gVar.getClass();
        boolean z2 = false;
        if (obj != null) {
            try {
                ((Method) gVar.f11187j).invoke(obj, new Object[0]);
                z2 = true;
            } catch (Exception unused) {
            }
        }
        if (z2) {
            return;
        }
        l(5, str, null);
    }
}

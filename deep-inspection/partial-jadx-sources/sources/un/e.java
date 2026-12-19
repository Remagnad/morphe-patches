package un;

import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.List;
import javax.net.ssl.SSLParameters;
import javax.net.ssl.SSLSocket;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends h {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Method f24148c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Method f24149d;

    public e(Method method, Method method2) {
        this.f24148c = method;
        this.f24149d = method2;
    }

    @Override // un.h
    public final void f(SSLSocket sSLSocket, String str, List list) {
        try {
            SSLParameters sSLParameters = sSLSocket.getSSLParameters();
            ArrayList arrayListB = h.b(list);
            this.f24148c.invoke(sSLParameters, arrayListB.toArray(new String[arrayListB.size()]));
            sSLSocket.setSSLParameters(sSLParameters);
        } catch (IllegalAccessException | InvocationTargetException e3) {
            throw on.c.a("unable to set ssl parameters", e3);
        }
    }

    @Override // un.h
    public final String i(SSLSocket sSLSocket) {
        try {
            String str = (String) this.f24149d.invoke(sSLSocket, new Object[0]);
            if (str == null || str.equals("")) {
                return null;
            }
            return str;
        } catch (IllegalAccessException | InvocationTargetException e3) {
            throw on.c.a("unable to get selected protocols", e3);
        }
    }
}

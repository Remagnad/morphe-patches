package nn;

import com.samsung.android.gtscell.GtsCellProvider;
import java.io.IOException;
import java.io.InterruptedIOException;
import java.net.Socket;
import java.net.SocketTimeoutException;
import java.util.logging.Level;
import java.util.logging.Logger;

/* JADX INFO: loaded from: classes2.dex */
public final class v extends xn.d {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ int f18501k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ Object f18502l;

    public /* synthetic */ v(int i6, Object obj) {
        this.f18501k = i6;
        this.f18502l = obj;
    }

    @Override // xn.d
    public final InterruptedIOException m(IOException iOException) {
        switch (this.f18501k) {
            case 1:
                SocketTimeoutException socketTimeoutException = new SocketTimeoutException(GtsCellProvider.EXTRA_TIMEOUT);
                if (iOException != null) {
                    socketTimeoutException.initCause(iOException);
                }
                return socketTimeoutException;
            case 2:
                SocketTimeoutException socketTimeoutException2 = new SocketTimeoutException(GtsCellProvider.EXTRA_TIMEOUT);
                if (iOException != null) {
                    socketTimeoutException2.initCause(iOException);
                }
                return socketTimeoutException2;
            default:
                return super.m(iOException);
        }
    }

    @Override // xn.d
    public final void n() {
        int i6 = this.f18501k;
        Object obj = this.f18502l;
        switch (i6) {
            case 0:
                ((x) obj).a();
                return;
            case 1:
                tn.z zVar = (tn.z) obj;
                tn.b bVar = tn.b.CANCEL;
                if (zVar.d(bVar)) {
                    zVar.f23472d.e0(zVar.f23471c, bVar);
                    return;
                }
                return;
            default:
                try {
                    ((Socket) obj).close();
                    return;
                } catch (AssertionError e3) {
                    Logger logger = xn.m.f25786a;
                    if (!((e3.getCause() == null || e3.getMessage() == null || !e3.getMessage().contains("getsockname failed")) ? false : true)) {
                        throw e3;
                    }
                    xn.m.f25786a.log(Level.WARNING, "Failed to close timed out socket " + ((Socket) obj), (Throwable) e3);
                    return;
                } catch (Exception e10) {
                    xn.m.f25786a.log(Level.WARNING, "Failed to close timed out socket " + ((Socket) obj), (Throwable) e10);
                    return;
                }
        }
    }

    public final void o() throws InterruptedIOException {
        if (l()) {
            throw m(null);
        }
    }
}

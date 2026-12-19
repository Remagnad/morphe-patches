package kotlinx.coroutines;

import java.util.concurrent.CancellationException;
import k9.c;

/* JADX INFO: loaded from: classes2.dex */
public final class ExceptionsKt {
    public static final CancellationException CancellationException(String str, Throwable th2) {
        CancellationException cancellationException = new CancellationException(str);
        cancellationException.initCause(th2);
        return cancellationException;
    }

    public static final void addSuppressedThrowable(Throwable th2, Throwable th3) {
        c.b(th2, th3);
    }
}

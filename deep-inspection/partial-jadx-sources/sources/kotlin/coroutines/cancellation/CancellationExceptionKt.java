package kotlin.coroutines.cancellation;

import java.util.concurrent.CancellationException;

/* JADX INFO: loaded from: classes2.dex */
public final class CancellationExceptionKt {
    private static final CancellationException CancellationException(String str, Throwable th2) {
        CancellationException cancellationException = new CancellationException(str);
        cancellationException.initCause(th2);
        return cancellationException;
    }

    public static /* synthetic */ void CancellationException$annotations() {
    }

    private static final CancellationException CancellationException(Throwable th2) {
        CancellationException cancellationException = new CancellationException(th2 != null ? th2.toString() : null);
        cancellationException.initCause(th2);
        return cancellationException;
    }
}

package kotlinx.coroutines;

import kotlin.coroutines.Continuation;
import kotlinx.coroutines.internal.DispatchedContinuation;
import mm.h;

/* JADX INFO: loaded from: classes2.dex */
public final class DebugStringsKt {
    public static final String getClassSimpleName(Object obj) {
        return obj.getClass().getSimpleName();
    }

    public static final String getHexAddress(Object obj) {
        return Integer.toHexString(System.identityHashCode(obj));
    }

    public static final String toDebugString(Continuation<?> continuation) {
        Object objN;
        if (continuation instanceof DispatchedContinuation) {
            return continuation.toString();
        }
        try {
            objN = continuation + '@' + getHexAddress(continuation);
        } catch (Throwable th2) {
            objN = uh.a.n(th2);
        }
        if (h.a(objN) != null) {
            objN = continuation.getClass().getName() + '@' + getHexAddress(continuation);
        }
        return (String) objN;
    }
}

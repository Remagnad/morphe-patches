package kotlinx.coroutines.channels;

import kotlin.coroutines.Continuation;
import kotlinx.coroutines.internal.StackTraceRecoveryKt;
import kotlinx.coroutines.selects.SelectClause2;
import mm.n;
import um.c;

/* JADX INFO: loaded from: classes2.dex */
public interface SendChannel<E> {

    public static final class DefaultImpls {
        public static /* synthetic */ boolean close$default(SendChannel sendChannel, Throwable th2, int i6, Object obj) {
            if (obj != null) {
                throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: close");
            }
            if ((i6 & 1) != 0) {
                th2 = null;
            }
            return sendChannel.close(th2);
        }

        public static /* synthetic */ void isClosedForSend$annotations() {
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static <E> boolean offer(SendChannel<? super E> sendChannel, E e3) throws Throwable {
            Object objMo204trySendJP2dKIU = sendChannel.mo204trySendJP2dKIU(e3);
            if (ChannelResult.m219isSuccessimpl(objMo204trySendJP2dKIU)) {
                return true;
            }
            Throwable thM213exceptionOrNullimpl = ChannelResult.m213exceptionOrNullimpl(objMo204trySendJP2dKIU);
            if (thM213exceptionOrNullimpl == null) {
                return false;
            }
            throw StackTraceRecoveryKt.recoverStackTrace(thM213exceptionOrNullimpl);
        }
    }

    boolean close(Throwable th2);

    SelectClause2<E, SendChannel<E>> getOnSend();

    void invokeOnClose(c cVar);

    boolean isClosedForSend();

    boolean offer(E e3);

    Object send(E e3, Continuation<? super n> continuation);

    /* JADX INFO: renamed from: trySend-JP2dKIU */
    Object mo204trySendJP2dKIU(E e3);
}

package kotlinx.coroutines.channels;

import java.util.concurrent.CancellationException;

/* JADX INFO: loaded from: classes2.dex */
public interface BroadcastChannel<E> extends SendChannel<E> {

    public static final class DefaultImpls {
        public static /* synthetic */ void cancel$default(BroadcastChannel broadcastChannel, CancellationException cancellationException, int i6, Object obj) {
            if (obj != null) {
                throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: cancel");
            }
            if ((i6 & 1) != 0) {
                cancellationException = null;
            }
            broadcastChannel.cancel(cancellationException);
        }

        public static <E> boolean offer(BroadcastChannel<E> broadcastChannel, E e3) {
            return SendChannel.DefaultImpls.offer(broadcastChannel, e3);
        }

        public static /* synthetic */ boolean cancel$default(BroadcastChannel broadcastChannel, Throwable th2, int i6, Object obj) {
            if (obj != null) {
                throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: cancel");
            }
            if ((i6 & 1) != 0) {
                th2 = null;
            }
            return broadcastChannel.cancel(th2);
        }
    }

    void cancel(CancellationException cancellationException);

    /* synthetic */ boolean cancel(Throwable th2);

    ReceiveChannel<E> openSubscription();
}

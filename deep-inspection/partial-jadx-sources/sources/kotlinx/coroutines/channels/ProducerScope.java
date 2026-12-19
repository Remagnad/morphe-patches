package kotlinx.coroutines.channels;

import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public interface ProducerScope<E> extends CoroutineScope, SendChannel<E> {

    public static final class DefaultImpls {
        public static <E> boolean offer(ProducerScope<? super E> producerScope, E e3) {
            return SendChannel.DefaultImpls.offer(producerScope, e3);
        }
    }

    SendChannel<E> getChannel();
}

package kotlinx.coroutines.channels;

import kotlinx.coroutines.internal.LockFreeLinkedListNode;
import kotlinx.coroutines.internal.Symbol;

/* JADX INFO: loaded from: classes2.dex */
public interface ReceiveOrClosed<E> {
    void completeResumeReceive(E e3);

    Object getOfferResult();

    Symbol tryResumeReceive(E e3, LockFreeLinkedListNode.PrepareOp prepareOp);
}

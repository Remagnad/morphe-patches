package kotlinx.coroutines.channels;

import androidx.appcompat.widget.b3;
import androidx.fragment.app.y;
import gi.k;
import java.util.Arrays;
import java.util.concurrent.locks.ReentrantLock;
import kotlinx.coroutines.internal.AtomicKt;
import kotlinx.coroutines.internal.OnUndeliveredElementKt;
import kotlinx.coroutines.internal.Symbol;
import kotlinx.coroutines.internal.UndeliveredElementException;
import kotlinx.coroutines.selects.SelectInstance;
import kotlinx.coroutines.selects.SelectKt;
import um.c;

/* JADX INFO: loaded from: classes2.dex */
public class ArrayChannel<E> extends AbstractChannel<E> {
    private Object[] buffer;
    private final int capacity;
    private int head;
    private final ReentrantLock lock;
    private final BufferOverflow onBufferOverflow;
    private volatile /* synthetic */ int size;

    public /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[BufferOverflow.values().length];
            iArr[BufferOverflow.SUSPEND.ordinal()] = 1;
            iArr[BufferOverflow.DROP_LATEST.ordinal()] = 2;
            iArr[BufferOverflow.DROP_OLDEST.ordinal()] = 3;
            $EnumSwitchMapping$0 = iArr;
        }
    }

    public ArrayChannel(int i6, BufferOverflow bufferOverflow, c cVar) {
        super(cVar);
        this.capacity = i6;
        this.onBufferOverflow = bufferOverflow;
        if (!(i6 >= 1)) {
            throw new IllegalArgumentException(b3.d("ArrayChannel capacity must be at least 1, but ", i6, " was specified").toString());
        }
        this.lock = new ReentrantLock();
        int iMin = Math.min(i6, 8);
        Object[] objArr = new Object[iMin];
        Arrays.fill(objArr, 0, iMin, AbstractChannelKt.EMPTY);
        this.buffer = objArr;
        this.size = 0;
    }

    private final void enqueueElement(int i6, E e3) {
        if (i6 < this.capacity) {
            ensureCapacity(i6);
            Object[] objArr = this.buffer;
            objArr[(this.head + i6) % objArr.length] = e3;
        } else {
            Object[] objArr2 = this.buffer;
            int i10 = this.head;
            objArr2[i10 % objArr2.length] = null;
            objArr2[(i6 + i10) % objArr2.length] = e3;
            this.head = (i10 + 1) % objArr2.length;
        }
    }

    private final void ensureCapacity(int i6) {
        Object[] objArr = this.buffer;
        if (i6 >= objArr.length) {
            int iMin = Math.min(objArr.length * 2, this.capacity);
            Object[] objArr2 = new Object[iMin];
            for (int i10 = 0; i10 < i6; i10++) {
                Object[] objArr3 = this.buffer;
                objArr2[i10] = objArr3[(this.head + i10) % objArr3.length];
            }
            Arrays.fill(objArr2, i6, iMin, AbstractChannelKt.EMPTY);
            this.buffer = objArr2;
            this.head = 0;
        }
    }

    private final Symbol updateBufferSize(int i6) {
        if (i6 < this.capacity) {
            this.size = i6 + 1;
            return null;
        }
        int i10 = WhenMappings.$EnumSwitchMapping$0[this.onBufferOverflow.ordinal()];
        if (i10 == 1) {
            return AbstractChannelKt.OFFER_FAILED;
        }
        if (i10 == 2) {
            return AbstractChannelKt.OFFER_SUCCESS;
        }
        if (i10 == 3) {
            return null;
        }
        throw new y();
    }

    @Override // kotlinx.coroutines.channels.AbstractChannel
    public boolean enqueueReceiveInternal(Receive<? super E> receive) {
        ReentrantLock reentrantLock = this.lock;
        reentrantLock.lock();
        try {
            return super.enqueueReceiveInternal(receive);
        } finally {
            reentrantLock.unlock();
        }
    }

    @Override // kotlinx.coroutines.channels.AbstractSendChannel
    public Object enqueueSend(Send send) {
        ReentrantLock reentrantLock = this.lock;
        reentrantLock.lock();
        try {
            return super.enqueueSend(send);
        } finally {
            reentrantLock.unlock();
        }
    }

    @Override // kotlinx.coroutines.channels.AbstractSendChannel
    public String getBufferDebugString() {
        return "(buffer:capacity=" + this.capacity + ",size=" + this.size + ')';
    }

    @Override // kotlinx.coroutines.channels.AbstractChannel
    public final boolean isBufferAlwaysEmpty() {
        return false;
    }

    @Override // kotlinx.coroutines.channels.AbstractSendChannel
    public final boolean isBufferAlwaysFull() {
        return false;
    }

    @Override // kotlinx.coroutines.channels.AbstractChannel
    public final boolean isBufferEmpty() {
        return this.size == 0;
    }

    @Override // kotlinx.coroutines.channels.AbstractSendChannel
    public final boolean isBufferFull() {
        return this.size == this.capacity && this.onBufferOverflow == BufferOverflow.SUSPEND;
    }

    @Override // kotlinx.coroutines.channels.AbstractChannel, kotlinx.coroutines.channels.ReceiveChannel
    public boolean isClosedForReceive() {
        ReentrantLock reentrantLock = this.lock;
        reentrantLock.lock();
        try {
            return super.isClosedForReceive();
        } finally {
            reentrantLock.unlock();
        }
    }

    @Override // kotlinx.coroutines.channels.AbstractChannel, kotlinx.coroutines.channels.ReceiveChannel
    public boolean isEmpty() {
        ReentrantLock reentrantLock = this.lock;
        reentrantLock.lock();
        try {
            return isEmptyImpl();
        } finally {
            reentrantLock.unlock();
        }
    }

    @Override // kotlinx.coroutines.channels.AbstractSendChannel
    public Object offerInternal(E e3) {
        ReentrantLock reentrantLock = this.lock;
        reentrantLock.lock();
        try {
            int i6 = this.size;
            Closed<?> closedForSend = getClosedForSend();
            if (closedForSend != null) {
                reentrantLock.unlock();
                return closedForSend;
            }
            Symbol symbolUpdateBufferSize = updateBufferSize(i6);
            if (symbolUpdateBufferSize != null) {
                reentrantLock.unlock();
                return symbolUpdateBufferSize;
            }
            if (i6 == 0) {
                while (true) {
                    ReceiveOrClosed<E> receiveOrClosedTakeFirstReceiveOrPeekClosed = takeFirstReceiveOrPeekClosed();
                    if (receiveOrClosedTakeFirstReceiveOrPeekClosed == null) {
                        break;
                    }
                    if (receiveOrClosedTakeFirstReceiveOrPeekClosed instanceof Closed) {
                        this.size = i6;
                        reentrantLock.unlock();
                        return receiveOrClosedTakeFirstReceiveOrPeekClosed;
                    }
                    if (receiveOrClosedTakeFirstReceiveOrPeekClosed.tryResumeReceive(e3, null) != null) {
                        this.size = i6;
                        reentrantLock.unlock();
                        receiveOrClosedTakeFirstReceiveOrPeekClosed.completeResumeReceive(e3);
                        return receiveOrClosedTakeFirstReceiveOrPeekClosed.getOfferResult();
                    }
                }
            }
            enqueueElement(i6, e3);
            Symbol symbol = AbstractChannelKt.OFFER_SUCCESS;
            reentrantLock.unlock();
            return symbol;
        } catch (Throwable th2) {
            reentrantLock.unlock();
            throw th2;
        }
    }

    @Override // kotlinx.coroutines.channels.AbstractSendChannel
    public Object offerSelectInternal(E e3, SelectInstance<?> selectInstance) {
        ReentrantLock reentrantLock = this.lock;
        reentrantLock.lock();
        try {
            int i6 = this.size;
            Closed<?> closedForSend = getClosedForSend();
            if (closedForSend != null) {
                reentrantLock.unlock();
                return closedForSend;
            }
            Symbol symbolUpdateBufferSize = updateBufferSize(i6);
            if (symbolUpdateBufferSize != null) {
                reentrantLock.unlock();
                return symbolUpdateBufferSize;
            }
            if (i6 == 0) {
                while (true) {
                    AbstractSendChannel.TryOfferDesc<E> tryOfferDescDescribeTryOffer = describeTryOffer(e3);
                    Object objPerformAtomicTrySelect = selectInstance.performAtomicTrySelect(tryOfferDescDescribeTryOffer);
                    if (objPerformAtomicTrySelect != null) {
                        if (objPerformAtomicTrySelect == AbstractChannelKt.OFFER_FAILED) {
                            break;
                        }
                        if (objPerformAtomicTrySelect != AtomicKt.RETRY_ATOMIC) {
                            if (objPerformAtomicTrySelect != SelectKt.getALREADY_SELECTED() && !(objPerformAtomicTrySelect instanceof Closed)) {
                                throw new IllegalStateException(("performAtomicTrySelect(describeTryOffer) returned " + objPerformAtomicTrySelect).toString());
                            }
                            this.size = i6;
                            reentrantLock.unlock();
                            return objPerformAtomicTrySelect;
                        }
                    } else {
                        this.size = i6;
                        ReceiveOrClosed<? super E> result = tryOfferDescDescribeTryOffer.getResult();
                        reentrantLock.unlock();
                        k.j(result);
                        ReceiveOrClosed<? super E> receiveOrClosed = result;
                        receiveOrClosed.completeResumeReceive(e3);
                        return receiveOrClosed.getOfferResult();
                    }
                }
            }
            if (selectInstance.trySelect()) {
                enqueueElement(i6, e3);
                Symbol symbol = AbstractChannelKt.OFFER_SUCCESS;
                reentrantLock.unlock();
                return symbol;
            }
            this.size = i6;
            Object already_selected = SelectKt.getALREADY_SELECTED();
            reentrantLock.unlock();
            return already_selected;
        } catch (Throwable th2) {
            reentrantLock.unlock();
            throw th2;
        }
    }

    @Override // kotlinx.coroutines.channels.AbstractChannel
    public void onCancelIdempotent(boolean z2) {
        c cVar = this.onUndeliveredElement;
        ReentrantLock reentrantLock = this.lock;
        reentrantLock.lock();
        try {
            int i6 = this.size;
            UndeliveredElementException undeliveredElementExceptionCallUndeliveredElementCatchingException = null;
            for (int i10 = 0; i10 < i6; i10++) {
                Object obj = this.buffer[this.head];
                if (cVar != null && obj != AbstractChannelKt.EMPTY) {
                    undeliveredElementExceptionCallUndeliveredElementCatchingException = OnUndeliveredElementKt.callUndeliveredElementCatchingException(cVar, obj, undeliveredElementExceptionCallUndeliveredElementCatchingException);
                }
                Object[] objArr = this.buffer;
                int i11 = this.head;
                objArr[i11] = AbstractChannelKt.EMPTY;
                this.head = (i11 + 1) % objArr.length;
            }
            this.size = 0;
            reentrantLock.unlock();
            super.onCancelIdempotent(z2);
            if (undeliveredElementExceptionCallUndeliveredElementCatchingException != null) {
                throw undeliveredElementExceptionCallUndeliveredElementCatchingException;
            }
        } catch (Throwable th2) {
            reentrantLock.unlock();
            throw th2;
        }
    }

    @Override // kotlinx.coroutines.channels.AbstractChannel
    public Object pollInternal() {
        ReentrantLock reentrantLock = this.lock;
        reentrantLock.lock();
        try {
            int i6 = this.size;
            if (i6 == 0) {
                Object closedForSend = getClosedForSend();
                if (closedForSend == null) {
                    closedForSend = AbstractChannelKt.POLL_FAILED;
                }
                reentrantLock.unlock();
                return closedForSend;
            }
            Object[] objArr = this.buffer;
            int i10 = this.head;
            Object obj = objArr[i10];
            Send send = null;
            objArr[i10] = null;
            this.size = i6 - 1;
            Object pollResult = AbstractChannelKt.POLL_FAILED;
            boolean z2 = false;
            if (i6 == this.capacity) {
                Send send2 = null;
                while (true) {
                    Send sendTakeFirstSendOrPeekClosed = takeFirstSendOrPeekClosed();
                    if (sendTakeFirstSendOrPeekClosed == null) {
                        send = send2;
                        break;
                    }
                    if (sendTakeFirstSendOrPeekClosed.tryResumeSend(null) != null) {
                        pollResult = sendTakeFirstSendOrPeekClosed.getPollResult();
                        z2 = true;
                        send = sendTakeFirstSendOrPeekClosed;
                        break;
                    }
                    sendTakeFirstSendOrPeekClosed.undeliveredElement();
                    send2 = sendTakeFirstSendOrPeekClosed;
                }
            }
            if (pollResult != AbstractChannelKt.POLL_FAILED && !(pollResult instanceof Closed)) {
                this.size = i6;
                Object[] objArr2 = this.buffer;
                objArr2[(this.head + i6) % objArr2.length] = pollResult;
            }
            this.head = (this.head + 1) % this.buffer.length;
            reentrantLock.unlock();
            if (z2) {
                k.j(send);
                send.completeResumeSend();
            }
            return obj;
        } catch (Throwable th2) {
            reentrantLock.unlock();
            throw th2;
        }
    }

    @Override // kotlinx.coroutines.channels.AbstractChannel
    public Object pollSelectInternal(SelectInstance<?> selectInstance) {
        boolean z2;
        ReentrantLock reentrantLock = this.lock;
        reentrantLock.lock();
        try {
            int i6 = this.size;
            if (i6 == 0) {
                Object closedForSend = getClosedForSend();
                if (closedForSend == null) {
                    closedForSend = AbstractChannelKt.POLL_FAILED;
                }
                reentrantLock.unlock();
                return closedForSend;
            }
            Object[] objArr = this.buffer;
            int i10 = this.head;
            Object obj = objArr[i10];
            Object result = null;
            objArr[i10] = null;
            this.size = i6 - 1;
            Object pollResult = AbstractChannelKt.POLL_FAILED;
            if (i6 != this.capacity) {
                z2 = false;
                break;
            }
            while (true) {
                AbstractChannel.TryPollDesc<E> tryPollDescDescribeTryPoll = describeTryPoll();
                Object objPerformAtomicTrySelect = selectInstance.performAtomicTrySelect(tryPollDescDescribeTryPoll);
                if (objPerformAtomicTrySelect != null) {
                    if (objPerformAtomicTrySelect == AbstractChannelKt.POLL_FAILED) {
                        z2 = false;
                        break;
                    }
                    if (objPerformAtomicTrySelect != AtomicKt.RETRY_ATOMIC) {
                        if (objPerformAtomicTrySelect == SelectKt.getALREADY_SELECTED()) {
                            this.size = i6;
                            this.buffer[this.head] = obj;
                            reentrantLock.unlock();
                            return objPerformAtomicTrySelect;
                        }
                        if (objPerformAtomicTrySelect instanceof Closed) {
                            z2 = true;
                            pollResult = objPerformAtomicTrySelect;
                            result = pollResult;
                            break;
                        }
                        throw new IllegalStateException(("performAtomicTrySelect(describeTryOffer) returned " + objPerformAtomicTrySelect).toString());
                    }
                } else {
                    result = tryPollDescDescribeTryPoll.getResult();
                    k.j(result);
                    pollResult = ((Send) result).getPollResult();
                    z2 = true;
                    break;
                }
            }
            if (pollResult != AbstractChannelKt.POLL_FAILED && !(pollResult instanceof Closed)) {
                this.size = i6;
                Object[] objArr2 = this.buffer;
                objArr2[(this.head + i6) % objArr2.length] = pollResult;
            } else if (!selectInstance.trySelect()) {
                this.size = i6;
                this.buffer[this.head] = obj;
                Object already_selected = SelectKt.getALREADY_SELECTED();
                reentrantLock.unlock();
                return already_selected;
            }
            this.head = (this.head + 1) % this.buffer.length;
            reentrantLock.unlock();
            if (z2) {
                k.j(result);
                ((Send) result).completeResumeSend();
            }
            return obj;
        } catch (Throwable th2) {
            reentrantLock.unlock();
            throw th2;
        }
    }
}

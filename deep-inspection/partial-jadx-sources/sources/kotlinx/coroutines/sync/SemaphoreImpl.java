package kotlinx.coroutines.sync;

import android.support.v4.media.e;
import java.util.concurrent.atomic.AtomicIntegerFieldUpdater;
import java.util.concurrent.atomic.AtomicLongFieldUpdater;
import java.util.concurrent.atomic.AtomicReferenceFieldUpdater;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugProbesKt;
import kotlinx.coroutines.CancellableContinuation;
import kotlinx.coroutines.CancellableContinuationImpl;
import kotlinx.coroutines.CancellableContinuationKt;
import kotlinx.coroutines.internal.ConcurrentLinkedListKt;
import kotlinx.coroutines.internal.ConcurrentLinkedListNode;
import kotlinx.coroutines.internal.Segment;
import kotlinx.coroutines.internal.SegmentOrClosed;
import mm.n;
import um.c;

/* JADX INFO: loaded from: classes2.dex */
final class SemaphoreImpl implements Semaphore {
    volatile /* synthetic */ int _availablePermits;
    private volatile /* synthetic */ long deqIdx = 0;
    private volatile /* synthetic */ long enqIdx = 0;
    private volatile /* synthetic */ Object head;
    private final c onCancellationRelease;
    private final int permits;
    private volatile /* synthetic */ Object tail;
    private static final /* synthetic */ AtomicReferenceFieldUpdater head$FU = AtomicReferenceFieldUpdater.newUpdater(SemaphoreImpl.class, Object.class, "head");
    private static final /* synthetic */ AtomicLongFieldUpdater deqIdx$FU = AtomicLongFieldUpdater.newUpdater(SemaphoreImpl.class, "deqIdx");
    private static final /* synthetic */ AtomicReferenceFieldUpdater tail$FU = AtomicReferenceFieldUpdater.newUpdater(SemaphoreImpl.class, Object.class, "tail");
    private static final /* synthetic */ AtomicLongFieldUpdater enqIdx$FU = AtomicLongFieldUpdater.newUpdater(SemaphoreImpl.class, "enqIdx");
    static final /* synthetic */ AtomicIntegerFieldUpdater _availablePermits$FU = AtomicIntegerFieldUpdater.newUpdater(SemaphoreImpl.class, "_availablePermits");

    public SemaphoreImpl(int i6, int i10) {
        this.permits = i6;
        if (!(i6 > 0)) {
            throw new IllegalArgumentException(e.l("Semaphore should have at least 1 permit, but had ", i6).toString());
        }
        if (!(i10 >= 0 && i10 <= i6)) {
            throw new IllegalArgumentException(e.l("The number of acquired permits should be in 0..", i6).toString());
        }
        SemaphoreSegment semaphoreSegment = new SemaphoreSegment(0L, null, 2);
        this.head = semaphoreSegment;
        this.tail = semaphoreSegment;
        this._availablePermits = i6 - i10;
        this.onCancellationRelease = new SemaphoreImpl$onCancellationRelease$1(this);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Object acquireSlowPath(Continuation<? super n> continuation) {
        n nVar;
        CancellableContinuationImpl orCreateCancellableContinuation = CancellableContinuationKt.getOrCreateCancellableContinuation(IntrinsicsKt.intercepted(continuation));
        while (true) {
            boolean zAddAcquireToQueue = addAcquireToQueue(orCreateCancellableContinuation);
            nVar = n.f17980a;
            if (zAddAcquireToQueue) {
                break;
            }
            if (_availablePermits$FU.getAndDecrement(this) > 0) {
                orCreateCancellableContinuation.resume(nVar, this.onCancellationRelease);
                break;
            }
        }
        Object result = orCreateCancellableContinuation.getResult();
        if (result == IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
            DebugProbesKt.probeCoroutineSuspended(continuation);
        }
        return result == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? result : nVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean addAcquireToQueue(CancellableContinuation<? super n> cancellableContinuation) {
        Object objM252constructorimpl;
        boolean z2;
        SemaphoreSegment semaphoreSegment = (SemaphoreSegment) this.tail;
        long andIncrement = enqIdx$FU.getAndIncrement(this);
        long j10 = andIncrement / ((long) SemaphoreKt.SEGMENT_SIZE);
        do {
            Segment segment = semaphoreSegment;
            while (true) {
                if (segment.getId() >= j10 && !segment.getRemoved()) {
                    objM252constructorimpl = SegmentOrClosed.m252constructorimpl(segment);
                    break;
                }
                Object nextOrClosed = segment.getNextOrClosed();
                if (nextOrClosed == ConcurrentLinkedListKt.CLOSED) {
                    objM252constructorimpl = SegmentOrClosed.m252constructorimpl(ConcurrentLinkedListKt.CLOSED);
                    break;
                }
                Segment segmentCreateSegment = (Segment) ((ConcurrentLinkedListNode) nextOrClosed);
                if (segmentCreateSegment == null) {
                    segmentCreateSegment = SemaphoreKt.createSegment(segment.getId() + 1, (SemaphoreSegment) segment);
                    if (segment.trySetNext(segmentCreateSegment)) {
                        if (segment.getRemoved()) {
                            segment.remove();
                        }
                    }
                }
                segment = segmentCreateSegment;
            }
            if (!SegmentOrClosed.m257isClosedimpl(objM252constructorimpl)) {
                Segment segmentM255getSegmentimpl = SegmentOrClosed.m255getSegmentimpl(objM252constructorimpl);
                while (true) {
                    Segment segment2 = (Segment) this.tail;
                    if (segment2.getId() < segmentM255getSegmentimpl.getId()) {
                        if (!segmentM255getSegmentimpl.tryIncPointers$kotlinx_coroutines_core()) {
                            z2 = false;
                            break;
                        }
                        if (tail$FU.compareAndSet(this, segment2, segmentM255getSegmentimpl)) {
                            if (segment2.decPointers$kotlinx_coroutines_core()) {
                                segment2.remove();
                            }
                        } else if (segmentM255getSegmentimpl.decPointers$kotlinx_coroutines_core()) {
                            segmentM255getSegmentimpl.remove();
                        }
                    }
                    z2 = true;
                    break;
                }
            } else {
                break;
            }
        } while (!z2);
        SemaphoreSegment semaphoreSegment2 = (SemaphoreSegment) SegmentOrClosed.m255getSegmentimpl(objM252constructorimpl);
        int i6 = (int) (andIncrement % ((long) SemaphoreKt.SEGMENT_SIZE));
        if (semaphoreSegment2.acquirers.compareAndSet(i6, null, cancellableContinuation)) {
            cancellableContinuation.invokeOnCancellation(new CancelSemaphoreAcquisitionHandler(semaphoreSegment2, i6));
            return true;
        }
        if (!semaphoreSegment2.acquirers.compareAndSet(i6, SemaphoreKt.PERMIT, SemaphoreKt.TAKEN)) {
            return false;
        }
        cancellableContinuation.resume(n.f17980a, this.onCancellationRelease);
        return true;
    }

    private final boolean tryResumeAcquire(CancellableContinuation<? super n> cancellableContinuation) {
        Object objTryResume = cancellableContinuation.tryResume(n.f17980a, null, this.onCancellationRelease);
        if (objTryResume == null) {
            return false;
        }
        cancellableContinuation.completeResume(objTryResume);
        return true;
    }

    private final boolean tryResumeNextFromQueue() {
        Object objM252constructorimpl;
        int i6;
        boolean z2;
        SemaphoreSegment semaphoreSegment = (SemaphoreSegment) this.head;
        long andIncrement = deqIdx$FU.getAndIncrement(this);
        long j10 = andIncrement / ((long) SemaphoreKt.SEGMENT_SIZE);
        do {
            Segment segment = semaphoreSegment;
            while (true) {
                if (segment.getId() >= j10 && !segment.getRemoved()) {
                    objM252constructorimpl = SegmentOrClosed.m252constructorimpl(segment);
                    break;
                }
                Object nextOrClosed = segment.getNextOrClosed();
                if (nextOrClosed == ConcurrentLinkedListKt.CLOSED) {
                    objM252constructorimpl = SegmentOrClosed.m252constructorimpl(ConcurrentLinkedListKt.CLOSED);
                    break;
                }
                Segment segmentCreateSegment = (Segment) ((ConcurrentLinkedListNode) nextOrClosed);
                if (segmentCreateSegment == null) {
                    segmentCreateSegment = SemaphoreKt.createSegment(segment.getId() + 1, (SemaphoreSegment) segment);
                    if (segment.trySetNext(segmentCreateSegment)) {
                        if (segment.getRemoved()) {
                            segment.remove();
                        }
                    }
                }
                segment = segmentCreateSegment;
            }
            if (SegmentOrClosed.m257isClosedimpl(objM252constructorimpl)) {
                break;
            }
            Segment segmentM255getSegmentimpl = SegmentOrClosed.m255getSegmentimpl(objM252constructorimpl);
            while (true) {
                Segment segment2 = (Segment) this.head;
                if (segment2.getId() < segmentM255getSegmentimpl.getId()) {
                    if (!segmentM255getSegmentimpl.tryIncPointers$kotlinx_coroutines_core()) {
                        z2 = false;
                        break;
                    }
                    if (head$FU.compareAndSet(this, segment2, segmentM255getSegmentimpl)) {
                        if (segment2.decPointers$kotlinx_coroutines_core()) {
                            segment2.remove();
                        }
                    } else if (segmentM255getSegmentimpl.decPointers$kotlinx_coroutines_core()) {
                        segmentM255getSegmentimpl.remove();
                    }
                }
                z2 = true;
                break;
            }
        } while (!z2);
        SemaphoreSegment semaphoreSegment2 = (SemaphoreSegment) SegmentOrClosed.m255getSegmentimpl(objM252constructorimpl);
        semaphoreSegment2.cleanPrev();
        if (semaphoreSegment2.getId() > j10) {
            return false;
        }
        int i10 = (int) (andIncrement % ((long) SemaphoreKt.SEGMENT_SIZE));
        Object andSet = semaphoreSegment2.acquirers.getAndSet(i10, SemaphoreKt.PERMIT);
        if (andSet != null) {
            if (andSet == SemaphoreKt.CANCELLED) {
                return false;
            }
            return tryResumeAcquire((CancellableContinuation) andSet);
        }
        int i11 = SemaphoreKt.MAX_SPIN_CYCLES;
        for (i6 = 0; i6 < i11; i6++) {
            if (semaphoreSegment2.acquirers.get(i10) == SemaphoreKt.TAKEN) {
                return true;
            }
        }
        return !semaphoreSegment2.acquirers.compareAndSet(i10, SemaphoreKt.PERMIT, SemaphoreKt.BROKEN);
    }

    @Override // kotlinx.coroutines.sync.Semaphore
    public Object acquire(Continuation<? super n> continuation) {
        Object objAcquireSlowPath;
        int andDecrement = _availablePermits$FU.getAndDecrement(this);
        n nVar = n.f17980a;
        return (andDecrement <= 0 && (objAcquireSlowPath = acquireSlowPath(continuation)) == IntrinsicsKt.getCOROUTINE_SUSPENDED()) ? objAcquireSlowPath : nVar;
    }

    @Override // kotlinx.coroutines.sync.Semaphore
    public int getAvailablePermits() {
        return Math.max(this._availablePermits, 0);
    }

    @Override // kotlinx.coroutines.sync.Semaphore
    public void release() {
        while (true) {
            int i6 = this._availablePermits;
            if (!(i6 < this.permits)) {
                throw new IllegalStateException(("The number of released permits cannot be greater than " + this.permits).toString());
            }
            if (_availablePermits$FU.compareAndSet(this, i6, i6 + 1) && (i6 >= 0 || tryResumeNextFromQueue())) {
                return;
            }
        }
    }

    @Override // kotlinx.coroutines.sync.Semaphore
    public boolean tryAcquire() {
        int i6;
        do {
            i6 = this._availablePermits;
            if (i6 <= 0) {
                return false;
            }
        } while (!_availablePermits$FU.compareAndSet(this, i6, i6 - 1));
        return true;
    }
}

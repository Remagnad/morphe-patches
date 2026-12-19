package kotlinx.coroutines.sync;

import java.util.concurrent.atomic.AtomicReferenceArray;
import kotlinx.coroutines.internal.Segment;

/* JADX INFO: loaded from: classes2.dex */
final class SemaphoreSegment extends Segment<SemaphoreSegment> {
    /* synthetic */ AtomicReferenceArray acquirers;

    public SemaphoreSegment(long j10, SemaphoreSegment semaphoreSegment, int i6) {
        super(j10, semaphoreSegment, i6);
        this.acquirers = new AtomicReferenceArray(SemaphoreKt.SEGMENT_SIZE);
    }

    public final void cancel(int i6) {
        this.acquirers.set(i6, SemaphoreKt.CANCELLED);
        onSlotCleaned();
    }

    public final boolean cas(int i6, Object obj, Object obj2) {
        return this.acquirers.compareAndSet(i6, obj, obj2);
    }

    public final Object get(int i6) {
        return this.acquirers.get(i6);
    }

    public final Object getAndSet(int i6, Object obj) {
        return this.acquirers.getAndSet(i6, obj);
    }

    @Override // kotlinx.coroutines.internal.Segment
    public int getMaxSlots() {
        return SemaphoreKt.SEGMENT_SIZE;
    }

    public final void set(int i6, Object obj) {
        this.acquirers.set(i6, obj);
    }

    public String toString() {
        return "SemaphoreSegment[id=" + getId() + ", hashCode=" + hashCode() + ']';
    }
}

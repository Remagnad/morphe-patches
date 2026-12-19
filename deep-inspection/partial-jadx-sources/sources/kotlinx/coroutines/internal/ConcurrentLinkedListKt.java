package kotlinx.coroutines.internal;

import um.e;

/* JADX INFO: loaded from: classes2.dex */
public final class ConcurrentLinkedListKt {
    private static final Symbol CLOSED = new Symbol("CLOSED");
    private static final int POINTERS_SHIFT = 16;

    public static final <N extends ConcurrentLinkedListNode<N>> N close(N n10) {
        while (true) {
            Object nextOrClosed = n10.getNextOrClosed();
            if (nextOrClosed == CLOSED) {
                return n10;
            }
            ConcurrentLinkedListNode concurrentLinkedListNode = (ConcurrentLinkedListNode) nextOrClosed;
            if (concurrentLinkedListNode != null) {
                n10 = (N) concurrentLinkedListNode;
            } else if (n10.markAsClosed()) {
                return n10;
            }
        }
    }

    private static final <S extends Segment<S>> Object findSegmentInternal(S s10, long j10, e eVar) {
        while (true) {
            if (s10.getId() >= j10 && !s10.getRemoved()) {
                return SegmentOrClosed.m252constructorimpl(s10);
            }
            Object nextOrClosed = s10.getNextOrClosed();
            if (nextOrClosed == CLOSED) {
                return SegmentOrClosed.m252constructorimpl(CLOSED);
            }
            Segment segment = (Segment) ((ConcurrentLinkedListNode) nextOrClosed);
            if (segment == null) {
                segment = (Segment) eVar.invoke(Long.valueOf(s10.getId() + 1), s10);
                if (s10.trySetNext(segment)) {
                    if (s10.getRemoved()) {
                        s10.remove();
                    }
                }
            }
            s10 = (S) segment;
        }
    }

    private static /* synthetic */ void getCLOSED$annotations() {
    }
}

package kotlinx.coroutines.internal;

import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.atomic.AtomicLongFieldUpdater;
import java.util.concurrent.atomic.AtomicReferenceArray;
import java.util.concurrent.atomic.AtomicReferenceFieldUpdater;
import kotlin.jvm.internal.f;
import um.c;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
public final class LockFreeTaskQueueCore<E> {
    public static final int ADD_CLOSED = 2;
    public static final int ADD_FROZEN = 1;
    public static final int ADD_SUCCESS = 0;
    public static final int CAPACITY_BITS = 30;
    public static final long CLOSED_MASK = 2305843009213693952L;
    public static final int CLOSED_SHIFT = 61;
    public static final long FROZEN_MASK = 1152921504606846976L;
    public static final int FROZEN_SHIFT = 60;
    public static final long HEAD_MASK = 1073741823;
    public static final int HEAD_SHIFT = 0;
    public static final int INITIAL_CAPACITY = 8;
    public static final int MAX_CAPACITY_MASK = 1073741823;
    public static final int MIN_ADD_SPIN_CAPACITY = 1024;
    public static final long TAIL_MASK = 1152921503533105152L;
    public static final int TAIL_SHIFT = 30;
    private volatile /* synthetic */ Object _next = null;
    private volatile /* synthetic */ long _state = 0;
    private /* synthetic */ AtomicReferenceArray array;
    private final int capacity;
    private final int mask;
    private final boolean singleConsumer;
    public static final Companion Companion = new Companion(null);
    public static final Symbol REMOVE_FROZEN = new Symbol("REMOVE_FROZEN");
    private static final /* synthetic */ AtomicReferenceFieldUpdater _next$FU = AtomicReferenceFieldUpdater.newUpdater(LockFreeTaskQueueCore.class, Object.class, "_next");
    private static final /* synthetic */ AtomicLongFieldUpdater _state$FU = AtomicLongFieldUpdater.newUpdater(LockFreeTaskQueueCore.class, "_state");

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public final int addFailReason(long j10) {
            return (j10 & LockFreeTaskQueueCore.CLOSED_MASK) != 0 ? 2 : 1;
        }

        public final long updateHead(long j10, int i6) {
            return wo(j10, LockFreeTaskQueueCore.HEAD_MASK) | (((long) i6) << 0);
        }

        public final long updateTail(long j10, int i6) {
            return wo(j10, LockFreeTaskQueueCore.TAIL_MASK) | (((long) i6) << 30);
        }

        public final <T> T withState(long j10, e eVar) {
            return (T) eVar.invoke(Integer.valueOf((int) ((LockFreeTaskQueueCore.HEAD_MASK & j10) >> 0)), Integer.valueOf((int) ((j10 & LockFreeTaskQueueCore.TAIL_MASK) >> 30)));
        }

        public final long wo(long j10, long j11) {
            return j10 & (~j11);
        }
    }

    public static final class Placeholder {
        public final int index;

        public Placeholder(int i6) {
            this.index = i6;
        }
    }

    public LockFreeTaskQueueCore(int i6, boolean z2) {
        this.capacity = i6;
        this.singleConsumer = z2;
        int i10 = i6 - 1;
        this.mask = i10;
        this.array = new AtomicReferenceArray(i6);
        if (!(i10 <= 1073741823)) {
            throw new IllegalStateException("Check failed.".toString());
        }
        if (!((i6 & i10) == 0)) {
            throw new IllegalStateException("Check failed.".toString());
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    private final LockFreeTaskQueueCore<E> allocateNextCopy(long j10) {
        LockFreeTaskQueueCore<E> lockFreeTaskQueueCore = new LockFreeTaskQueueCore<>(this.capacity * 2, this.singleConsumer);
        int i6 = (int) ((HEAD_MASK & j10) >> 0);
        int i10 = (int) ((TAIL_MASK & j10) >> 30);
        while (true) {
            int i11 = this.mask;
            if ((i6 & i11) == (i10 & i11)) {
                lockFreeTaskQueueCore._state = Companion.wo(j10, FROZEN_MASK);
                return lockFreeTaskQueueCore;
            }
            Object placeholder = this.array.get(i11 & i6);
            if (placeholder == null) {
                placeholder = new Placeholder(i6);
            }
            lockFreeTaskQueueCore.array.set(lockFreeTaskQueueCore.mask & i6, placeholder);
            i6++;
        }
    }

    private final LockFreeTaskQueueCore<E> allocateOrGetNextCopy(long j10) {
        while (true) {
            LockFreeTaskQueueCore<E> lockFreeTaskQueueCore = (LockFreeTaskQueueCore) this._next;
            if (lockFreeTaskQueueCore != null) {
                return lockFreeTaskQueueCore;
            }
            _next$FU.compareAndSet(this, null, allocateNextCopy(j10));
        }
    }

    private final LockFreeTaskQueueCore<E> fillPlaceholder(int i6, E e3) {
        Object obj = this.array.get(this.mask & i6);
        if (!(obj instanceof Placeholder) || ((Placeholder) obj).index != i6) {
            return null;
        }
        this.array.set(i6 & this.mask, e3);
        return this;
    }

    private final long markFrozen() {
        long j10;
        long j11;
        do {
            j10 = this._state;
            if ((j10 & FROZEN_MASK) != 0) {
                return j10;
            }
            j11 = j10 | FROZEN_MASK;
        } while (!_state$FU.compareAndSet(this, j10, j11));
        return j11;
    }

    private final LockFreeTaskQueueCore<E> removeSlowPath(int i6, int i10) {
        long j10;
        int i11;
        do {
            j10 = this._state;
            i11 = (int) ((HEAD_MASK & j10) >> 0);
            if ((FROZEN_MASK & j10) != 0) {
                return next();
            }
        } while (!_state$FU.compareAndSet(this, j10, Companion.updateHead(j10, i10)));
        this.array.set(this.mask & i11, null);
        return null;
    }

    public final int addLast(E e3) {
        while (true) {
            long j10 = this._state;
            if ((3458764513820540928L & j10) != 0) {
                return Companion.addFailReason(j10);
            }
            int i6 = (int) ((HEAD_MASK & j10) >> 0);
            int i10 = (int) ((TAIL_MASK & j10) >> 30);
            int i11 = this.mask;
            if (((i10 + 2) & i11) == (i6 & i11)) {
                return 1;
            }
            if (!this.singleConsumer && this.array.get(i10 & i11) != null) {
                int i12 = this.capacity;
                if (i12 < 1024 || ((i10 - i6) & MAX_CAPACITY_MASK) > (i12 >> 1)) {
                    return 1;
                }
            } else if (_state$FU.compareAndSet(this, j10, Companion.updateTail(j10, (i10 + 1) & MAX_CAPACITY_MASK))) {
                this.array.set(i10 & i11, e3);
                while ((this._state & FROZEN_MASK) != 0 && (this = this.next().fillPlaceholder(i10, e3)) != null) {
                }
                return 0;
            }
        }
    }

    public final boolean close() {
        long j10;
        do {
            j10 = this._state;
            if ((j10 & CLOSED_MASK) != 0) {
                return true;
            }
            if ((FROZEN_MASK & j10) != 0) {
                return false;
            }
        } while (!_state$FU.compareAndSet(this, j10, j10 | CLOSED_MASK));
        return true;
    }

    public final int getSize() {
        long j10 = this._state;
        return 1073741823 & (((int) ((j10 & TAIL_MASK) >> 30)) - ((int) ((HEAD_MASK & j10) >> 0)));
    }

    public final boolean isClosed() {
        return (this._state & CLOSED_MASK) != 0;
    }

    public final boolean isEmpty() {
        long j10 = this._state;
        return ((int) ((HEAD_MASK & j10) >> 0)) == ((int) ((j10 & TAIL_MASK) >> 30));
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final <R> List<R> map(c cVar) {
        ArrayList arrayList = new ArrayList(this.capacity);
        long j10 = this._state;
        int i6 = (int) ((HEAD_MASK & j10) >> 0);
        int i10 = (int) ((j10 & TAIL_MASK) >> 30);
        while (true) {
            int i11 = this.mask;
            if ((i6 & i11) == (i10 & i11)) {
                return arrayList;
            }
            Object obj = this.array.get(i11 & i6);
            if (obj != null && !(obj instanceof Placeholder)) {
                arrayList.add(cVar.invoke(obj));
            }
            i6++;
        }
    }

    public final LockFreeTaskQueueCore<E> next() {
        return allocateOrGetNextCopy(markFrozen());
    }

    public final Object removeFirstOrNull() {
        while (true) {
            long j10 = this._state;
            if ((FROZEN_MASK & j10) != 0) {
                return REMOVE_FROZEN;
            }
            int i6 = (int) ((HEAD_MASK & j10) >> 0);
            int i10 = (int) ((TAIL_MASK & j10) >> 30);
            int i11 = this.mask;
            if ((i10 & i11) == (i6 & i11)) {
                return null;
            }
            Object obj = this.array.get(i11 & i6);
            if (obj == null) {
                if (this.singleConsumer) {
                    return null;
                }
            } else {
                if (obj instanceof Placeholder) {
                    return null;
                }
                int i12 = (i6 + 1) & MAX_CAPACITY_MASK;
                if (_state$FU.compareAndSet(this, j10, Companion.updateHead(j10, i12))) {
                    this.array.set(this.mask & i6, null);
                    return obj;
                }
                if (this.singleConsumer) {
                    do {
                        this = this.removeSlowPath(i6, i12);
                    } while (this != null);
                    return obj;
                }
            }
        }
    }
}

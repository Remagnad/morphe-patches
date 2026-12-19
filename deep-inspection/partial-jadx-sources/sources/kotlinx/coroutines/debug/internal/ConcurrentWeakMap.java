package kotlinx.coroutines.debug.internal;

import androidx.fragment.app.y;
import gi.k;
import java.lang.ref.Reference;
import java.lang.ref.ReferenceQueue;
import java.util.Iterator;
import java.util.Map;
import java.util.NoSuchElementException;
import java.util.Set;
import java.util.concurrent.atomic.AtomicIntegerFieldUpdater;
import java.util.concurrent.atomic.AtomicReferenceArray;
import nm.f;
import nm.g;
import um.e;
import vm.a;

/* JADX INFO: loaded from: classes2.dex */
public final class ConcurrentWeakMap<K, V> extends f {
    private static final /* synthetic */ AtomicIntegerFieldUpdater _size$FU = AtomicIntegerFieldUpdater.newUpdater(ConcurrentWeakMap.class, "_size");
    private volatile /* synthetic */ int _size;
    volatile /* synthetic */ Object core;
    private final ReferenceQueue<K> weakRefQueue;

    public final class Core {
        private static final /* synthetic */ AtomicIntegerFieldUpdater load$FU = AtomicIntegerFieldUpdater.newUpdater(Core.class, "load");
        private final int allocated;
        /* synthetic */ AtomicReferenceArray keys;
        private volatile /* synthetic */ int load = 0;
        private final int shift;
        private final int threshold;
        /* synthetic */ AtomicReferenceArray values;

        public final class KeyValueIterator<E> implements Iterator<E>, a {
            private final e factory;
            private int index = -1;
            private K key;
            private V value;

            public KeyValueIterator(e eVar) {
                this.factory = eVar;
                findNext();
            }

            private final void findNext() {
                K k10;
                while (true) {
                    int i6 = this.index + 1;
                    this.index = i6;
                    if (i6 >= ((Core) Core.this).allocated) {
                        return;
                    }
                    HashedWeakRef hashedWeakRef = (HashedWeakRef) Core.this.keys.get(this.index);
                    if (hashedWeakRef != null && (k10 = (K) hashedWeakRef.get()) != null) {
                        this.key = k10;
                        Object obj = (V) Core.this.values.get(this.index);
                        if (obj instanceof Marked) {
                            obj = (V) ((Marked) obj).ref;
                        }
                        if (obj != null) {
                            this.value = (V) obj;
                            return;
                        }
                    }
                }
            }

            @Override // java.util.Iterator
            public boolean hasNext() {
                return this.index < ((Core) Core.this).allocated;
            }

            @Override // java.util.Iterator
            public E next() {
                if (this.index >= ((Core) Core.this).allocated) {
                    throw new NoSuchElementException();
                }
                e eVar = this.factory;
                K k10 = this.key;
                if (k10 == null) {
                    k.Z("key");
                    throw null;
                }
                V v2 = this.value;
                if (v2 == null) {
                    k.Z("value");
                    throw null;
                }
                E e3 = (E) eVar.invoke(k10, v2);
                findNext();
                return e3;
            }

            @Override // java.util.Iterator
            public Void remove() {
                ConcurrentWeakMapKt.noImpl();
                throw new y();
            }
        }

        public Core(int i6) {
            this.allocated = i6;
            this.shift = Integer.numberOfLeadingZeros(i6) + 1;
            this.threshold = (i6 * 2) / 3;
            this.keys = new AtomicReferenceArray(i6);
            this.values = new AtomicReferenceArray(i6);
        }

        private final int index(int i6) {
            return (i6 * (-1640531527)) >>> this.shift;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ Object putImpl$default(Core core, Object obj, Object obj2, HashedWeakRef hashedWeakRef, int i6, Object obj3) {
            if ((i6 & 4) != 0) {
                hashedWeakRef = null;
            }
            return core.putImpl(obj, obj2, hashedWeakRef);
        }

        private final void removeCleanedAt(int i6) {
            Object obj;
            do {
                obj = this.values.get(i6);
                if (obj == null || (obj instanceof Marked)) {
                    return;
                }
            } while (!this.values.compareAndSet(i6, obj, null));
            ConcurrentWeakMap.this.decrementSize();
        }

        public final void cleanWeakRef(HashedWeakRef<?> hashedWeakRef) {
            int iIndex = index(hashedWeakRef.hash);
            while (true) {
                HashedWeakRef<?> hashedWeakRef2 = (HashedWeakRef) this.keys.get(iIndex);
                if (hashedWeakRef2 == null) {
                    return;
                }
                if (hashedWeakRef2 == hashedWeakRef) {
                    removeCleanedAt(iIndex);
                    return;
                } else {
                    if (iIndex == 0) {
                        iIndex = this.allocated;
                    }
                    iIndex--;
                }
            }
        }

        /* JADX WARN: Multi-variable type inference failed */
        public final V getImpl(K k10) {
            int iIndex = index(k10.hashCode());
            while (true) {
                HashedWeakRef hashedWeakRef = (HashedWeakRef) this.keys.get(iIndex);
                if (hashedWeakRef == null) {
                    return null;
                }
                T t10 = hashedWeakRef.get();
                if (k.d(k10, t10)) {
                    V v2 = (V) this.values.get(iIndex);
                    return v2 instanceof Marked ? (V) ((Marked) v2).ref : v2;
                }
                if (t10 == 0) {
                    removeCleanedAt(iIndex);
                }
                if (iIndex == 0) {
                    iIndex = this.allocated;
                }
                iIndex--;
            }
        }

        public final <E> Iterator<E> keyValueIterator(e eVar) {
            return new KeyValueIterator(eVar);
        }

        public final Object putImpl(K k10, V v2, HashedWeakRef<K> hashedWeakRef) {
            int i6;
            Object obj;
            int iIndex = index(k10.hashCode());
            boolean z2 = false;
            while (true) {
                HashedWeakRef hashedWeakRef2 = (HashedWeakRef) this.keys.get(iIndex);
                if (hashedWeakRef2 != null) {
                    T t10 = hashedWeakRef2.get();
                    if (k.d(k10, t10)) {
                        if (!z2) {
                            break;
                        }
                        load$FU.decrementAndGet(this);
                        break;
                    }
                    if (t10 == 0) {
                        removeCleanedAt(iIndex);
                    }
                    if (iIndex == 0) {
                        iIndex = this.allocated;
                    }
                    iIndex--;
                } else if (v2 != null) {
                    if (!z2) {
                        do {
                            i6 = this.load;
                            if (i6 >= this.threshold) {
                                return ConcurrentWeakMapKt.REHASH;
                            }
                        } while (!load$FU.compareAndSet(this, i6, i6 + 1));
                        z2 = true;
                    }
                    if (hashedWeakRef == null) {
                        hashedWeakRef = new HashedWeakRef<>(k10, ((ConcurrentWeakMap) ConcurrentWeakMap.this).weakRefQueue);
                    }
                    if (this.keys.compareAndSet(iIndex, null, hashedWeakRef)) {
                        break;
                    }
                } else {
                    return null;
                }
            }
            do {
                obj = this.values.get(iIndex);
                if (obj instanceof Marked) {
                    return ConcurrentWeakMapKt.REHASH;
                }
            } while (!this.values.compareAndSet(iIndex, obj, v2));
            return obj;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public final ConcurrentWeakMap<K, V>.Core rehash() {
            Object obj;
            while (true) {
                int size = ConcurrentWeakMap.this.size();
                if (size < 4) {
                    size = 4;
                }
                ConcurrentWeakMap<K, V>.Core core = (ConcurrentWeakMap<K, V>.Core) ConcurrentWeakMap.this.new Core(Integer.highestOneBit(size) * 4);
                int i6 = this.allocated;
                for (int i10 = 0; i10 < i6; i10++) {
                    HashedWeakRef hashedWeakRef = (HashedWeakRef) this.keys.get(i10);
                    Object obj2 = hashedWeakRef != null ? hashedWeakRef.get() : null;
                    if (hashedWeakRef != null && obj2 == null) {
                        removeCleanedAt(i10);
                    }
                    do {
                        obj = this.values.get(i10);
                        if (obj instanceof Marked) {
                            obj = ((Marked) obj).ref;
                            break;
                        }
                    } while (!this.values.compareAndSet(i10, obj, ConcurrentWeakMapKt.mark(obj)));
                    if (obj2 == null || obj == null || core.putImpl(obj2, obj, hashedWeakRef) != ConcurrentWeakMapKt.REHASH) {
                    }
                }
                return core;
            }
        }
    }

    public static final class Entry<K, V> implements Map.Entry<K, V>, a {
        private final K key;
        private final V value;

        public Entry(K k10, V v2) {
            this.key = k10;
            this.value = v2;
        }

        @Override // java.util.Map.Entry
        public K getKey() {
            return this.key;
        }

        @Override // java.util.Map.Entry
        public V getValue() {
            return this.value;
        }

        @Override // java.util.Map.Entry
        public V setValue(V v2) {
            ConcurrentWeakMapKt.noImpl();
            throw new y();
        }
    }

    public final class KeyValueSet<E> extends g {
        private final e factory;

        public KeyValueSet(e eVar) {
            this.factory = eVar;
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public boolean add(E e3) {
            ConcurrentWeakMapKt.noImpl();
            throw new y();
        }

        @Override // nm.g
        public int getSize() {
            return ConcurrentWeakMap.this.size();
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.lang.Iterable, java.util.Set
        public Iterator<E> iterator() {
            return ((Core) ConcurrentWeakMap.this.core).keyValueIterator(this.factory);
        }
    }

    public ConcurrentWeakMap() {
        this(false, 1, null);
    }

    private final void cleanWeakRef(HashedWeakRef<?> hashedWeakRef) {
        ((Core) this.core).cleanWeakRef(hashedWeakRef);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void decrementSize() {
        _size$FU.decrementAndGet(this);
    }

    private final synchronized V putSynchronized(K k10, V v2) {
        V v10;
        Core coreRehash = (Core) this.core;
        while (true) {
            v10 = (V) Core.putImpl$default(coreRehash, k10, v2, null, 4, null);
            if (v10 == ConcurrentWeakMapKt.REHASH) {
                coreRehash = coreRehash.rehash();
                this.core = coreRehash;
            }
        }
        return v10;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public void clear() {
        Iterator<Object> it = keySet().iterator();
        while (it.hasNext()) {
            remove(it.next());
        }
    }

    @Override // java.util.AbstractMap, java.util.Map
    public V get(Object obj) {
        if (obj == null) {
            return null;
        }
        return (V) ((Core) this.core).getImpl(obj);
    }

    @Override // nm.f
    public Set<Map.Entry<K, V>> getEntries() {
        return new KeyValueSet(ConcurrentWeakMap$entries$1.INSTANCE);
    }

    @Override // nm.f
    public Set<K> getKeys() {
        return new KeyValueSet(ConcurrentWeakMap$keys$1.INSTANCE);
    }

    @Override // nm.f
    public int getSize() {
        return this._size;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public V put(K k10, V v2) {
        V vPutSynchronized = (V) Core.putImpl$default((Core) this.core, k10, v2, null, 4, null);
        if (vPutSynchronized == ConcurrentWeakMapKt.REHASH) {
            vPutSynchronized = putSynchronized(k10, v2);
        }
        if (vPutSynchronized == null) {
            _size$FU.incrementAndGet(this);
        }
        return vPutSynchronized;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // java.util.AbstractMap, java.util.Map
    public V remove(Object obj) {
        if (obj == 0) {
            return null;
        }
        V vPutSynchronized = (V) Core.putImpl$default((Core) this.core, obj, null, null, 4, null);
        if (vPutSynchronized == ConcurrentWeakMapKt.REHASH) {
            vPutSynchronized = putSynchronized(obj, null);
        }
        if (vPutSynchronized != null) {
            _size$FU.decrementAndGet(this);
        }
        return vPutSynchronized;
    }

    public final void runWeakRefQueueCleaningLoopUntilInterrupted() {
        if (!(this.weakRefQueue != null)) {
            throw new IllegalStateException("Must be created with weakRefQueue = true".toString());
        }
        while (true) {
            try {
                Reference<? extends K> referenceRemove = this.weakRefQueue.remove();
                if (referenceRemove == null) {
                    throw new NullPointerException("null cannot be cast to non-null type kotlinx.coroutines.debug.internal.HashedWeakRef<*>");
                }
                cleanWeakRef((HashedWeakRef) referenceRemove);
            } catch (InterruptedException unused) {
                Thread.currentThread().interrupt();
                return;
            }
        }
    }

    public /* synthetic */ ConcurrentWeakMap(boolean z2, int i6, kotlin.jvm.internal.f fVar) {
        this((i6 & 1) != 0 ? false : z2);
    }

    public ConcurrentWeakMap(boolean z2) {
        this._size = 0;
        this.core = new Core(16);
        this.weakRefQueue = z2 ? new ReferenceQueue<>() : null;
    }
}

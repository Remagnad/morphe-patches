package kotlinx.coroutines.internal;

import gi.k;
import java.lang.Comparable;
import java.util.Arrays;
import kotlinx.coroutines.internal.ThreadSafeHeapNode;
import um.c;

/* JADX INFO: loaded from: classes2.dex */
public class ThreadSafeHeap<T extends ThreadSafeHeapNode & Comparable<? super T>> {
    private volatile /* synthetic */ int _size = 0;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private T[] f16627a;

    private final T[] realloc() {
        T[] tArr = this.f16627a;
        if (tArr == null) {
            T[] tArr2 = (T[]) new ThreadSafeHeapNode[4];
            this.f16627a = tArr2;
            return tArr2;
        }
        if (getSize() < tArr.length) {
            return tArr;
        }
        Object[] objArrCopyOf = Arrays.copyOf(tArr, getSize() * 2);
        k.l(objArrCopyOf, "copyOf(this, newSize)");
        T[] tArr3 = (T[]) ((ThreadSafeHeapNode[]) objArrCopyOf);
        this.f16627a = tArr3;
        return tArr3;
    }

    private final void setSize(int i6) {
        this._size = i6;
    }

    private final void siftDownFrom(int i6) {
        while (true) {
            int i10 = (i6 * 2) + 1;
            if (i10 >= getSize()) {
                return;
            }
            T[] tArr = this.f16627a;
            k.j(tArr);
            int i11 = i10 + 1;
            if (i11 < getSize()) {
                T t10 = tArr[i11];
                k.j(t10);
                T t11 = tArr[i10];
                k.j(t11);
                if (((Comparable) t10).compareTo(t11) < 0) {
                    i10 = i11;
                }
            }
            T t12 = tArr[i6];
            k.j(t12);
            T t13 = tArr[i10];
            k.j(t13);
            if (((Comparable) t12).compareTo(t13) <= 0) {
                return;
            }
            swap(i6, i10);
            i6 = i10;
        }
    }

    private final void siftUpFrom(int i6) {
        while (i6 > 0) {
            T[] tArr = this.f16627a;
            k.j(tArr);
            int i10 = (i6 - 1) / 2;
            T t10 = tArr[i10];
            k.j(t10);
            T t11 = tArr[i6];
            k.j(t11);
            if (((Comparable) t10).compareTo(t11) <= 0) {
                return;
            }
            swap(i6, i10);
            i6 = i10;
        }
    }

    private final void swap(int i6, int i10) {
        T[] tArr = this.f16627a;
        k.j(tArr);
        T t10 = tArr[i10];
        k.j(t10);
        T t11 = tArr[i6];
        k.j(t11);
        tArr[i6] = t10;
        tArr[i10] = t11;
        t10.setIndex(i6);
        t11.setIndex(i10);
    }

    public final void addImpl(T t10) {
        t10.setHeap(this);
        ThreadSafeHeapNode[] threadSafeHeapNodeArrRealloc = realloc();
        int size = getSize();
        setSize(size + 1);
        threadSafeHeapNodeArrRealloc[size] = t10;
        t10.setIndex(size);
        siftUpFrom(size);
    }

    public final void addLast(T t10) {
        synchronized (this) {
            addImpl(t10);
        }
    }

    public final boolean addLastIf(T t10, c cVar) {
        boolean z2;
        synchronized (this) {
            if (((Boolean) cVar.invoke(firstImpl())).booleanValue()) {
                addImpl(t10);
                z2 = true;
            } else {
                z2 = false;
            }
        }
        return z2;
    }

    public final void clear() {
        synchronized (this) {
            T[] tArr = this.f16627a;
            if (tArr != null) {
                Arrays.fill(tArr, 0, tArr.length, (Object) null);
            }
            this._size = 0;
        }
    }

    public final T find(c cVar) {
        T t10;
        synchronized (this) {
            int size = getSize();
            int i6 = 0;
            while (true) {
                t10 = null;
                if (i6 >= size) {
                    break;
                }
                T[] tArr = this.f16627a;
                t10 = tArr != null ? tArr[i6] : null;
                k.j(t10);
                if (((Boolean) cVar.invoke(t10)).booleanValue()) {
                    break;
                }
                i6++;
            }
        }
        return t10;
    }

    public final T firstImpl() {
        T[] tArr = this.f16627a;
        if (tArr != null) {
            return tArr[0];
        }
        return null;
    }

    public final int getSize() {
        return this._size;
    }

    public final boolean isEmpty() {
        return getSize() == 0;
    }

    public final T peek() {
        T t10;
        synchronized (this) {
            t10 = (T) firstImpl();
        }
        return t10;
    }

    public final boolean remove(T t10) {
        boolean z2;
        synchronized (this) {
            if (t10.getHeap() == null) {
                z2 = false;
            } else {
                removeAtImpl(t10.getIndex());
                z2 = true;
            }
        }
        return z2;
    }

    /* JADX WARN: Code duplicated, block: B:9:0x003a  */
    public final T removeAtImpl(int i6) {
        T[] tArr = this.f16627a;
        k.j(tArr);
        setSize(getSize() - 1);
        if (i6 < getSize()) {
            swap(i6, getSize());
            int i10 = (i6 - 1) / 2;
            if (i6 > 0) {
                T t10 = tArr[i6];
                k.j(t10);
                T t11 = tArr[i10];
                k.j(t11);
                if (((Comparable) t10).compareTo(t11) < 0) {
                    swap(i6, i10);
                    siftUpFrom(i10);
                } else {
                    siftDownFrom(i6);
                }
            } else {
                siftDownFrom(i6);
            }
        }
        T t12 = tArr[getSize()];
        k.j(t12);
        t12.setHeap(null);
        t12.setIndex(-1);
        tArr[getSize()] = null;
        return t12;
    }

    public final T removeFirstIf(c cVar) {
        synchronized (this) {
            ThreadSafeHeapNode threadSafeHeapNodeFirstImpl = firstImpl();
            T t10 = null;
            if (threadSafeHeapNodeFirstImpl == null) {
                return null;
            }
            if (((Boolean) cVar.invoke(threadSafeHeapNodeFirstImpl)).booleanValue()) {
                t10 = (T) removeAtImpl(0);
            }
            return t10;
        }
    }

    public final T removeFirstOrNull() {
        T t10;
        synchronized (this) {
            t10 = getSize() > 0 ? (T) removeAtImpl(0) : null;
        }
        return t10;
    }
}

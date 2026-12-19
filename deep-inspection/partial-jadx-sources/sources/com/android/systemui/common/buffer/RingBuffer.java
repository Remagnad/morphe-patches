package com.android.systemui.common.buffer;

import androidx.appcompat.widget.b3;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.NoSuchElementException;
import vm.a;

/* JADX INFO: loaded from: classes.dex */
public final class RingBuffer<T> implements Iterable<T>, a {
    private final List<T> buffer;
    private final um.a factory;
    private final int maxSize;
    private long omega;

    /* JADX INFO: renamed from: com.android.systemui.common.buffer.RingBuffer$iterator$1, reason: invalid class name */
    public static final class AnonymousClass1 implements Iterator<T>, a {
        private int position;
        final /* synthetic */ RingBuffer<T> this$0;

        public AnonymousClass1(RingBuffer<T> ringBuffer) {
            this.this$0 = ringBuffer;
        }

        @Override // java.util.Iterator
        public boolean hasNext() {
            return this.position < this.this$0.getSize();
        }

        @Override // java.util.Iterator
        public T next() {
            if (this.position >= this.this$0.getSize()) {
                throw new NoSuchElementException();
            }
            T t10 = this.this$0.get(this.position);
            this.position++;
            return t10;
        }

        @Override // java.util.Iterator
        public void remove() {
            throw new UnsupportedOperationException("Operation is not supported for read-only collection");
        }
    }

    public RingBuffer(int i6, um.a aVar) {
        k.m(aVar, "factory");
        this.maxSize = i6;
        this.factory = aVar;
        ArrayList arrayList = new ArrayList(i6);
        for (int i10 = 0; i10 < i6; i10++) {
            arrayList.add(null);
        }
        this.buffer = arrayList;
    }

    private final int indexOf(long j10) {
        return (int) (j10 % ((long) this.maxSize));
    }

    public final T advance() {
        int iIndexOf = indexOf(this.omega);
        this.omega++;
        T t10 = this.buffer.get(iIndexOf);
        if (t10 != null) {
            return t10;
        }
        T t11 = (T) this.factory.mo181invoke();
        this.buffer.set(iIndexOf, t11);
        return t11;
    }

    public final T get(int i6) {
        if (i6 < 0 || i6 >= getSize()) {
            throw new IndexOutOfBoundsException(b3.d("Index ", i6, " is out of bounds"));
        }
        T t10 = this.buffer.get(indexOf(Math.max(this.omega, this.maxSize) + ((long) i6)));
        k.j(t10);
        return t10;
    }

    public final int getSize() {
        long j10 = this.omega;
        int i6 = this.maxSize;
        return j10 < ((long) i6) ? (int) j10 : i6;
    }

    @Override // java.lang.Iterable
    public Iterator<T> iterator() {
        return new AnonymousClass1(this);
    }
}

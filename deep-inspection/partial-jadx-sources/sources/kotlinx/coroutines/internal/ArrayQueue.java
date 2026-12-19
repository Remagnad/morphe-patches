package kotlinx.coroutines.internal;

import nm.j;

/* JADX INFO: loaded from: classes2.dex */
public class ArrayQueue<T> {
    private Object[] elements = new Object[16];
    private int head;
    private int tail;

    private final void ensureCapacity() {
        Object[] objArr = this.elements;
        int length = objArr.length;
        Object[] objArr2 = new Object[length << 1];
        j.d1(objArr, objArr2, 0, this.head, 0, 10);
        Object[] objArr3 = this.elements;
        int length2 = objArr3.length;
        int i6 = this.head;
        j.d1(objArr3, objArr2, length2 - i6, 0, i6, 4);
        this.elements = objArr2;
        this.head = 0;
        this.tail = length;
    }

    public final void addLast(T t10) {
        Object[] objArr = this.elements;
        int i6 = this.tail;
        objArr[i6] = t10;
        int length = (objArr.length - 1) & (i6 + 1);
        this.tail = length;
        if (length == this.head) {
            ensureCapacity();
        }
    }

    public final void clear() {
        this.head = 0;
        this.tail = 0;
        this.elements = new Object[this.elements.length];
    }

    public final boolean isEmpty() {
        return this.head == this.tail;
    }

    public final T removeFirstOrNull() {
        int i6 = this.head;
        if (i6 == this.tail) {
            return null;
        }
        Object[] objArr = this.elements;
        T t10 = (T) objArr[i6];
        objArr[i6] = null;
        this.head = (i6 + 1) & (objArr.length - 1);
        if (t10 != null) {
            return t10;
        }
        throw new NullPointerException("null cannot be cast to non-null type T of kotlinx.coroutines.internal.ArrayQueue");
    }
}

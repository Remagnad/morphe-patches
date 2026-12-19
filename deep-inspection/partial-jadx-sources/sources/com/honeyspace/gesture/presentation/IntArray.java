package com.honeyspace.gesture.presentation;

import java.util.Arrays;
import java.util.Iterator;
import java.util.StringTokenizer;

/* JADX INFO: loaded from: classes.dex */
public class IntArray implements Cloneable, Iterable<Integer> {
    private static final int[] EMPTY_INT = new int[0];
    private static final int MIN_CAPACITY_INCREMENT = 12;
    int mSize;
    int[] mValues;

    public class ValueIterator implements Iterator<Integer> {
        private int mNextIndex = 0;

        public ValueIterator() {
        }

        @Override // java.util.Iterator
        public boolean hasNext() {
            return this.mNextIndex < IntArray.this.size();
        }

        @Override // java.util.Iterator
        public void remove() {
            IntArray intArray = IntArray.this;
            int i6 = this.mNextIndex - 1;
            this.mNextIndex = i6;
            intArray.removeIndex(i6);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // java.util.Iterator
        public Integer next() {
            IntArray intArray = IntArray.this;
            int i6 = this.mNextIndex;
            this.mNextIndex = i6 + 1;
            return Integer.valueOf(intArray.get(i6));
        }
    }

    private IntArray(int[] iArr, int i6) {
        this.mValues = iArr;
        this.mSize = i6;
    }

    private static void checkBounds(int i6, int i10) {
        if (i10 < 0 || i6 <= i10) {
            throw new ArrayIndexOutOfBoundsException(android.support.v4.media.e.m("length=", i6, "; index=", i10));
        }
    }

    private void ensureCapacity(int i6) {
        int i10 = this.mSize;
        int i11 = i6 + i10;
        int[] iArr = this.mValues;
        if (i11 >= iArr.length) {
            int i12 = (i10 < 6 ? 12 : i10 >> 1) + i10;
            if (i12 > i11) {
                i11 = i12;
            }
            int[] iArr2 = new int[i11];
            System.arraycopy(iArr, 0, iArr2, 0, i10);
            this.mValues = iArr2;
        }
    }

    public static IntArray fromConcatString(String str) {
        StringTokenizer stringTokenizer = new StringTokenizer(str, ",");
        int iCountTokens = stringTokenizer.countTokens();
        int[] iArr = new int[iCountTokens];
        int i6 = 0;
        while (stringTokenizer.hasMoreTokens()) {
            iArr[i6] = Integer.parseInt(stringTokenizer.nextToken().trim());
            i6++;
        }
        return new IntArray(iArr, iCountTokens);
    }

    public static IntArray wrap(int... iArr) {
        return new IntArray(iArr, iArr.length);
    }

    public void add(int i6) {
        add(this.mSize, i6);
    }

    public void addAll(IntArray intArray) {
        int i6 = intArray.mSize;
        ensureCapacity(i6);
        System.arraycopy(intArray.mValues, 0, this.mValues, this.mSize, i6);
        this.mSize += i6;
    }

    public void clear() {
        this.mSize = 0;
    }

    public boolean contains(int i6) {
        return indexOf(i6) >= 0;
    }

    public void copyFrom(IntArray intArray) {
        clear();
        addAll(intArray);
    }

    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (obj instanceof IntArray) {
            IntArray intArray = (IntArray) obj;
            if (this.mSize == intArray.mSize) {
                for (int i6 = 0; i6 < this.mSize; i6++) {
                    if (intArray.mValues[i6] != this.mValues[i6]) {
                        return false;
                    }
                }
                return true;
            }
        }
        return false;
    }

    public int get(int i6) {
        checkBounds(this.mSize, i6);
        return this.mValues[i6];
    }

    public int indexOf(int i6) {
        int i10 = this.mSize;
        for (int i11 = 0; i11 < i10; i11++) {
            if (this.mValues[i11] == i6) {
                return i11;
            }
        }
        return -1;
    }

    public boolean isEmpty() {
        return this.mSize == 0;
    }

    @Override // java.lang.Iterable
    public Iterator<Integer> iterator() {
        return new ValueIterator();
    }

    public void removeAllValues(IntArray intArray) {
        for (int i6 = 0; i6 < intArray.mSize; i6++) {
            removeValue(intArray.mValues[i6]);
        }
    }

    public void removeIndex(int i6) {
        checkBounds(this.mSize, i6);
        int[] iArr = this.mValues;
        System.arraycopy(iArr, i6 + 1, iArr, i6, (this.mSize - i6) - 1);
        this.mSize--;
    }

    public void removeValue(int i6) {
        int iIndexOf = indexOf(i6);
        if (iIndexOf >= 0) {
            removeIndex(iIndexOf);
        }
    }

    public void set(int i6, int i10) {
        checkBounds(this.mSize, i6);
        this.mValues[i6] = i10;
    }

    public int size() {
        return this.mSize;
    }

    public int[] toArray() {
        int i6 = this.mSize;
        return i6 == 0 ? EMPTY_INT : Arrays.copyOf(this.mValues, i6);
    }

    public String toConcatString() {
        StringBuilder sb2 = new StringBuilder();
        for (int i6 = 0; i6 < this.mSize; i6++) {
            if (i6 > 0) {
                sb2.append(", ");
            }
            sb2.append(this.mValues[i6]);
        }
        return sb2.toString();
    }

    public void add(int i6, int i10) {
        ensureCapacity(1);
        int i11 = this.mSize;
        int i12 = i11 - i6;
        int i13 = i11 + 1;
        this.mSize = i13;
        checkBounds(i13, i6);
        if (i12 != 0) {
            int[] iArr = this.mValues;
            System.arraycopy(iArr, i6, iArr, i6 + 1, i12);
        }
        this.mValues[i6] = i10;
    }

    /* JADX INFO: renamed from: clone, reason: merged with bridge method [inline-methods] */
    public IntArray m75clone() {
        return wrap(toArray());
    }

    public IntArray() {
        this(10);
    }

    public IntArray(int i6) {
        if (i6 == 0) {
            this.mValues = EMPTY_INT;
        } else {
            this.mValues = new int[i6];
        }
        this.mSize = 0;
    }
}

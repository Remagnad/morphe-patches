package androidx.collection;

import com.samsung.android.rubin.sdk.util.CursorExtendFunctionsKt;
import java.util.ConcurrentModificationException;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class k {
    private static final int BASE_SIZE = 4;
    private static final int CACHE_SIZE = 10;
    private static final boolean CONCURRENT_MODIFICATION_EXCEPTIONS = true;
    private static final boolean DEBUG = false;
    private static final String TAG = "ArrayMap";
    static Object[] mBaseCache;
    static int mBaseCacheSize;
    static Object[] mTwiceBaseCache;
    static int mTwiceBaseCacheSize;
    Object[] mArray;
    int[] mHashes;
    int mSize;

    public k() {
        this.mHashes = k9.c.f16206e;
        this.mArray = k9.c.f16208i;
        this.mSize = 0;
    }

    private void a(int i6) {
        if (i6 == 8) {
            synchronized (k.class) {
                Object[] objArr = mTwiceBaseCache;
                if (objArr != null) {
                    this.mArray = objArr;
                    mTwiceBaseCache = (Object[]) objArr[0];
                    this.mHashes = (int[]) objArr[1];
                    objArr[1] = null;
                    objArr[0] = null;
                    mTwiceBaseCacheSize--;
                    return;
                }
            }
        } else if (i6 == 4) {
            synchronized (k.class) {
                Object[] objArr2 = mBaseCache;
                if (objArr2 != null) {
                    this.mArray = objArr2;
                    mBaseCache = (Object[]) objArr2[0];
                    this.mHashes = (int[]) objArr2[1];
                    objArr2[1] = null;
                    objArr2[0] = null;
                    mBaseCacheSize--;
                    return;
                }
            }
        }
        this.mHashes = new int[i6];
        this.mArray = new Object[i6 << 1];
    }

    public static void b(int[] iArr, Object[] objArr, int i6) {
        if (iArr.length == 8) {
            synchronized (k.class) {
                if (mTwiceBaseCacheSize < 10) {
                    objArr[0] = mTwiceBaseCache;
                    objArr[1] = iArr;
                    for (int i10 = (i6 << 1) - 1; i10 >= 2; i10--) {
                        objArr[i10] = null;
                    }
                    mTwiceBaseCache = objArr;
                    mTwiceBaseCacheSize++;
                }
            }
            return;
        }
        if (iArr.length == 4) {
            synchronized (k.class) {
                if (mBaseCacheSize < 10) {
                    objArr[0] = mBaseCache;
                    objArr[1] = iArr;
                    for (int i11 = (i6 << 1) - 1; i11 >= 2; i11--) {
                        objArr[i11] = null;
                    }
                    mBaseCache = objArr;
                    mBaseCacheSize++;
                }
            }
        }
    }

    public void clear() {
        int i6 = this.mSize;
        if (i6 > 0) {
            int[] iArr = this.mHashes;
            Object[] objArr = this.mArray;
            this.mHashes = k9.c.f16206e;
            this.mArray = k9.c.f16208i;
            this.mSize = 0;
            b(iArr, objArr, i6);
        }
        if (this.mSize > 0) {
            throw new ConcurrentModificationException();
        }
    }

    public boolean containsKey(Object obj) {
        return indexOfKey(obj) >= 0;
    }

    public boolean containsValue(Object obj) {
        return indexOfValue(obj) >= 0;
    }

    public void ensureCapacity(int i6) {
        int i10 = this.mSize;
        int[] iArr = this.mHashes;
        if (iArr.length < i6) {
            Object[] objArr = this.mArray;
            a(i6);
            if (this.mSize > 0) {
                System.arraycopy(iArr, 0, this.mHashes, 0, i10);
                System.arraycopy(objArr, 0, this.mArray, 0, i10 << 1);
            }
            b(iArr, objArr, i10);
        }
        if (this.mSize != i10) {
            throw new ConcurrentModificationException();
        }
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof k) {
            k kVar = (k) obj;
            if (size() != kVar.size()) {
                return false;
            }
            for (int i6 = 0; i6 < this.mSize; i6++) {
                try {
                    Object objKeyAt = keyAt(i6);
                    Object objValueAt = valueAt(i6);
                    Object obj2 = kVar.get(objKeyAt);
                    if (objValueAt == null) {
                        if (obj2 != null || !kVar.containsKey(objKeyAt)) {
                            return false;
                        }
                    } else if (!objValueAt.equals(obj2)) {
                        return false;
                    }
                } catch (ClassCastException | NullPointerException unused) {
                    return false;
                }
            }
            return true;
        }
        if (obj instanceof Map) {
            Map map = (Map) obj;
            if (size() != map.size()) {
                return false;
            }
            for (int i10 = 0; i10 < this.mSize; i10++) {
                try {
                    Object objKeyAt2 = keyAt(i10);
                    Object objValueAt2 = valueAt(i10);
                    Object obj3 = map.get(objKeyAt2);
                    if (objValueAt2 == null) {
                        if (obj3 != null || !map.containsKey(objKeyAt2)) {
                            return false;
                        }
                    } else if (!objValueAt2.equals(obj3)) {
                        return false;
                    }
                } catch (ClassCastException | NullPointerException unused2) {
                }
            }
            return true;
        }
        return false;
    }

    public Object get(Object obj) {
        return getOrDefault(obj, null);
    }

    public Object getOrDefault(Object obj, Object obj2) {
        int iIndexOfKey = indexOfKey(obj);
        return iIndexOfKey >= 0 ? this.mArray[(iIndexOfKey << 1) + 1] : obj2;
    }

    public int hashCode() {
        int[] iArr = this.mHashes;
        Object[] objArr = this.mArray;
        int i6 = this.mSize;
        int i10 = 1;
        int i11 = 0;
        int iHashCode = 0;
        while (i11 < i6) {
            Object obj = objArr[i10];
            iHashCode += (obj == null ? 0 : obj.hashCode()) ^ iArr[i11];
            i11++;
            i10 += 2;
        }
        return iHashCode;
    }

    public int indexOf(Object obj, int i6) {
        int i10 = this.mSize;
        if (i10 == 0) {
            return -1;
        }
        try {
            int iF = k9.c.f(i10, i6, this.mHashes);
            if (iF < 0 || obj.equals(this.mArray[iF << 1])) {
                return iF;
            }
            int i11 = iF + 1;
            while (i11 < i10 && this.mHashes[i11] == i6) {
                if (obj.equals(this.mArray[i11 << 1])) {
                    return i11;
                }
                i11++;
            }
            for (int i12 = iF - 1; i12 >= 0 && this.mHashes[i12] == i6; i12--) {
                if (obj.equals(this.mArray[i12 << 1])) {
                    return i12;
                }
            }
            return ~i11;
        } catch (ArrayIndexOutOfBoundsException unused) {
            throw new ConcurrentModificationException();
        }
    }

    public int indexOfKey(Object obj) {
        return obj == null ? indexOfNull() : indexOf(obj, obj.hashCode());
    }

    public int indexOfNull() {
        int i6 = this.mSize;
        if (i6 == 0) {
            return -1;
        }
        try {
            int iF = k9.c.f(i6, 0, this.mHashes);
            if (iF < 0 || this.mArray[iF << 1] == null) {
                return iF;
            }
            int i10 = iF + 1;
            while (i10 < i6 && this.mHashes[i10] == 0) {
                if (this.mArray[i10 << 1] == null) {
                    return i10;
                }
                i10++;
            }
            for (int i11 = iF - 1; i11 >= 0 && this.mHashes[i11] == 0; i11--) {
                if (this.mArray[i11 << 1] == null) {
                    return i11;
                }
            }
            return ~i10;
        } catch (ArrayIndexOutOfBoundsException unused) {
            throw new ConcurrentModificationException();
        }
    }

    public int indexOfValue(Object obj) {
        int i6 = this.mSize * 2;
        Object[] objArr = this.mArray;
        if (obj == null) {
            for (int i10 = 1; i10 < i6; i10 += 2) {
                if (objArr[i10] == null) {
                    return i10 >> 1;
                }
            }
            return -1;
        }
        for (int i11 = 1; i11 < i6; i11 += 2) {
            if (obj.equals(objArr[i11])) {
                return i11 >> 1;
            }
        }
        return -1;
    }

    public boolean isEmpty() {
        return this.mSize <= 0;
    }

    public Object keyAt(int i6) {
        return this.mArray[i6 << 1];
    }

    public Object put(Object obj, Object obj2) {
        int i6;
        int iIndexOf;
        int i10 = this.mSize;
        if (obj == null) {
            iIndexOf = indexOfNull();
            i6 = 0;
        } else {
            int iHashCode = obj.hashCode();
            i6 = iHashCode;
            iIndexOf = indexOf(obj, iHashCode);
        }
        if (iIndexOf >= 0) {
            int i11 = (iIndexOf << 1) + 1;
            Object[] objArr = this.mArray;
            Object obj3 = objArr[i11];
            objArr[i11] = obj2;
            return obj3;
        }
        int i12 = ~iIndexOf;
        int[] iArr = this.mHashes;
        if (i10 >= iArr.length) {
            int i13 = 8;
            if (i10 >= 8) {
                i13 = (i10 >> 1) + i10;
            } else if (i10 < 4) {
                i13 = 4;
            }
            Object[] objArr2 = this.mArray;
            a(i13);
            if (i10 != this.mSize) {
                throw new ConcurrentModificationException();
            }
            int[] iArr2 = this.mHashes;
            if (iArr2.length > 0) {
                System.arraycopy(iArr, 0, iArr2, 0, iArr.length);
                System.arraycopy(objArr2, 0, this.mArray, 0, objArr2.length);
            }
            b(iArr, objArr2, i10);
        }
        if (i12 < i10) {
            int[] iArr3 = this.mHashes;
            int i14 = i12 + 1;
            System.arraycopy(iArr3, i12, iArr3, i14, i10 - i12);
            Object[] objArr3 = this.mArray;
            System.arraycopy(objArr3, i12 << 1, objArr3, i14 << 1, (this.mSize - i12) << 1);
        }
        int i15 = this.mSize;
        if (i10 == i15) {
            int[] iArr4 = this.mHashes;
            if (i12 < iArr4.length) {
                iArr4[i12] = i6;
                Object[] objArr4 = this.mArray;
                int i16 = i12 << 1;
                objArr4[i16] = obj;
                objArr4[i16 + 1] = obj2;
                this.mSize = i15 + 1;
                return null;
            }
        }
        throw new ConcurrentModificationException();
    }

    public void putAll(k kVar) {
        int i6 = kVar.mSize;
        ensureCapacity(this.mSize + i6);
        if (this.mSize != 0) {
            for (int i10 = 0; i10 < i6; i10++) {
                put(kVar.keyAt(i10), kVar.valueAt(i10));
            }
        } else if (i6 > 0) {
            System.arraycopy(kVar.mHashes, 0, this.mHashes, 0, i6);
            System.arraycopy(kVar.mArray, 0, this.mArray, 0, i6 << 1);
            this.mSize = i6;
        }
    }

    public Object putIfAbsent(Object obj, Object obj2) {
        Object obj3 = get(obj);
        return obj3 == null ? put(obj, obj2) : obj3;
    }

    public Object remove(Object obj) {
        int iIndexOfKey = indexOfKey(obj);
        if (iIndexOfKey >= 0) {
            return removeAt(iIndexOfKey);
        }
        return null;
    }

    public Object removeAt(int i6) {
        Object[] objArr = this.mArray;
        int i10 = i6 << 1;
        Object obj = objArr[i10 + 1];
        int i11 = this.mSize;
        int i12 = 0;
        if (i11 <= 1) {
            b(this.mHashes, objArr, i11);
            this.mHashes = k9.c.f16206e;
            this.mArray = k9.c.f16208i;
        } else {
            int i13 = i11 - 1;
            int[] iArr = this.mHashes;
            if (iArr.length <= 8 || i11 >= iArr.length / 3) {
                if (i6 < i13) {
                    int i14 = i6 + 1;
                    int i15 = i13 - i6;
                    System.arraycopy(iArr, i14, iArr, i6, i15);
                    Object[] objArr2 = this.mArray;
                    System.arraycopy(objArr2, i14 << 1, objArr2, i10, i15 << 1);
                }
                Object[] objArr3 = this.mArray;
                int i16 = i13 << 1;
                objArr3[i16] = null;
                objArr3[i16 + 1] = null;
            } else {
                a(i11 > 8 ? i11 + (i11 >> 1) : 8);
                if (i11 != this.mSize) {
                    throw new ConcurrentModificationException();
                }
                if (i6 > 0) {
                    System.arraycopy(iArr, 0, this.mHashes, 0, i6);
                    System.arraycopy(objArr, 0, this.mArray, 0, i10);
                }
                if (i6 < i13) {
                    int i17 = i6 + 1;
                    int i18 = i13 - i6;
                    System.arraycopy(iArr, i17, this.mHashes, i6, i18);
                    System.arraycopy(objArr, i17 << 1, this.mArray, i10, i18 << 1);
                }
            }
            i12 = i13;
        }
        if (i11 != this.mSize) {
            throw new ConcurrentModificationException();
        }
        this.mSize = i12;
        return obj;
    }

    public Object replace(Object obj, Object obj2) {
        int iIndexOfKey = indexOfKey(obj);
        if (iIndexOfKey >= 0) {
            return setValueAt(iIndexOfKey, obj2);
        }
        return null;
    }

    public Object setValueAt(int i6, Object obj) {
        int i10 = (i6 << 1) + 1;
        Object[] objArr = this.mArray;
        Object obj2 = objArr[i10];
        objArr[i10] = obj;
        return obj2;
    }

    public int size() {
        return this.mSize;
    }

    public String toString() {
        if (isEmpty()) {
            return CursorExtendFunctionsKt.UNKNOWN_JSON_STRING;
        }
        StringBuilder sb2 = new StringBuilder(this.mSize * 28);
        sb2.append('{');
        for (int i6 = 0; i6 < this.mSize; i6++) {
            if (i6 > 0) {
                sb2.append(", ");
            }
            Object objKeyAt = keyAt(i6);
            if (objKeyAt != this) {
                sb2.append(objKeyAt);
            } else {
                sb2.append("(this Map)");
            }
            sb2.append('=');
            Object objValueAt = valueAt(i6);
            if (objValueAt != this) {
                sb2.append(objValueAt);
            } else {
                sb2.append("(this Map)");
            }
        }
        sb2.append('}');
        return sb2.toString();
    }

    public Object valueAt(int i6) {
        return this.mArray[(i6 << 1) + 1];
    }

    public boolean remove(Object obj, Object obj2) {
        int iIndexOfKey = indexOfKey(obj);
        if (iIndexOfKey < 0) {
            return false;
        }
        Object objValueAt = valueAt(iIndexOfKey);
        if (obj2 != objValueAt && (obj2 == null || !obj2.equals(objValueAt))) {
            return false;
        }
        removeAt(iIndexOfKey);
        return true;
    }

    public boolean replace(Object obj, Object obj2, Object obj3) {
        int iIndexOfKey = indexOfKey(obj);
        if (iIndexOfKey < 0) {
            return false;
        }
        Object objValueAt = valueAt(iIndexOfKey);
        if (objValueAt != obj2 && (obj2 == null || !obj2.equals(objValueAt))) {
            return false;
        }
        setValueAt(iIndexOfKey, obj3);
        return true;
    }

    public k(int i6) {
        if (i6 == 0) {
            this.mHashes = k9.c.f16206e;
            this.mArray = k9.c.f16208i;
        } else {
            a(i6);
        }
        this.mSize = 0;
    }
}

package androidx.datastore.preferences.protobuf;

import androidx.appcompat.widget.b3;
import java.util.AbstractList;
import java.util.Arrays;
import java.util.RandomAccess;

/* JADX INFO: loaded from: classes.dex */
public final class a1 extends c implements RandomAccess {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final a1 f1727j;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Object[] f1728h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f1729i;

    static {
        a1 a1Var = new a1(0, new Object[0]);
        f1727j = a1Var;
        a1Var.f1736e = false;
    }

    public a1(int i6, Object[] objArr) {
        this.f1728h = objArr;
        this.f1729i = i6;
    }

    @Override // androidx.datastore.preferences.protobuf.c, java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.util.List
    public final boolean add(Object obj) {
        s();
        int i6 = this.f1729i;
        Object[] objArr = this.f1728h;
        if (i6 == objArr.length) {
            this.f1728h = Arrays.copyOf(objArr, ((i6 * 3) / 2) + 1);
        }
        Object[] objArr2 = this.f1728h;
        int i10 = this.f1729i;
        this.f1729i = i10 + 1;
        objArr2[i10] = obj;
        ((AbstractList) this).modCount++;
        return true;
    }

    @Override // androidx.datastore.preferences.protobuf.a0
    public final a0 b(int i6) {
        if (i6 < this.f1729i) {
            throw new IllegalArgumentException();
        }
        return new a1(this.f1729i, Arrays.copyOf(this.f1728h, i6));
    }

    @Override // java.util.AbstractList, java.util.List
    public final Object get(int i6) {
        t(i6);
        return this.f1728h[i6];
    }

    @Override // java.util.AbstractList, java.util.List
    public final Object remove(int i6) {
        s();
        t(i6);
        Object[] objArr = this.f1728h;
        Object obj = objArr[i6];
        int i10 = this.f1729i;
        if (i6 < i10 - 1) {
            System.arraycopy(objArr, i6 + 1, objArr, i6, (i10 - i6) - 1);
        }
        this.f1729i--;
        ((AbstractList) this).modCount++;
        return obj;
    }

    @Override // java.util.AbstractList, java.util.List
    public final Object set(int i6, Object obj) {
        s();
        t(i6);
        Object[] objArr = this.f1728h;
        Object obj2 = objArr[i6];
        objArr[i6] = obj;
        ((AbstractList) this).modCount++;
        return obj2;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final int size() {
        return this.f1729i;
    }

    public final void t(int i6) {
        if (i6 < 0 || i6 >= this.f1729i) {
            StringBuilder sbF = b3.f("Index:", i6, ", Size:");
            sbF.append(this.f1729i);
            throw new IndexOutOfBoundsException(sbF.toString());
        }
    }

    @Override // java.util.AbstractList, java.util.List
    public final void add(int i6, Object obj) {
        int i10;
        s();
        if (i6 >= 0 && i6 <= (i10 = this.f1729i)) {
            Object[] objArr = this.f1728h;
            if (i10 < objArr.length) {
                System.arraycopy(objArr, i6, objArr, i6 + 1, i10 - i6);
            } else {
                Object[] objArr2 = new Object[((i10 * 3) / 2) + 1];
                System.arraycopy(objArr, 0, objArr2, 0, i6);
                System.arraycopy(this.f1728h, i6, objArr2, i6 + 1, this.f1729i - i6);
                this.f1728h = objArr2;
            }
            this.f1728h[i6] = obj;
            this.f1729i++;
            ((AbstractList) this).modCount++;
            return;
        }
        StringBuilder sbF = b3.f("Index:", i6, ", Size:");
        sbF.append(this.f1729i);
        throw new IndexOutOfBoundsException(sbF.toString());
    }
}

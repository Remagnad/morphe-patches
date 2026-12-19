package androidx.datastore.preferences.protobuf;

import java.util.AbstractList;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.List;
import java.util.RandomAccess;

/* JADX INFO: loaded from: classes.dex */
public final class f0 extends c implements g0, RandomAccess {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ArrayList f1776h;

    static {
        new f0(10).f1736e = false;
    }

    public f0(int i6) {
        this(new ArrayList(i6));
    }

    @Override // java.util.AbstractList, java.util.List
    public final void add(int i6, Object obj) {
        s();
        this.f1776h.add(i6, (String) obj);
        ((AbstractList) this).modCount++;
    }

    @Override // androidx.datastore.preferences.protobuf.c, java.util.AbstractCollection, java.util.Collection, java.util.List
    public final boolean addAll(Collection collection) {
        return addAll(size(), collection);
    }

    @Override // androidx.datastore.preferences.protobuf.a0
    public final a0 b(int i6) {
        if (i6 < size()) {
            throw new IllegalArgumentException();
        }
        ArrayList arrayList = new ArrayList(i6);
        arrayList.addAll(this.f1776h);
        return new f0(arrayList);
    }

    @Override // androidx.datastore.preferences.protobuf.c, java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.util.List
    public final void clear() {
        s();
        this.f1776h.clear();
        ((AbstractList) this).modCount++;
    }

    @Override // java.util.AbstractList, java.util.List
    public final Object get(int i6) {
        String str;
        ArrayList arrayList = this.f1776h;
        Object obj = arrayList.get(i6);
        if (obj instanceof String) {
            return (String) obj;
        }
        if (obj instanceof h) {
            h hVar = (h) obj;
            str = hVar.y();
            i iVar = (i) hVar;
            int iZ = iVar.z();
            if (x1.f1893a.k(iZ, iVar.size() + iZ, iVar.f1789j) == 0) {
                arrayList.set(i6, str);
            }
        } else {
            byte[] bArr = (byte[]) obj;
            str = new String(bArr, b0.f1730a);
            if (x1.f1893a.k(0, bArr.length, bArr) == 0) {
                arrayList.set(i6, str);
            }
        }
        return str;
    }

    @Override // androidx.datastore.preferences.protobuf.g0
    public final void h(h hVar) {
        s();
        this.f1776h.add(hVar);
        ((AbstractList) this).modCount++;
    }

    @Override // androidx.datastore.preferences.protobuf.g0
    public final List i() {
        return Collections.unmodifiableList(this.f1776h);
    }

    @Override // androidx.datastore.preferences.protobuf.g0
    public final g0 p() {
        return this.f1736e ? new p1(this) : this;
    }

    @Override // androidx.datastore.preferences.protobuf.g0
    public final Object r(int i6) {
        return this.f1776h.get(i6);
    }

    @Override // java.util.AbstractList, java.util.List
    public final Object remove(int i6) {
        s();
        Object objRemove = this.f1776h.remove(i6);
        ((AbstractList) this).modCount++;
        if (objRemove instanceof String) {
            return (String) objRemove;
        }
        return objRemove instanceof h ? ((h) objRemove).y() : new String((byte[]) objRemove, b0.f1730a);
    }

    @Override // java.util.AbstractList, java.util.List
    public final Object set(int i6, Object obj) {
        s();
        Object obj2 = this.f1776h.set(i6, (String) obj);
        if (obj2 instanceof String) {
            return (String) obj2;
        }
        return obj2 instanceof h ? ((h) obj2).y() : new String((byte[]) obj2, b0.f1730a);
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final int size() {
        return this.f1776h.size();
    }

    public f0(ArrayList arrayList) {
        this.f1776h = arrayList;
    }

    @Override // androidx.datastore.preferences.protobuf.c, java.util.AbstractList, java.util.List
    public final boolean addAll(int i6, Collection collection) {
        s();
        if (collection instanceof g0) {
            collection = ((g0) collection).i();
        }
        boolean zAddAll = this.f1776h.addAll(i6, collection);
        ((AbstractList) this).modCount++;
        return zAddAll;
    }
}

package androidx.collection;

import java.util.Collection;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class i implements Collection {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ j f1431e;

    public i(j jVar) {
        this.f1431e = jVar;
    }

    @Override // java.util.Collection
    public final boolean add(Object obj) {
        throw new UnsupportedOperationException();
    }

    @Override // java.util.Collection
    public final boolean addAll(Collection collection) {
        throw new UnsupportedOperationException();
    }

    @Override // java.util.Collection
    public final void clear() {
        this.f1431e.a();
    }

    @Override // java.util.Collection
    public final boolean contains(Object obj) {
        int iIndexOf;
        a aVar = (a) this.f1431e;
        int i6 = aVar.f1398d;
        Object obj2 = aVar.f1399e;
        switch (i6) {
            case 0:
                iIndexOf = ((b) obj2).indexOfValue(obj);
                break;
            default:
                iIndexOf = ((c) obj2).indexOf(obj);
                break;
        }
        return iIndexOf >= 0;
    }

    @Override // java.util.Collection
    public final boolean containsAll(Collection collection) {
        Iterator it = collection.iterator();
        while (it.hasNext()) {
            if (!contains(it.next())) {
                return false;
            }
        }
        return true;
    }

    @Override // java.util.Collection
    public final boolean isEmpty() {
        return this.f1431e.d() == 0;
    }

    @Override // java.util.Collection, java.lang.Iterable
    public final Iterator iterator() {
        return new f(this.f1431e, 1);
    }

    @Override // java.util.Collection
    public final boolean remove(Object obj) {
        int iIndexOf;
        j jVar = this.f1431e;
        a aVar = (a) jVar;
        int i6 = aVar.f1398d;
        Object obj2 = aVar.f1399e;
        switch (i6) {
            case 0:
                iIndexOf = ((b) obj2).indexOfValue(obj);
                break;
            default:
                iIndexOf = ((c) obj2).indexOf(obj);
                break;
        }
        if (iIndexOf < 0) {
            return false;
        }
        jVar.f(iIndexOf);
        return true;
    }

    @Override // java.util.Collection
    public final boolean removeAll(Collection collection) {
        j jVar = this.f1431e;
        int iD = jVar.d();
        int i6 = 0;
        boolean z2 = false;
        while (i6 < iD) {
            if (collection.contains(jVar.b(i6, 1))) {
                jVar.f(i6);
                i6--;
                iD--;
                z2 = true;
            }
            i6++;
        }
        return z2;
    }

    @Override // java.util.Collection
    public final boolean retainAll(Collection collection) {
        j jVar = this.f1431e;
        int iD = jVar.d();
        int i6 = 0;
        boolean z2 = false;
        while (i6 < iD) {
            if (!collection.contains(jVar.b(i6, 1))) {
                jVar.f(i6);
                i6--;
                iD--;
                z2 = true;
            }
            i6++;
        }
        return z2;
    }

    @Override // java.util.Collection
    public final int size() {
        return this.f1431e.d();
    }

    @Override // java.util.Collection
    public final Object[] toArray(Object[] objArr) {
        return this.f1431e.i(1, objArr);
    }

    @Override // java.util.Collection
    public final Object[] toArray() {
        j jVar = this.f1431e;
        int iD = jVar.d();
        Object[] objArr = new Object[iD];
        for (int i6 = 0; i6 < iD; i6++) {
            objArr[i6] = jVar.b(i6, 1);
        }
        return objArr;
    }
}

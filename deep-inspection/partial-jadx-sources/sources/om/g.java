package om;

import gi.k;
import java.util.Collection;
import java.util.Iterator;
import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
public final class g extends nm.g {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f19538e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final f f19539h;

    public g(f fVar, int i6) {
        this.f19538e = i6;
        if (i6 != 1) {
            k.m(fVar, "backing");
            this.f19539h = fVar;
        } else {
            k.m(fVar, "backing");
            this.f19539h = fVar;
        }
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
    public final boolean add(Object obj) {
        switch (this.f19538e) {
            case 0:
                k.m((Map.Entry) obj, "element");
                throw new UnsupportedOperationException();
            default:
                throw new UnsupportedOperationException();
        }
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
    public final boolean addAll(Collection collection) {
        switch (this.f19538e) {
            case 0:
                k.m(collection, "elements");
                throw new UnsupportedOperationException();
            default:
                k.m(collection, "elements");
                throw new UnsupportedOperationException();
        }
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
    public final void clear() {
        int i6 = this.f19538e;
        f fVar = this.f19539h;
        switch (i6) {
            case 0:
                fVar.clear();
                break;
            default:
                fVar.clear();
                break;
        }
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
    public final boolean contains(Object obj) {
        switch (this.f19538e) {
            case 0:
                return s(obj);
            default:
                return this.f19539h.containsKey(obj);
        }
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
    public final boolean containsAll(Collection collection) {
        switch (this.f19538e) {
            case 0:
                k.m(collection, "elements");
                return this.f19539h.c(collection);
            default:
                return super.containsAll(collection);
        }
    }

    @Override // nm.g
    public final int getSize() {
        int i6 = this.f19538e;
        f fVar = this.f19539h;
        switch (i6) {
            case 0:
                break;
            default:
                break;
        }
        return fVar.f19533n;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
    public final boolean isEmpty() {
        int i6 = this.f19538e;
        f fVar = this.f19539h;
        switch (i6) {
            case 0:
                break;
            default:
                break;
        }
        return fVar.isEmpty();
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.lang.Iterable, java.util.Set
    public final Iterator iterator() {
        int i6 = this.f19538e;
        f fVar = this.f19539h;
        switch (i6) {
            case 0:
                fVar.getClass();
                return new c(fVar, 0);
            default:
                fVar.getClass();
                return new c(fVar, 1);
        }
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
    public final boolean remove(Object obj) {
        switch (this.f19538e) {
            case 0:
                return t(obj);
            default:
                f fVar = this.f19539h;
                fVar.b();
                int iF = fVar.f(obj);
                if (iF < 0) {
                    iF = -1;
                } else {
                    fVar.i(iF);
                }
                return iF >= 0;
        }
    }

    @Override // java.util.AbstractSet, java.util.AbstractCollection, java.util.Collection, java.util.Set
    public final boolean removeAll(Collection collection) {
        int i6 = this.f19538e;
        f fVar = this.f19539h;
        switch (i6) {
            case 0:
                k.m(collection, "elements");
                fVar.b();
                break;
            default:
                k.m(collection, "elements");
                fVar.b();
                break;
        }
        return super.removeAll(collection);
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
    public final boolean retainAll(Collection collection) {
        int i6 = this.f19538e;
        f fVar = this.f19539h;
        switch (i6) {
            case 0:
                k.m(collection, "elements");
                fVar.b();
                break;
            default:
                k.m(collection, "elements");
                fVar.b();
                break;
        }
        return super.retainAll(collection);
    }

    public final boolean s(Object obj) {
        if (!(obj instanceof Map.Entry)) {
            return false;
        }
        Map.Entry entry = (Map.Entry) obj;
        k.m(entry, "element");
        return this.f19539h.d(entry);
    }

    public final boolean t(Object obj) {
        if (!(obj instanceof Map.Entry)) {
            return false;
        }
        Map.Entry entry = (Map.Entry) obj;
        k.m(entry, "element");
        f fVar = this.f19539h;
        fVar.getClass();
        fVar.b();
        int iF = fVar.f(entry.getKey());
        if (iF < 0) {
            return false;
        }
        Object[] objArr = fVar.f19527h;
        k.j(objArr);
        if (!k.d(objArr[iF], entry.getValue())) {
            return false;
        }
        fVar.i(iF);
        return true;
    }
}

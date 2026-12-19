package androidx.collection;

import java.util.Iterator;
import java.util.Map;
import java.util.NoSuchElementException;

/* JADX INFO: loaded from: classes.dex */
public final class h implements Iterator, Map.Entry {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f1427e;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ j f1430j;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f1429i = false;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f1428h = -1;

    public h(j jVar) {
        this.f1430j = jVar;
        this.f1427e = jVar.d() - 1;
    }

    @Override // java.util.Map.Entry
    public final boolean equals(Object obj) {
        if (!this.f1429i) {
            throw new IllegalStateException("This container does not support retaining Map.Entry objects");
        }
        if (!(obj instanceof Map.Entry)) {
            return false;
        }
        Map.Entry entry = (Map.Entry) obj;
        Object key = entry.getKey();
        int i6 = this.f1428h;
        j jVar = this.f1430j;
        Object objB = jVar.b(i6, 0);
        if (!(key == objB || (key != null && key.equals(objB)))) {
            return false;
        }
        Object value = entry.getValue();
        Object objB2 = jVar.b(this.f1428h, 1);
        return value == objB2 || (value != null && value.equals(objB2));
    }

    @Override // java.util.Map.Entry
    public final Object getKey() {
        if (!this.f1429i) {
            throw new IllegalStateException("This container does not support retaining Map.Entry objects");
        }
        return this.f1430j.b(this.f1428h, 0);
    }

    @Override // java.util.Map.Entry
    public final Object getValue() {
        if (!this.f1429i) {
            throw new IllegalStateException("This container does not support retaining Map.Entry objects");
        }
        return this.f1430j.b(this.f1428h, 1);
    }

    @Override // java.util.Iterator
    public final boolean hasNext() {
        return this.f1428h < this.f1427e;
    }

    @Override // java.util.Map.Entry
    public final int hashCode() {
        if (!this.f1429i) {
            throw new IllegalStateException("This container does not support retaining Map.Entry objects");
        }
        int i6 = this.f1428h;
        j jVar = this.f1430j;
        Object objB = jVar.b(i6, 0);
        Object objB2 = jVar.b(this.f1428h, 1);
        return (objB == null ? 0 : objB.hashCode()) ^ (objB2 != null ? objB2.hashCode() : 0);
    }

    @Override // java.util.Iterator
    public final Object next() {
        if (!hasNext()) {
            throw new NoSuchElementException();
        }
        this.f1428h++;
        this.f1429i = true;
        return this;
    }

    @Override // java.util.Iterator
    public final void remove() {
        if (!this.f1429i) {
            throw new IllegalStateException();
        }
        this.f1430j.f(this.f1428h);
        this.f1428h--;
        this.f1427e--;
        this.f1429i = false;
    }

    @Override // java.util.Map.Entry
    public final Object setValue(Object obj) {
        if (!this.f1429i) {
            throw new IllegalStateException("This container does not support retaining Map.Entry objects");
        }
        int i6 = this.f1428h;
        a aVar = (a) this.f1430j;
        switch (aVar.f1398d) {
            case 0:
                return ((b) aVar.f1399e).setValueAt(i6, obj);
            default:
                throw new UnsupportedOperationException("not a map");
        }
    }

    public final String toString() {
        return getKey() + "=" + getValue();
    }
}

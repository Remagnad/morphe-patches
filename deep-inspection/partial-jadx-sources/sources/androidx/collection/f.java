package androidx.collection;

import java.util.Iterator;
import java.util.NoSuchElementException;

/* JADX INFO: loaded from: classes.dex */
public final class f implements Iterator {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f1420e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f1421h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f1422i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f1423j = false;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ j f1424k;

    public f(j jVar, int i6) {
        this.f1424k = jVar;
        this.f1420e = i6;
        this.f1421h = jVar.d();
    }

    @Override // java.util.Iterator
    public final boolean hasNext() {
        return this.f1422i < this.f1421h;
    }

    @Override // java.util.Iterator
    public final Object next() {
        if (!hasNext()) {
            throw new NoSuchElementException();
        }
        Object objB = this.f1424k.b(this.f1422i, this.f1420e);
        this.f1422i++;
        this.f1423j = true;
        return objB;
    }

    @Override // java.util.Iterator
    public final void remove() {
        if (!this.f1423j) {
            throw new IllegalStateException();
        }
        int i6 = this.f1422i - 1;
        this.f1422i = i6;
        this.f1421h--;
        this.f1423j = false;
        this.f1424k.f(i6);
    }
}

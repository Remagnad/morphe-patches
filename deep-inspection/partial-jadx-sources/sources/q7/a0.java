package q7;

import java.util.Iterator;
import java.util.NoSuchElementException;

/* JADX INFO: loaded from: classes.dex */
public final class a0 implements Iterator {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final v f20699e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Iterator f20700h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public x f20701i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f20702j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f20703k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f20704l;

    public a0(v vVar, Iterator it) {
        this.f20699e = vVar;
        this.f20700h = it;
    }

    @Override // java.util.Iterator
    public final boolean hasNext() {
        return this.f20702j > 0 || this.f20700h.hasNext();
    }

    @Override // java.util.Iterator
    public final Object next() {
        if (!hasNext()) {
            throw new NoSuchElementException();
        }
        if (this.f20702j == 0) {
            x xVar = (x) this.f20700h.next();
            this.f20701i = xVar;
            int iA = xVar.a();
            this.f20702j = iA;
            this.f20703k = iA;
        }
        this.f20702j--;
        this.f20704l = true;
        return this.f20701i.b();
    }

    @Override // java.util.Iterator
    public final void remove() {
        if (!this.f20704l) {
            throw new IllegalStateException("no calls to next() since the last call to remove()");
        }
        if (this.f20703k == 1) {
            this.f20700h.remove();
        } else {
            this.f20699e.remove(this.f20701i.b());
        }
        this.f20703k--;
        this.f20704l = false;
    }
}

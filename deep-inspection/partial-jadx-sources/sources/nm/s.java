package nm;

import java.util.Iterator;
import java.util.NoSuchElementException;
import y0.b1;

/* JADX INFO: loaded from: classes2.dex */
public final class s implements Iterator, vm.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f18318e = 2;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Iterator f18319h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f18320i;

    public s(Iterator it) {
        gi.k.m(it, "iterator");
        this.f18319h = it;
    }

    public final r a() {
        int i6 = this.f18318e;
        Iterator it = this.f18319h;
        switch (i6) {
            case 0:
                int i10 = this.f18320i;
                this.f18320i = i10 + 1;
                if (i10 >= 0) {
                    return new r(i10, it.next());
                }
                uh.a.k0();
                throw null;
            default:
                int i11 = this.f18320i;
                this.f18320i = i11 + 1;
                if (i11 >= 0) {
                    return new r(i11, it.next());
                }
                uh.a.k0();
                throw null;
        }
    }

    @Override // java.util.Iterator
    public final boolean hasNext() {
        int i6 = this.f18318e;
        Iterator it = this.f18319h;
        switch (i6) {
            case 0:
                return it.hasNext();
            case 1:
                return it.hasNext();
            default:
                return this.f18320i > 0 && it.hasNext();
        }
    }

    @Override // java.util.Iterator
    public final Object next() {
        switch (this.f18318e) {
            case 0:
                return a();
            case 1:
                return a();
            default:
                int i6 = this.f18320i;
                if (i6 == 0) {
                    throw new NoSuchElementException();
                }
                this.f18320i = i6 - 1;
                return this.f18319h.next();
        }
    }

    @Override // java.util.Iterator
    public final void remove() {
        switch (this.f18318e) {
            case 0:
                throw new UnsupportedOperationException("Operation is not supported for read-only collection");
            case 1:
                throw new UnsupportedOperationException("Operation is not supported for read-only collection");
            default:
                throw new UnsupportedOperationException("Operation is not supported for read-only collection");
        }
    }

    public s(b1 b1Var) {
        this.f18319h = ((cn.j) b1Var.f25825b).iterator();
    }

    public s(cn.o oVar) {
        this.f18320i = oVar.f4720b;
        this.f18319h = oVar.f4719a.iterator();
    }
}

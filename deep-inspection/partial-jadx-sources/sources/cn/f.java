package cn;

import java.util.Iterator;
import java.util.NoSuchElementException;

/* JADX INFO: loaded from: classes2.dex */
public final class f implements Iterator, vm.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Iterator f4701e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f4702h = -1;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Object f4703i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ g f4704j;

    public f(g gVar) {
        this.f4704j = gVar;
        this.f4701e = gVar.f4705a.iterator();
    }

    public final void a() {
        Object next;
        g gVar;
        do {
            Iterator it = this.f4701e;
            if (!it.hasNext()) {
                this.f4702h = 0;
                return;
            } else {
                next = it.next();
                gVar = this.f4704j;
            }
        } while (((Boolean) gVar.f4707c.invoke(next)).booleanValue() != gVar.f4706b);
        this.f4703i = next;
        this.f4702h = 1;
    }

    @Override // java.util.Iterator
    public final boolean hasNext() {
        if (this.f4702h == -1) {
            a();
        }
        return this.f4702h == 1;
    }

    @Override // java.util.Iterator
    public final Object next() {
        if (this.f4702h == -1) {
            a();
        }
        if (this.f4702h == 0) {
            throw new NoSuchElementException();
        }
        Object obj = this.f4703i;
        this.f4703i = null;
        this.f4702h = -1;
        return obj;
    }

    @Override // java.util.Iterator
    public final void remove() {
        throw new UnsupportedOperationException("Operation is not supported for read-only collection");
    }
}

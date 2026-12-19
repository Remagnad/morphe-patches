package cn;

import java.util.Iterator;
import java.util.NoSuchElementException;

/* JADX INFO: loaded from: classes2.dex */
public final class h implements Iterator, vm.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f4708e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f4709h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Object f4710i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ i f4711j;

    public h(i iVar) {
        this.f4708e = 1;
        this.f4711j = iVar;
        this.f4710i = ((j) iVar.f4713b).iterator();
    }

    public final void a() {
        Object objInvoke;
        int i6 = this.f4709h;
        i iVar = this.f4711j;
        if (i6 == -2) {
            objInvoke = ((um.a) iVar.f4713b).mo181invoke();
        } else {
            um.c cVar = (um.c) iVar.f4714c;
            Object obj = this.f4710i;
            gi.k.j(obj);
            objInvoke = cVar.invoke(obj);
        }
        this.f4710i = objInvoke;
        this.f4709h = objInvoke == null ? 0 : 1;
    }

    @Override // java.util.Iterator
    public final boolean hasNext() {
        switch (this.f4708e) {
            case 0:
                if (this.f4709h < 0) {
                    a();
                }
                return this.f4709h == 1;
            default:
                return ((Iterator) this.f4710i).hasNext();
        }
    }

    @Override // java.util.Iterator
    public final Object next() {
        switch (this.f4708e) {
            case 0:
                if (this.f4709h < 0) {
                    a();
                }
                if (this.f4709h == 0) {
                    throw new NoSuchElementException();
                }
                Object obj = this.f4710i;
                gi.k.k(obj, "null cannot be cast to non-null type T of kotlin.sequences.GeneratorSequence");
                this.f4709h = -1;
                return obj;
            default:
                um.e eVar = (um.e) this.f4711j.f4714c;
                int i6 = this.f4709h;
                this.f4709h = i6 + 1;
                if (i6 >= 0) {
                    return eVar.invoke(Integer.valueOf(i6), ((Iterator) this.f4710i).next());
                }
                uh.a.k0();
                throw null;
        }
    }

    @Override // java.util.Iterator
    public final void remove() {
        switch (this.f4708e) {
            case 0:
                throw new UnsupportedOperationException("Operation is not supported for read-only collection");
            default:
                throw new UnsupportedOperationException("Operation is not supported for read-only collection");
        }
    }

    public h(i iVar, int i6) {
        this.f4708e = 0;
        this.f4711j = iVar;
        this.f4709h = -2;
    }
}

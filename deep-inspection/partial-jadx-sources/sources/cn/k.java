package cn;

import java.util.Iterator;
import java.util.NoSuchElementException;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.CoroutineContext;
import kotlin.coroutines.EmptyCoroutineContext;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugProbesKt;

/* JADX INFO: loaded from: classes2.dex */
public final class k extends l implements Iterator, Continuation, vm.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f4715e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Object f4716h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Iterator f4717i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Continuation f4718j;

    @Override // cn.l
    public final Object a(Object obj, Continuation continuation) {
        this.f4716h = obj;
        this.f4715e = 3;
        this.f4718j = continuation;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (coroutine_suspended == IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
            DebugProbesKt.probeCoroutineSuspended(continuation);
        }
        return coroutine_suspended == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? coroutine_suspended : mm.n.f17980a;
    }

    public final RuntimeException c() {
        int i6 = this.f4715e;
        if (i6 == 4) {
            return new NoSuchElementException();
        }
        if (i6 == 5) {
            return new IllegalStateException("Iterator has failed.");
        }
        return new IllegalStateException("Unexpected state of the iterator: " + this.f4715e);
    }

    @Override // kotlin.coroutines.Continuation
    public final CoroutineContext getContext() {
        return EmptyCoroutineContext.INSTANCE;
    }

    @Override // java.util.Iterator
    public final boolean hasNext() {
        while (true) {
            int i6 = this.f4715e;
            if (i6 != 0) {
                if (i6 != 1) {
                    if (i6 == 2 || i6 == 3) {
                        return true;
                    }
                    if (i6 == 4) {
                        return false;
                    }
                    throw c();
                }
                Iterator it = this.f4717i;
                gi.k.j(it);
                if (it.hasNext()) {
                    this.f4715e = 2;
                    return true;
                }
                this.f4717i = null;
            }
            this.f4715e = 5;
            Continuation continuation = this.f4718j;
            gi.k.j(continuation);
            this.f4718j = null;
            continuation.resumeWith(mm.n.f17980a);
        }
    }

    @Override // java.util.Iterator
    public final Object next() {
        int i6 = this.f4715e;
        if (i6 == 0 || i6 == 1) {
            if (hasNext()) {
                return next();
            }
            throw new NoSuchElementException();
        }
        if (i6 == 2) {
            this.f4715e = 1;
            Iterator it = this.f4717i;
            gi.k.j(it);
            return it.next();
        }
        if (i6 != 3) {
            throw c();
        }
        this.f4715e = 0;
        Object obj = this.f4716h;
        this.f4716h = null;
        return obj;
    }

    @Override // java.util.Iterator
    public final void remove() {
        throw new UnsupportedOperationException("Operation is not supported for read-only collection");
    }

    @Override // kotlin.coroutines.Continuation
    public final void resumeWith(Object obj) {
        uh.a.l0(obj);
        this.f4715e = 4;
    }
}

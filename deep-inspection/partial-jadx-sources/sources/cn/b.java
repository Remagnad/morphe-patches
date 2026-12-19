package cn;

import androidx.appcompat.widget.b3;
import com.honeyspace.common.log.SALoggingUtils;
import java.util.HashSet;
import java.util.Iterator;
import java.util.NoSuchElementException;

/* JADX INFO: loaded from: classes2.dex */
public final class b implements Iterator, vm.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f4692e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Object f4693h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Iterator f4694i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final um.c f4695j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final HashSet f4696k;

    public b(Iterator it, um.c cVar) {
        gi.k.m(it, SALoggingUtils.SA_SOURCE);
        gi.k.m(cVar, "keySelector");
        this.f4692e = 2;
        this.f4694i = it;
        this.f4695j = cVar;
        this.f4696k = new HashSet();
    }

    @Override // java.util.Iterator
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public final boolean hasNext() {
        int i6 = this.f4692e;
        if (!(i6 != 4)) {
            throw new IllegalArgumentException("Failed requirement.".toString());
        }
        int iG = b3.g(i6);
        if (iG == 0) {
            return true;
        }
        if (iG != 2) {
            this.f4692e = 4;
            while (true) {
                Iterator it = this.f4694i;
                if (!it.hasNext()) {
                    this.f4692e = 3;
                    break;
                }
                Object next = it.next();
                if (this.f4696k.add(this.f4695j.invoke(next))) {
                    this.f4693h = next;
                    this.f4692e = 1;
                    break;
                }
            }
            if (this.f4692e == 1) {
                return true;
            }
        }
        return false;
    }

    @Override // java.util.Iterator
    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public final Object next() {
        if (!hasNext()) {
            throw new NoSuchElementException();
        }
        this.f4692e = 2;
        return this.f4693h;
    }

    public final void c() {
        throw new UnsupportedOperationException("Operation is not supported for read-only collection");
    }

    @Override // java.util.Iterator
    public final /* bridge */ /* synthetic */ void remove() {
        c();
        throw null;
    }
}

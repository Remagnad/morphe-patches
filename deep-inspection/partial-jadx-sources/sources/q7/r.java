package q7;

import java.util.NoSuchElementException;

/* JADX INFO: loaded from: classes.dex */
public final class r extends z0 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f20768e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f20769h;

    public r(Object obj) {
        this.f20769h = obj;
    }

    @Override // java.util.Iterator
    public final boolean hasNext() {
        return !this.f20768e;
    }

    @Override // java.util.Iterator
    public final Object next() {
        if (this.f20768e) {
            throw new NoSuchElementException();
        }
        this.f20768e = true;
        return this.f20769h;
    }
}

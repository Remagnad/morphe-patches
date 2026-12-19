package androidx.datastore.preferences.protobuf;

import java.util.Iterator;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class j1 implements Iterator {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f1803e = -1;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f1804h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Iterator f1805i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ f1 f1806j;

    public j1(f1 f1Var) {
        this.f1806j = f1Var;
    }

    public final Iterator a() {
        if (this.f1805i == null) {
            this.f1805i = this.f1806j.f1780i.entrySet().iterator();
        }
        return this.f1805i;
    }

    @Override // java.util.Iterator
    public final boolean hasNext() {
        int i6 = this.f1803e + 1;
        f1 f1Var = this.f1806j;
        if (i6 >= f1Var.f1779h.size()) {
            return !f1Var.f1780i.isEmpty() && a().hasNext();
        }
        return true;
    }

    @Override // java.util.Iterator
    public final Object next() {
        this.f1804h = true;
        int i6 = this.f1803e + 1;
        this.f1803e = i6;
        f1 f1Var = this.f1806j;
        return i6 < f1Var.f1779h.size() ? (Map.Entry) f1Var.f1779h.get(this.f1803e) : (Map.Entry) a().next();
    }

    @Override // java.util.Iterator
    public final void remove() {
        if (!this.f1804h) {
            throw new IllegalStateException("remove() was called before next()");
        }
        this.f1804h = false;
        int i6 = f1.f1777m;
        f1 f1Var = this.f1806j;
        f1Var.b();
        if (this.f1803e >= f1Var.f1779h.size()) {
            a().remove();
            return;
        }
        int i10 = this.f1803e;
        this.f1803e = i10 - 1;
        f1Var.o(i10);
    }
}

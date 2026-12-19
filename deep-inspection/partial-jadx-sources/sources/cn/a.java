package cn;

import java.util.Iterator;
import java.util.concurrent.atomic.AtomicReference;
import y0.b1;

/* JADX INFO: loaded from: classes2.dex */
public final class a implements j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final AtomicReference f4691a;

    public a(b1 b1Var) {
        this.f4691a = new AtomicReference(b1Var);
    }

    @Override // cn.j
    public final Iterator iterator() {
        j jVar = (j) this.f4691a.getAndSet(null);
        if (jVar != null) {
            return jVar.iterator();
        }
        throw new IllegalStateException("This sequence can be consumed only once.");
    }
}

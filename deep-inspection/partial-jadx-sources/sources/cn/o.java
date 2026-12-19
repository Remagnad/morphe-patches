package cn;

import java.util.Iterator;
import nm.s;

/* JADX INFO: loaded from: classes2.dex */
public final class o implements j, d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final j f4719a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f4720b;

    public o(j jVar, int i6) {
        gi.k.m(jVar, "sequence");
        this.f4719a = jVar;
        this.f4720b = i6;
        if (i6 >= 0) {
            return;
        }
        throw new IllegalArgumentException(("count must be non-negative, but was " + i6 + '.').toString());
    }

    @Override // cn.d
    public final j a(int i6) {
        return i6 >= this.f4720b ? this : new o(this.f4719a, i6);
    }

    @Override // cn.j
    public final Iterator iterator() {
        return new s(this);
    }
}

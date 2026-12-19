package q7;

import java.util.AbstractMap;

/* JADX INFO: loaded from: classes.dex */
public final class e0 extends o {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ f0 f20716i;

    public e0(f0 f0Var) {
        this.f20716i = f0Var;
    }

    @Override // java.util.List
    public final Object get(int i6) {
        f0 f0Var = this.f20716i;
        xn.s.g(i6, f0Var.f20723m);
        int i10 = i6 * 2;
        int i11 = f0Var.f20722l;
        Object[] objArr = f0Var.f20721k;
        return new AbstractMap.SimpleImmutableEntry(objArr[i10 + i11], objArr[i10 + (i11 ^ 1)]);
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final int size() {
        return this.f20716i.f20723m;
    }
}

package q7;

/* JADX INFO: loaded from: classes.dex */
public final class h0 extends o {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final transient Object[] f20729i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final transient int f20730j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final transient int f20731k;

    public h0(Object[] objArr, int i6, int i10) {
        this.f20729i = objArr;
        this.f20730j = i6;
        this.f20731k = i10;
    }

    @Override // java.util.List
    public final Object get(int i6) {
        xn.s.g(i6, this.f20731k);
        return this.f20729i[(i6 * 2) + this.f20730j];
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final int size() {
        return this.f20731k;
    }
}

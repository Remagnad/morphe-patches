package q7;

/* JADX INFO: loaded from: classes.dex */
public final class d0 extends o {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final d0 f20711k = new d0(0, new Object[0]);

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final transient Object[] f20712i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final transient int f20713j;

    public d0(int i6, Object[] objArr) {
        this.f20712i = objArr;
        this.f20713j = i6;
    }

    @Override // java.util.List
    public final Object get(int i6) {
        xn.s.g(i6, this.f20713j);
        return this.f20712i[i6];
    }

    @Override // q7.o, q7.l
    public final int s(Object[] objArr) {
        Object[] objArr2 = this.f20712i;
        int i6 = this.f20713j;
        System.arraycopy(objArr2, 0, objArr, 0, i6);
        return 0 + i6;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final int size() {
        return this.f20713j;
    }

    @Override // q7.l
    public final Object[] t() {
        return this.f20712i;
    }

    @Override // q7.l
    public final int u() {
        return this.f20713j;
    }

    @Override // q7.l
    public final int v() {
        return 0;
    }
}

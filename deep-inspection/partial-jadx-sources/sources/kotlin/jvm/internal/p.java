package kotlin.jvm.internal;

/* JADX INFO: loaded from: classes2.dex */
public abstract class p extends u implements bn.k {
    public p(Object obj, Class cls, String str, String str2, int i6) {
        super(obj, cls, str, str2, i6);
    }

    @Override // kotlin.jvm.internal.c
    public bn.b computeReflected() {
        a0.f16605a.getClass();
        return this;
    }

    @Override // bn.k
    public Object getDelegate() {
        return ((bn.k) getReflected()).getDelegate();
    }

    public /* bridge */ /* synthetic */ bn.i getGetter() {
        mo185getGetter();
        return null;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public Object mo181invoke() {
        return get();
    }

    @Override // bn.k
    /* JADX INFO: renamed from: getGetter, reason: collision with other method in class */
    public bn.j mo185getGetter() {
        ((bn.k) getReflected()).mo185getGetter();
        return null;
    }
}

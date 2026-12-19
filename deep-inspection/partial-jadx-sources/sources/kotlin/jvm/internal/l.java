package kotlin.jvm.internal;

/* JADX INFO: loaded from: classes2.dex */
public final class l extends n implements bn.g {
    public l(Class cls, String str) {
        super(c.NO_RECEIVER, cls, str, "<v#0>");
    }

    @Override // kotlin.jvm.internal.c
    public final bn.b computeReflected() {
        a0.f16605a.getClass();
        return this;
    }

    @Override // bn.k
    public final Object get() {
        mo185getGetter();
        throw null;
    }

    @Override // bn.k
    public final Object getDelegate() {
        return ((l) ((bn.g) getReflected())).getDelegate();
    }

    @Override // bn.k
    /* JADX INFO: renamed from: getGetter */
    public final bn.j mo185getGetter() {
        ((l) ((bn.g) getReflected())).mo185getGetter();
        return null;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        mo185getGetter();
        throw null;
    }
}

package kotlin.jvm.internal;

/* JADX INFO: loaded from: classes2.dex */
public final class m extends n implements bn.h {
    public m(Class cls, String str, String str2) {
        super(c.NO_RECEIVER, cls, str, str2);
    }

    @Override // kotlin.jvm.internal.c
    public final bn.b computeReflected() {
        a0.f16605a.getClass();
        return this;
    }

    @Override // bn.m
    public final Object get(Object obj) {
        mo186getGetter();
        throw null;
    }

    @Override // bn.m
    public final Object getDelegate(Object obj) {
        return ((m) ((bn.h) getReflected())).getDelegate(obj);
    }

    @Override // bn.m
    /* JADX INFO: renamed from: getGetter */
    public final bn.l mo186getGetter() {
        ((m) ((bn.h) getReflected())).mo186getGetter();
        return null;
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        mo186getGetter();
        throw null;
    }
}

package kotlin.jvm.internal;

/* JADX INFO: loaded from: classes2.dex */
public abstract class r extends u implements bn.m {
    public r(Object obj, Class cls, String str, String str2, int i6) {
        super(obj, cls, str, str2, i6);
    }

    @Override // kotlin.jvm.internal.c
    public bn.b computeReflected() {
        a0.f16605a.getClass();
        return this;
    }

    @Override // bn.m
    public Object getDelegate(Object obj) {
        return ((bn.m) getReflected()).getDelegate(obj);
    }

    public /* bridge */ /* synthetic */ bn.i getGetter() {
        mo186getGetter();
        return null;
    }

    @Override // um.c
    public Object invoke(Object obj) {
        return get(obj);
    }

    @Override // bn.m
    /* JADX INFO: renamed from: getGetter, reason: collision with other method in class */
    public bn.l mo186getGetter() {
        ((bn.m) getReflected()).mo186getGetter();
        return null;
    }
}

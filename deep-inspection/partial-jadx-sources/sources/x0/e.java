package x0;

/* JADX INFO: loaded from: classes.dex */
public final class e extends e0.f {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Object f25129d;

    public e(int i6) {
        super(i6, 1);
        this.f25129d = new Object();
    }

    @Override // e0.f
    public final Object a() {
        Object objA;
        synchronized (this.f25129d) {
            objA = super.a();
        }
        return objA;
    }

    @Override // e0.f
    public final boolean b(Object obj) {
        boolean zB;
        synchronized (this.f25129d) {
            zB = super.b(obj);
        }
        return zB;
    }
}

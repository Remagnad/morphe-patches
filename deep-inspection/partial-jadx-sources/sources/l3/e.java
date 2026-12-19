package l3;

/* JADX INFO: loaded from: classes.dex */
public final class e extends RuntimeException {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f16693e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Throwable f16694h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(int i6, Throwable th2) {
        super(th2);
        com.honeyspace.ui.common.parser.a.u(i6, "callbackName");
        this.f16693e = i6;
        this.f16694h = th2;
    }

    @Override // java.lang.Throwable
    public final Throwable getCause() {
        return this.f16694h;
    }
}

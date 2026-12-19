package g1;

/* JADX INFO: loaded from: classes.dex */
public final class c extends l0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f11439a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f11440b;

    public c(int i6, Object obj) {
        this.f11439a = obj;
        this.f11440b = i6;
    }

    public final void a() {
        Object obj = this.f11439a;
        if (!((obj != null ? obj.hashCode() : 0) == this.f11440b)) {
            throw new IllegalStateException("Data in DataStore was mutated but DataStore is only compatible with Immutable types.".toString());
        }
    }
}

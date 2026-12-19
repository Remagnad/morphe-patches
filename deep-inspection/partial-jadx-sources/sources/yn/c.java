package yn;

/* JADX INFO: loaded from: classes2.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f26184a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f26185b;

    public c(Object obj) {
        this.f26185b = System.identityHashCode(obj);
        this.f26184a = obj;
    }

    public final boolean equals(Object obj) {
        if (!(obj instanceof c)) {
            return false;
        }
        c cVar = (c) obj;
        return this.f26185b == cVar.f26185b && this.f26184a == cVar.f26184a;
    }

    public final int hashCode() {
        return this.f26185b;
    }
}

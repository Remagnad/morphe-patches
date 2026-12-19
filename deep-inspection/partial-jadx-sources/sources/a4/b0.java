package a4;

import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class b0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f47a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Throwable f48b;

    public b0(j jVar) {
        this.f47a = jVar;
        this.f48b = null;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof b0)) {
            return false;
        }
        b0 b0Var = (b0) obj;
        Object obj2 = this.f47a;
        if (obj2 != null && obj2.equals(b0Var.f47a)) {
            return true;
        }
        Throwable th2 = this.f48b;
        if (th2 == null || b0Var.f48b == null) {
            return false;
        }
        return th2.toString().equals(th2.toString());
    }

    public final int hashCode() {
        return Arrays.hashCode(new Object[]{this.f47a, this.f48b});
    }

    public b0(Throwable th2) {
        this.f48b = th2;
        this.f47a = null;
    }
}

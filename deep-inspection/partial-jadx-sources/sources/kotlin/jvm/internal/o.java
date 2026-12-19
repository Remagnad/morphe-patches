package kotlin.jvm.internal;

/* JADX INFO: loaded from: classes2.dex */
public final class o implements d {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Class f16614e;

    public o(Class cls) {
        gi.k.m(cls, "jClass");
        this.f16614e = cls;
    }

    @Override // kotlin.jvm.internal.d
    public final Class a() {
        return this.f16614e;
    }

    public final boolean equals(Object obj) {
        if (obj instanceof o) {
            if (gi.k.d(this.f16614e, ((o) obj).f16614e)) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        return this.f16614e.hashCode();
    }

    public final String toString() {
        return this.f16614e.toString() + " (Kotlin reflection is not available)";
    }
}

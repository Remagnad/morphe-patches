package c0;

import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class c implements b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final float f3917a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final float f3918b;

    public c(float f10, float f11) {
        this.f3917a = f10;
        this.f3918b = f11;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof c)) {
            return false;
        }
        c cVar = (c) obj;
        return k.d(Float.valueOf(this.f3917a), Float.valueOf(cVar.f3917a)) && k.d(Float.valueOf(this.f3918b), Float.valueOf(cVar.f3918b));
    }

    public final int hashCode() {
        return Float.hashCode(this.f3918b) + (Float.hashCode(this.f3917a) * 31);
    }

    public final String toString() {
        return "DensityImpl(density=" + this.f3917a + ", fontScale=" + this.f3918b + ')';
    }
}

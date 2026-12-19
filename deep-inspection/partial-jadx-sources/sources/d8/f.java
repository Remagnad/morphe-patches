package d8;

import com.honeyspace.common.log.SALoggingUtils;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f8387a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f8388b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public String f8389c;

    public f(String str, int i6, String str2) {
        k.m(str, SALoggingUtils.SA_SOURCE);
        k.m(str2, "target");
        this.f8387a = i6;
        this.f8388b = str;
        this.f8389c = str2;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof f)) {
            return false;
        }
        f fVar = (f) obj;
        return this.f8387a == fVar.f8387a && k.d(this.f8388b, fVar.f8388b) && k.d(this.f8389c, fVar.f8389c);
    }

    public final int hashCode() {
        return this.f8389c.hashCode() + i4.e.f(this.f8388b, Integer.hashCode(this.f8387a) * 31, 31);
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("Token(type=");
        sb2.append(this.f8387a);
        sb2.append(", source=");
        sb2.append(this.f8388b);
        sb2.append(", target=");
        return i4.e.k(sb2, this.f8389c, ')');
    }
}

package mk;

import com.honeyspace.common.constants.ParserConstants;
import gi.k;
import i4.e;

/* JADX INFO: loaded from: classes2.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f17915a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f17916b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f17917c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public long f17918d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public long f17919e;

    public c(int i6, int i10, long j10, String str) {
        k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
        this.f17915a = str;
        this.f17916b = i6;
        this.f17917c = i10;
        this.f17918d = j10;
    }

    public final String a() {
        return this.f17915a;
    }

    public final int b() {
        return this.f17916b;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof c)) {
            return false;
        }
        c cVar = (c) obj;
        return k.d(this.f17915a, cVar.f17915a) && this.f17916b == cVar.f17916b && this.f17917c == cVar.f17917c && this.f17918d == cVar.f17918d;
    }

    public final int hashCode() {
        return Long.hashCode(this.f17918d) + e.e(this.f17917c, e.e(this.f17916b, this.f17915a.hashCode() * 31, 31), 31);
    }

    public final String toString() {
        int i6 = this.f17917c;
        long j10 = this.f17918d;
        StringBuilder sb2 = new StringBuilder("AppsEntity(packageName=");
        sb2.append(this.f17915a);
        sb2.append(", userId=");
        e.u(sb2, this.f17916b, ", count=", i6, ", lastUpdate=");
        sb2.append(j10);
        sb2.append(")");
        return sb2.toString();
    }
}

package hb;

import com.honeyspace.ui.common.data.SharedDataConstants;

/* JADX INFO: loaded from: classes2.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f13024a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f13025b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f13026c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f13027d;

    public c(String str, int i6, boolean z2, int i10) {
        gi.k.m(str, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
        this.f13024a = i6;
        this.f13025b = i10;
        this.f13026c = str;
        this.f13027d = z2;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof c)) {
            return false;
        }
        c cVar = (c) obj;
        return this.f13024a == cVar.f13024a && this.f13025b == cVar.f13025b && gi.k.d(this.f13026c, cVar.f13026c) && this.f13027d == cVar.f13027d;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v5, types: [int] */
    /* JADX WARN: Type inference failed for: r3v2, types: [int] */
    /* JADX WARN: Type inference failed for: r3v3 */
    /* JADX WARN: Type inference failed for: r3v4 */
    public final int hashCode() {
        int iF = i4.e.f(this.f13026c, i4.e.e(this.f13025b, Integer.hashCode(this.f13024a) * 31, 31), 31);
        boolean z2 = this.f13027d;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        return iF + r10;
    }

    public final String toString() {
        int i6 = this.f13025b;
        boolean z2 = this.f13027d;
        StringBuilder sb2 = new StringBuilder("ItemPosition(id=");
        i4.e.u(sb2, this.f13024a, ", rank=", i6, ", label=");
        sb2.append(this.f13026c);
        sb2.append(", animate=");
        sb2.append(z2);
        sb2.append(")");
        return sb2.toString();
    }
}

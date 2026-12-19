package oi;

import i4.e;

/* JADX INFO: loaded from: classes2.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f19409a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f19410b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f19411c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f19412d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f19413e;

    public a(int i6, int i10, int i11, int i12, int i13) {
        this.f19409a = i6;
        this.f19410b = i10;
        this.f19411c = i11;
        this.f19412d = i12;
        this.f19413e = i13;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof a)) {
            return false;
        }
        a aVar = (a) obj;
        return this.f19409a == aVar.f19409a && this.f19410b == aVar.f19410b && this.f19411c == aVar.f19411c && this.f19412d == aVar.f19412d && this.f19413e == aVar.f19413e;
    }

    public final int hashCode() {
        return Integer.hashCode(this.f19413e) + e.e(this.f19412d, e.e(this.f19411c, e.e(this.f19410b, Integer.hashCode(this.f19409a) * 31, 31), 31), 31);
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("TabStripStyle(height=");
        sb2.append(this.f19409a);
        sb2.append(", marginStart=");
        sb2.append(this.f19410b);
        sb2.append(", marginEnd=");
        sb2.append(this.f19411c);
        sb2.append(", topMargin=");
        sb2.append(this.f19412d);
        sb2.append(", bottomMargin=");
        return com.honeyspace.ui.common.parser.a.l(sb2, this.f19413e, ")");
    }
}

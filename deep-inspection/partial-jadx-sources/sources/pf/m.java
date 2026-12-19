package pf;

import com.honeyspace.sdk.HoneyState;

/* JADX INFO: loaded from: classes2.dex */
public final class m {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f20169a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final mf.a f20170b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f20171c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final HoneyState f20172d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f20173e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final boolean f20174f;

    public m(int i6, mf.a aVar, int i10, HoneyState honeyState, boolean z2, boolean z3) {
        gi.k.m(honeyState, "currentHoneyState");
        this.f20169a = i6;
        this.f20170b = aVar;
        this.f20171c = i10;
        this.f20172d = honeyState;
        this.f20173e = z2;
        this.f20174f = z3;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof m)) {
            return false;
        }
        m mVar = (m) obj;
        return this.f20169a == mVar.f20169a && this.f20170b == mVar.f20170b && this.f20171c == mVar.f20171c && gi.k.d(this.f20172d, mVar.f20172d) && this.f20173e == mVar.f20173e && this.f20174f == mVar.f20174f;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v5 */
    /* JADX WARN: Type inference failed for: r0v6, types: [int] */
    /* JADX WARN: Type inference failed for: r0v7 */
    /* JADX WARN: Type inference failed for: r1v10, types: [int] */
    /* JADX WARN: Type inference failed for: r1v8, types: [int] */
    /* JADX WARN: Type inference failed for: r2v2, types: [int] */
    /* JADX WARN: Type inference failed for: r2v3 */
    /* JADX WARN: Type inference failed for: r2v4 */
    public final int hashCode() {
        int iHashCode = (this.f20172d.hashCode() + i4.e.e(this.f20171c, (this.f20170b.hashCode() + (Integer.hashCode(this.f20169a) * 31)) * 31, 31)) * 31;
        boolean z2 = this.f20173e;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        int i6 = (iHashCode + r10) * 31;
        boolean z3 = this.f20174f;
        return i6 + (z3 ? 1 : z3);
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("LoadInfo(containerId=");
        sb2.append(this.f20169a);
        sb2.append(", loadType=");
        sb2.append(this.f20170b);
        sb2.append(", startPage=");
        sb2.append(this.f20171c);
        sb2.append(", currentHoneyState=");
        sb2.append(this.f20172d);
        sb2.append(", displayTypeChanged=");
        sb2.append(this.f20173e);
        sb2.append(", orientationChanged=");
        return com.honeyspace.ui.common.parser.a.n(sb2, this.f20174f, ")");
    }
}

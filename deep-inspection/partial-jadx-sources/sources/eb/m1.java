package eb;

import android.graphics.Point;

/* JADX INFO: loaded from: classes2.dex */
public final class m1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f9451a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f9452b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final float f9453c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final float f9454d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final long f9455e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final Point f9456f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final boolean f9457g;

    public m1(int i6, int i10, float f10, float f11, long j10, Point point, boolean z2) {
        this.f9451a = i6;
        this.f9452b = i10;
        this.f9453c = f10;
        this.f9454d = f11;
        this.f9455e = j10;
        this.f9456f = point;
        this.f9457g = z2;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof m1)) {
            return false;
        }
        m1 m1Var = (m1) obj;
        return this.f9451a == m1Var.f9451a && this.f9452b == m1Var.f9452b && Float.compare(this.f9453c, m1Var.f9453c) == 0 && Float.compare(this.f9454d, m1Var.f9454d) == 0 && this.f9455e == m1Var.f9455e && gi.k.d(this.f9456f, m1Var.f9456f) && this.f9457g == m1Var.f9457g;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r1v8, types: [int] */
    /* JADX WARN: Type inference failed for: r4v2, types: [int] */
    /* JADX WARN: Type inference failed for: r4v3 */
    /* JADX WARN: Type inference failed for: r4v4 */
    public final int hashCode() {
        int iHashCode = (this.f9456f.hashCode() + android.support.v4.media.e.h(this.f9455e, android.support.v4.media.e.g(this.f9454d, android.support.v4.media.e.g(this.f9453c, i4.e.e(this.f9452b, Integer.hashCode(this.f9451a) * 31, 31), 31), 31), 31)) * 31;
        boolean z2 = this.f9457g;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        return iHashCode + r10;
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("AnimInfo(translationX=");
        sb2.append(this.f9451a);
        sb2.append(", translationY=");
        sb2.append(this.f9452b);
        sb2.append(", scaleX=");
        sb2.append(this.f9453c);
        sb2.append(", scaleY=");
        sb2.append(this.f9454d);
        sb2.append(", globalDuration=");
        sb2.append(this.f9455e);
        sb2.append(", position=");
        sb2.append(this.f9456f);
        sb2.append(", needToReset=");
        return com.honeyspace.ui.common.parser.a.n(sb2, this.f9457g, ")");
    }
}

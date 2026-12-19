package hc;

import android.view.View;

/* JADX INFO: loaded from: classes2.dex */
public final class k0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final View f13362a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final fc.i f13363b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f13364c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f13365d;

    public k0(View view, fc.i iVar, int i6, int i10) {
        this.f13362a = view;
        this.f13363b = iVar;
        this.f13364c = i6;
        this.f13365d = i10;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof k0)) {
            return false;
        }
        k0 k0Var = (k0) obj;
        return gi.k.d(this.f13362a, k0Var.f13362a) && gi.k.d(this.f13363b, k0Var.f13363b) && this.f13364c == k0Var.f13364c && this.f13365d == k0Var.f13365d;
    }

    public final int hashCode() {
        return Integer.hashCode(this.f13365d) + i4.e.e(this.f13364c, (this.f13363b.hashCode() + (this.f13362a.hashCode() * 31)) * 31, 31);
    }

    public final String toString() {
        return "ItemWithVewLocation(view=" + this.f13362a + ", item=" + this.f13363b + ", x=" + this.f13364c + ", y=" + this.f13365d + ")";
    }
}

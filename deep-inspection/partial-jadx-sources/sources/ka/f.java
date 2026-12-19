package ka;

import android.view.View;

/* JADX INFO: loaded from: classes2.dex */
public final class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final View f16249a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ha.e f16250b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f16251c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f16252d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f16253e;

    public f(View view, ha.e eVar, int i6, int i10, boolean z2) {
        this.f16249a = view;
        this.f16250b = eVar;
        this.f16251c = i6;
        this.f16252d = i10;
        this.f16253e = z2;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof f)) {
            return false;
        }
        f fVar = (f) obj;
        return gi.k.d(this.f16249a, fVar.f16249a) && gi.k.d(this.f16250b, fVar.f16250b) && this.f16251c == fVar.f16251c && this.f16252d == fVar.f16252d && this.f16253e == fVar.f16253e;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v6, types: [int] */
    /* JADX WARN: Type inference failed for: r3v2, types: [int] */
    /* JADX WARN: Type inference failed for: r3v3 */
    /* JADX WARN: Type inference failed for: r3v4 */
    public final int hashCode() {
        int iE = i4.e.e(this.f16252d, i4.e.e(this.f16251c, (this.f16250b.hashCode() + (this.f16249a.hashCode() * 31)) * 31, 31), 31);
        boolean z2 = this.f16253e;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        return iE + r10;
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("ItemWithVewLocation(view=");
        sb2.append(this.f16249a);
        sb2.append(", item=");
        sb2.append(this.f16250b);
        sb2.append(", x=");
        sb2.append(this.f16251c);
        sb2.append(", y=");
        sb2.append(this.f16252d);
        sb2.append(", animate=");
        return com.honeyspace.ui.common.parser.a.n(sb2, this.f16253e, ")");
    }
}

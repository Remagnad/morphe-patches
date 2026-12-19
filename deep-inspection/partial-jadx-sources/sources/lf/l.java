package lf;

import android.view.View;

/* JADX INFO: loaded from: classes2.dex */
public final class l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final View f16986a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f16987b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f16988c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f16989d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f16990e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f16991f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f16992g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f16993h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final boolean f16994i;

    public l(View view, int i6, int i10, int i11, int i12, int i13, int i14, int i15, boolean z2) {
        this.f16986a = view;
        this.f16987b = i6;
        this.f16988c = i10;
        this.f16989d = i11;
        this.f16990e = i12;
        this.f16991f = i13;
        this.f16992g = i14;
        this.f16993h = i15;
        this.f16994i = z2;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof l)) {
            return false;
        }
        l lVar = (l) obj;
        return gi.k.d(this.f16986a, lVar.f16986a) && this.f16987b == lVar.f16987b && this.f16988c == lVar.f16988c && this.f16989d == lVar.f16989d && this.f16990e == lVar.f16990e && this.f16991f == lVar.f16991f && this.f16992g == lVar.f16992g && this.f16993h == lVar.f16993h && this.f16994i == lVar.f16994i;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v10, types: [int] */
    /* JADX WARN: Type inference failed for: r3v2, types: [int] */
    /* JADX WARN: Type inference failed for: r3v3 */
    /* JADX WARN: Type inference failed for: r3v4 */
    public final int hashCode() {
        int iE = i4.e.e(this.f16993h, i4.e.e(this.f16992g, i4.e.e(this.f16991f, i4.e.e(this.f16990e, i4.e.e(this.f16989d, i4.e.e(this.f16988c, i4.e.e(this.f16987b, this.f16986a.hashCode() * 31, 31), 31), 31), 31), 31), 31), 31);
        boolean z2 = this.f16994i;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        return iE + r10;
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("ItemPosition(view=");
        sb2.append(this.f16986a);
        sb2.append(", x=");
        sb2.append(this.f16987b);
        sb2.append(", y=");
        sb2.append(this.f16988c);
        sb2.append(", destCellX=");
        sb2.append(this.f16989d);
        sb2.append(", destCellY=");
        sb2.append(this.f16990e);
        sb2.append(", pageId=");
        sb2.append(this.f16991f);
        sb2.append(", spanX=");
        sb2.append(this.f16992g);
        sb2.append(", spanY=");
        sb2.append(this.f16993h);
        sb2.append(", bounce=");
        return com.honeyspace.ui.common.parser.a.n(sb2, this.f16994i, ")");
    }
}

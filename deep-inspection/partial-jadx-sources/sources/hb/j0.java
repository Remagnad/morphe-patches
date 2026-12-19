package hb;

import android.graphics.drawable.Drawable;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class j0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f13102a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final List f13103b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Drawable f13104c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final boolean f13105d;

    public j0(int i6, List list, Drawable drawable, boolean z2) {
        gi.k.m(drawable, "folderIcon");
        this.f13102a = i6;
        this.f13103b = list;
        this.f13104c = drawable;
        this.f13105d = z2;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof j0)) {
            return false;
        }
        j0 j0Var = (j0) obj;
        return this.f13102a == j0Var.f13102a && gi.k.d(this.f13103b, j0Var.f13103b) && gi.k.d(this.f13104c, j0Var.f13104c) && this.f13105d == j0Var.f13105d;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r1v5, types: [int] */
    /* JADX WARN: Type inference failed for: r3v2, types: [int] */
    /* JADX WARN: Type inference failed for: r3v3 */
    /* JADX WARN: Type inference failed for: r3v4 */
    public final int hashCode() {
        int iHashCode = (this.f13104c.hashCode() + com.honeyspace.ui.common.parser.a.d(this.f13103b, Integer.hashCode(this.f13102a) * 31, 31)) * 31;
        boolean z2 = this.f13105d;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        return iHashCode + r10;
    }

    public final String toString() {
        return "FolderIconCacheInfo(displayType=" + this.f13102a + ", packageList=" + this.f13103b + ", folderIcon=" + this.f13104c + ", nightMode=" + this.f13105d + ")";
    }
}

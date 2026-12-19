package eb;

import android.graphics.Rect;
import android.view.View;
import com.honeyspace.ui.common.iconview.IconView;

/* JADX INFO: loaded from: classes2.dex */
public final class d2 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final View f9329a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final cb.n f9330b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f9331c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f9332d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Rect f9333e;

    public d2(IconView iconView, cb.n nVar, int i6, int i10, Rect rect) {
        this.f9329a = iconView;
        this.f9330b = nVar;
        this.f9331c = i6;
        this.f9332d = i10;
        this.f9333e = rect;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof d2)) {
            return false;
        }
        d2 d2Var = (d2) obj;
        return gi.k.d(this.f9329a, d2Var.f9329a) && gi.k.d(this.f9330b, d2Var.f9330b) && this.f9331c == d2Var.f9331c && this.f9332d == d2Var.f9332d && gi.k.d(this.f9333e, d2Var.f9333e);
    }

    public final int hashCode() {
        return this.f9333e.hashCode() + i4.e.e(this.f9332d, i4.e.e(this.f9331c, (this.f9330b.hashCode() + (this.f9329a.hashCode() * 31)) * 31, 31), 31);
    }

    public final String toString() {
        return "AddItemWithAnim(view=" + this.f9329a + ", item=" + this.f9330b + ", oldPage=" + this.f9331c + ", newPage=" + this.f9332d + ", location=" + this.f9333e + ")";
    }
}

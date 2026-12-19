package lf;

import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.ShortcutItem;

/* JADX INFO: loaded from: classes2.dex */
public final class f0 extends i0 {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final ShortcutItem f16927m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f16928n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f16929o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f16930p;

    public f0(ShortcutItem shortcutItem, int i6, int i10, int i11) {
        gi.k.m(shortcutItem, ParserConstants.TAG_ITEM);
        this.f16927m = shortcutItem;
        this.f16928n = i6;
        this.f16929o = i10;
        this.f16930p = i11;
    }

    public static f0 i(f0 f0Var) {
        ShortcutItem shortcutItem = f0Var.f16927m;
        int i6 = f0Var.f16928n;
        int i10 = f0Var.f16929o;
        int i11 = f0Var.f16930p;
        f0Var.getClass();
        gi.k.m(shortcutItem, ParserConstants.TAG_ITEM);
        return new f0(shortcutItem, i6, i10, i11);
    }

    @Override // lf.i0
    public final String b() {
        int id2 = getId();
        ShortcutItem shortcutItem = this.f16927m;
        CharSequence value = shortcutItem.getLabel().getValue();
        return "Shortcut(id:" + id2 + " label:" + ((Object) value) + " intent:" + shortcutItem + " user:" + shortcutItem.getUser() + ") iconState:" + shortcutItem.getIconState().getValue();
    }

    @Override // lf.i0
    public final int c() {
        return this.f16928n;
    }

    @Override // lf.i0
    public final int d() {
        return this.f16929o;
    }

    @Override // lf.i0
    public final int e() {
        return this.f16930p;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof f0)) {
            return false;
        }
        f0 f0Var = (f0) obj;
        return gi.k.d(this.f16927m, f0Var.f16927m) && this.f16928n == f0Var.f16928n && this.f16929o == f0Var.f16929o && this.f16930p == f0Var.f16930p;
    }

    @Override // lf.i0
    public final void f(int i6) {
        this.f16928n = i6;
    }

    @Override // lf.i0
    public final void g(int i6) {
        this.f16929o = i6;
    }

    @Override // lf.i0, com.honeyspace.sdk.source.entity.ModelItemSupplier
    public final BaseItem getItem() {
        return this.f16927m;
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final String getLabel() {
        return this.f16927m.getA11yLabel();
    }

    @Override // lf.i0
    public final void h(int i6) {
        this.f16930p = i6;
    }

    public final int hashCode() {
        return Integer.hashCode(this.f16930p) + i4.e.e(this.f16929o, i4.e.e(this.f16928n, this.f16927m.hashCode() * 31, 31), 31);
    }

    public final ShortcutItem j() {
        return this.f16927m;
    }

    public final String toString() {
        return "Shortcut(item=" + this.f16927m + ", pageId=" + this.f16928n + ", x=" + this.f16929o + ", y=" + this.f16930p + ")";
    }
}

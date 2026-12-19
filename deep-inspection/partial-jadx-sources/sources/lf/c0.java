package lf;

import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.ShortcutItem;

/* JADX INFO: loaded from: classes2.dex */
public final class c0 extends i0 {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final ShortcutItem f16903m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f16904n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f16905o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f16906p;

    public c0(ShortcutItem shortcutItem, int i6, int i10, int i11) {
        gi.k.m(shortcutItem, ParserConstants.TAG_ITEM);
        this.f16903m = shortcutItem;
        this.f16904n = i6;
        this.f16905o = i10;
        this.f16906p = i11;
    }

    public static c0 i(c0 c0Var) {
        ShortcutItem shortcutItem = c0Var.f16903m;
        int i6 = c0Var.f16904n;
        int i10 = c0Var.f16905o;
        int i11 = c0Var.f16906p;
        c0Var.getClass();
        gi.k.m(shortcutItem, ParserConstants.TAG_ITEM);
        return new c0(shortcutItem, i6, i10, i11);
    }

    @Override // lf.i0
    public final String b() {
        int id2 = getId();
        ShortcutItem shortcutItem = this.f16903m;
        CharSequence value = shortcutItem.getLabel().getValue();
        return "DeepShortcut(id:" + id2 + " label:" + ((Object) value) + " intent:" + shortcutItem + " user:" + shortcutItem.getUser() + ") iconState:" + shortcutItem.getIconState().getValue();
    }

    @Override // lf.i0
    public final int c() {
        return this.f16904n;
    }

    @Override // lf.i0
    public final int d() {
        return this.f16905o;
    }

    @Override // lf.i0
    public final int e() {
        return this.f16906p;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof c0)) {
            return false;
        }
        c0 c0Var = (c0) obj;
        return gi.k.d(this.f16903m, c0Var.f16903m) && this.f16904n == c0Var.f16904n && this.f16905o == c0Var.f16905o && this.f16906p == c0Var.f16906p;
    }

    @Override // lf.i0
    public final void f(int i6) {
        this.f16904n = i6;
    }

    @Override // lf.i0
    public final void g(int i6) {
        this.f16905o = i6;
    }

    @Override // lf.i0, com.honeyspace.sdk.source.entity.ModelItemSupplier
    public final BaseItem getItem() {
        return this.f16903m;
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final String getLabel() {
        return this.f16903m.getA11yLabel();
    }

    @Override // lf.i0, com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final String getShortcutId() {
        return this.f16903m.getShortcutId();
    }

    @Override // lf.i0
    public final void h(int i6) {
        this.f16906p = i6;
    }

    public final int hashCode() {
        return Integer.hashCode(this.f16906p) + i4.e.e(this.f16905o, i4.e.e(this.f16904n, this.f16903m.hashCode() * 31, 31), 31);
    }

    @Override // lf.i0, com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final boolean isDeepShortcutItem() {
        return true;
    }

    public final ShortcutItem j() {
        return this.f16903m;
    }

    public final String toString() {
        return "DeepShortcut(item=" + this.f16903m + ", pageId=" + this.f16904n + ", x=" + this.f16905o + ", y=" + this.f16906p + ")";
    }
}

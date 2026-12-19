package cb;

import android.content.ComponentName;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.ShortcutItem;

/* JADX INFO: loaded from: classes2.dex */
public final class k extends n {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ShortcutItem f4433e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f4434h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f4435i;

    public k(int i6, ShortcutItem shortcutItem, boolean z2) {
        gi.k.m(shortcutItem, ParserConstants.TAG_ITEM);
        this.f4433e = shortcutItem;
        this.f4434h = i6;
        this.f4435i = z2;
    }

    @Override // cb.n
    public final String b() {
        ShortcutItem shortcutItem = this.f4433e;
        CharSequence value = shortcutItem.getLabel().getValue();
        return " " + ((Object) value) + "/" + shortcutItem.getIntent();
    }

    @Override // cb.n
    public final ComponentName c() {
        ComponentName component = this.f4433e.getIntent().getComponent();
        return component == null ? new ComponentName("", "") : component;
    }

    @Override // cb.n
    public final IconItem d() {
        return this.f4433e;
    }

    @Override // cb.n
    public final int e() {
        return this.f4434h;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof k)) {
            return false;
        }
        k kVar = (k) obj;
        return gi.k.d(this.f4433e, kVar.f4433e) && this.f4434h == kVar.f4434h && this.f4435i == kVar.f4435i;
    }

    @Override // cb.n
    public final ItemType f() {
        return ItemType.DEEP_SHORTCUT;
    }

    @Override // cb.n
    public final boolean g() {
        return this.f4435i;
    }

    @Override // com.honeyspace.sdk.source.entity.ModelItemSupplier
    public final BaseItem getItem() {
        return this.f4433e;
    }

    @Override // cb.n, com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final String getShortcutId() {
        return this.f4433e.getShortcutId();
    }

    @Override // cb.n
    public final void h(boolean z2) {
        this.f4435i = z2;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v4, types: [int] */
    /* JADX WARN: Type inference failed for: r3v2, types: [int] */
    /* JADX WARN: Type inference failed for: r3v3 */
    /* JADX WARN: Type inference failed for: r3v4 */
    public final int hashCode() {
        int iE = i4.e.e(this.f4434h, this.f4433e.hashCode() * 31, 31);
        boolean z2 = this.f4435i;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        return iE + r10;
    }

    @Override // cb.n
    public final void i(int i6) {
        this.f4434h = i6;
    }

    @Override // cb.n, com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final boolean isDeepShortcutItem() {
        return true;
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final boolean isItemInFolder() {
        return true;
    }

    public final ShortcutItem j() {
        return this.f4433e;
    }

    public final String toString() {
        int i6 = this.f4434h;
        boolean z2 = this.f4435i;
        StringBuilder sb2 = new StringBuilder("DeepShortcut(item=");
        sb2.append(this.f4433e);
        sb2.append(", rank=");
        sb2.append(i6);
        sb2.append(", isHomeFolder=");
        return com.honeyspace.ui.common.parser.a.n(sb2, z2, ")");
    }
}

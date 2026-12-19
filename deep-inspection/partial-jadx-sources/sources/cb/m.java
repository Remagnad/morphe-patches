package cb;

import android.content.ComponentName;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.ShortcutItem;

/* JADX INFO: loaded from: classes2.dex */
public final class m extends n {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ShortcutItem f4439e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f4440h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f4441i;

    public m(int i6, ShortcutItem shortcutItem, boolean z2) {
        gi.k.m(shortcutItem, ParserConstants.TAG_ITEM);
        this.f4439e = shortcutItem;
        this.f4440h = i6;
        this.f4441i = z2;
    }

    @Override // cb.n
    public final String b() {
        ShortcutItem shortcutItem = this.f4439e;
        CharSequence value = shortcutItem.getLabel().getValue();
        return " " + ((Object) value) + "/" + shortcutItem.getIntent();
    }

    @Override // cb.n
    public final ComponentName c() {
        ComponentName component = this.f4439e.getIntent().getComponent();
        return component == null ? new ComponentName("", "") : component;
    }

    @Override // cb.n
    public final IconItem d() {
        return this.f4439e;
    }

    @Override // cb.n
    public final int e() {
        return this.f4440h;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof m)) {
            return false;
        }
        m mVar = (m) obj;
        return gi.k.d(this.f4439e, mVar.f4439e) && this.f4440h == mVar.f4440h && this.f4441i == mVar.f4441i;
    }

    @Override // cb.n
    public final ItemType f() {
        return ItemType.SHORTCUT;
    }

    @Override // cb.n
    public final boolean g() {
        return this.f4441i;
    }

    @Override // com.honeyspace.sdk.source.entity.ModelItemSupplier
    public final BaseItem getItem() {
        return this.f4439e;
    }

    @Override // cb.n
    public final void h(boolean z2) {
        this.f4441i = z2;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v4, types: [int] */
    /* JADX WARN: Type inference failed for: r3v2, types: [int] */
    /* JADX WARN: Type inference failed for: r3v3 */
    /* JADX WARN: Type inference failed for: r3v4 */
    public final int hashCode() {
        int iE = i4.e.e(this.f4440h, this.f4439e.hashCode() * 31, 31);
        boolean z2 = this.f4441i;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        return iE + r10;
    }

    @Override // cb.n
    public final void i(int i6) {
        this.f4440h = i6;
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final boolean isItemInFolder() {
        return true;
    }

    public final ShortcutItem j() {
        return this.f4439e;
    }

    public final String toString() {
        int i6 = this.f4440h;
        boolean z2 = this.f4441i;
        StringBuilder sb2 = new StringBuilder("Shortcut(item=");
        sb2.append(this.f4439e);
        sb2.append(", rank=");
        sb2.append(i6);
        sb2.append(", isHomeFolder=");
        return com.honeyspace.ui.common.parser.a.n(sb2, z2, ")");
    }
}

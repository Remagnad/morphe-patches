package fc;

import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.ShortcutItem;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends i {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final ShortcutItem f10979j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f10980k;

    public e(ShortcutItem shortcutItem, int i6) {
        gi.k.m(shortcutItem, ParserConstants.TAG_ITEM);
        this.f10979j = shortcutItem;
        this.f10980k = i6;
    }

    @Override // fc.i
    public final String a() {
        ShortcutItem shortcutItem = this.f10979j;
        int id2 = shortcutItem.getId();
        CharSequence value = shortcutItem.getLabel().getValue();
        return "DeepShortcut(id:" + id2 + " label:" + ((Object) value) + " intent:" + shortcutItem + " user:" + shortcutItem.getUser() + ") iconState:" + shortcutItem.getIconState().getValue();
    }

    @Override // fc.i
    public final IconItem b() {
        return this.f10979j;
    }

    @Override // fc.i
    public final int c() {
        return this.f10980k;
    }

    @Override // fc.i
    public final void d(int i6) {
        this.f10980k = i6;
    }

    public final ShortcutItem e() {
        return this.f10979j;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof e)) {
            return false;
        }
        e eVar = (e) obj;
        return gi.k.d(this.f10979j, eVar.f10979j) && this.f10980k == eVar.f10980k;
    }

    @Override // com.honeyspace.sdk.source.entity.ModelItemSupplier
    public final BaseItem getItem() {
        return this.f10979j;
    }

    @Override // fc.i, com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final String getShortcutId() {
        return this.f10979j.getShortcutId();
    }

    public final int hashCode() {
        return Integer.hashCode(this.f10980k) + (this.f10979j.hashCode() * 31);
    }

    @Override // fc.i, com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final boolean isDeepShortcutItem() {
        return true;
    }

    public final String toString() {
        return "DeepShortcut(item=" + this.f10979j + ", rank=" + this.f10980k + ")";
    }
}

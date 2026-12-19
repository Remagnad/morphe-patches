package fc;

import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.ShortcutItem;

/* JADX INFO: loaded from: classes2.dex */
public final class h extends i {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final ShortcutItem f10985j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f10986k;

    public /* synthetic */ h(ShortcutItem shortcutItem) {
        this(shortcutItem, 0);
    }

    @Override // fc.i
    public final String a() {
        ShortcutItem shortcutItem = this.f10985j;
        int id2 = shortcutItem.getId();
        CharSequence value = shortcutItem.getLabel().getValue();
        return "Shortcut(id:" + id2 + " label:" + ((Object) value) + " intent:" + shortcutItem + " user:" + shortcutItem.getUser() + ") iconState:" + shortcutItem.getIconState().getValue();
    }

    @Override // fc.i
    public final IconItem b() {
        return this.f10985j;
    }

    @Override // fc.i
    public final int c() {
        return this.f10986k;
    }

    @Override // fc.i
    public final void d(int i6) {
        this.f10986k = i6;
    }

    public final ShortcutItem e() {
        return this.f10985j;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof h)) {
            return false;
        }
        h hVar = (h) obj;
        return gi.k.d(this.f10985j, hVar.f10985j) && this.f10986k == hVar.f10986k;
    }

    @Override // com.honeyspace.sdk.source.entity.ModelItemSupplier
    public final BaseItem getItem() {
        return this.f10985j;
    }

    public final int hashCode() {
        return Integer.hashCode(this.f10986k) + (this.f10985j.hashCode() * 31);
    }

    public final String toString() {
        return "Shortcut(item=" + this.f10985j + ", rank=" + this.f10986k + ")";
    }

    public h(ShortcutItem shortcutItem, int i6) {
        gi.k.m(shortcutItem, ParserConstants.TAG_ITEM);
        this.f10985j = shortcutItem;
        this.f10986k = i6;
    }
}

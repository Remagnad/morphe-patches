package cb;

import android.content.ComponentName;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.IconItem;

/* JADX INFO: loaded from: classes2.dex */
public final class j extends n {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final AppItem f4430e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f4431h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f4432i;

    public j(int i6, AppItem appItem, boolean z2) {
        gi.k.m(appItem, ParserConstants.TAG_ITEM);
        this.f4430e = appItem;
        this.f4431h = i6;
        this.f4432i = z2;
    }

    @Override // cb.n
    public final String b() {
        AppItem appItem = this.f4430e;
        CharSequence value = appItem.getLabel().getValue();
        return " " + ((Object) value) + "/" + appItem.getComponent().getComponentName().getClassName();
    }

    @Override // cb.n, com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final int badgeCounts() {
        Integer value = this.f4430e.getBadgeCount().getValue();
        if (value == null) {
            return 0;
        }
        return value.intValue();
    }

    @Override // cb.n
    public final ComponentName c() {
        return this.f4430e.getComponent().getComponentName();
    }

    @Override // cb.n
    public final IconItem d() {
        return this.f4430e;
    }

    @Override // cb.n
    public final int e() {
        return this.f4431h;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof j)) {
            return false;
        }
        j jVar = (j) obj;
        return gi.k.d(this.f4430e, jVar.f4430e) && this.f4431h == jVar.f4431h && this.f4432i == jVar.f4432i;
    }

    @Override // cb.n
    public final ItemType f() {
        return ItemType.APP;
    }

    @Override // cb.n
    public final boolean g() {
        return this.f4432i;
    }

    @Override // com.honeyspace.sdk.source.entity.ModelItemSupplier
    public final BaseItem getItem() {
        return this.f4430e;
    }

    @Override // cb.n
    public final void h(boolean z2) {
        this.f4432i = z2;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v4, types: [int] */
    /* JADX WARN: Type inference failed for: r3v2, types: [int] */
    /* JADX WARN: Type inference failed for: r3v3 */
    /* JADX WARN: Type inference failed for: r3v4 */
    public final int hashCode() {
        int iE = i4.e.e(this.f4431h, this.f4430e.hashCode() * 31, 31);
        boolean z2 = this.f4432i;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        return iE + r10;
    }

    @Override // cb.n
    public final void i(int i6) {
        this.f4431h = i6;
    }

    @Override // cb.n, com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final boolean isApplicationItem() {
        return true;
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final boolean isItemInFolder() {
        return true;
    }

    public final AppItem j() {
        return this.f4430e;
    }

    public final String toString() {
        int i6 = this.f4431h;
        boolean z2 = this.f4432i;
        StringBuilder sb2 = new StringBuilder("App(item=");
        sb2.append(this.f4430e);
        sb2.append(", rank=");
        sb2.append(i6);
        sb2.append(", isHomeFolder=");
        return com.honeyspace.ui.common.parser.a.n(sb2, z2, ")");
    }
}

package cb;

import android.content.ComponentName;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import java.util.Iterator;

/* JADX INFO: loaded from: classes2.dex */
public final class l extends n {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final PairAppsItem f4436e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f4437h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f4438i;

    public l(PairAppsItem pairAppsItem, int i6, boolean z2) {
        gi.k.m(pairAppsItem, ParserConstants.TAG_ITEM);
        this.f4436e = pairAppsItem;
        this.f4437h = i6;
        this.f4438i = z2;
    }

    @Override // cb.n
    public final String b() {
        PairAppsItem pairAppsItem = this.f4436e;
        String strValueOf = String.valueOf(pairAppsItem.getLabel().getValue());
        Iterator<T> it = pairAppsItem.getChildren().iterator();
        while (it.hasNext()) {
            strValueOf = ((Object) strValueOf) + ((PairAppsItem.PairAppChildren) it.next()).getComponentKey().getComponentName().getClassName() + " ";
        }
        return strValueOf;
    }

    @Override // cb.n
    public final ComponentName c() {
        return new ComponentName("", "");
    }

    @Override // cb.n
    public final IconItem d() {
        return this.f4436e;
    }

    @Override // cb.n
    public final int e() {
        return this.f4437h;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof l)) {
            return false;
        }
        l lVar = (l) obj;
        return gi.k.d(this.f4436e, lVar.f4436e) && this.f4437h == lVar.f4437h && this.f4438i == lVar.f4438i;
    }

    @Override // cb.n
    public final ItemType f() {
        return ItemType.PAIR_APPS;
    }

    @Override // cb.n
    public final boolean g() {
        return this.f4438i;
    }

    @Override // com.honeyspace.sdk.source.entity.ModelItemSupplier
    public final BaseItem getItem() {
        return this.f4436e;
    }

    @Override // cb.n
    public final void h(boolean z2) {
        this.f4438i = z2;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v4, types: [int] */
    /* JADX WARN: Type inference failed for: r3v2, types: [int] */
    /* JADX WARN: Type inference failed for: r3v3 */
    /* JADX WARN: Type inference failed for: r3v4 */
    public final int hashCode() {
        int iE = i4.e.e(this.f4437h, this.f4436e.hashCode() * 31, 31);
        boolean z2 = this.f4438i;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        return iE + r10;
    }

    @Override // cb.n
    public final void i(int i6) {
        this.f4437h = i6;
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final boolean isItemInFolder() {
        return true;
    }

    public final PairAppsItem j() {
        return this.f4436e;
    }

    public final String toString() {
        int i6 = this.f4437h;
        boolean z2 = this.f4438i;
        StringBuilder sb2 = new StringBuilder("PairApps(item=");
        sb2.append(this.f4436e);
        sb2.append(", rank=");
        sb2.append(i6);
        sb2.append(", isHomeFolder=");
        return com.honeyspace.ui.common.parser.a.n(sb2, z2, ")");
    }
}

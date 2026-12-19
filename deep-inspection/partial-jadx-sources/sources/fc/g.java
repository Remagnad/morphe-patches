package fc;

import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.PairAppsItem;

/* JADX INFO: loaded from: classes2.dex */
public final class g extends i {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final PairAppsItem f10983j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f10984k;

    public g(PairAppsItem pairAppsItem, int i6) {
        this.f10983j = pairAppsItem;
        this.f10984k = i6;
    }

    @Override // fc.i
    public final String a() {
        PairAppsItem pairAppsItem = this.f10983j;
        return "PairApps(id:" + pairAppsItem.getId() + " label:" + ((Object) pairAppsItem.getLabel().getValue()) + " intent:" + pairAppsItem + ")";
    }

    @Override // fc.i
    public final IconItem b() {
        return this.f10983j;
    }

    @Override // fc.i
    public final int c() {
        return this.f10984k;
    }

    @Override // fc.i
    public final void d(int i6) {
        this.f10984k = i6;
    }

    public final PairAppsItem e() {
        return this.f10983j;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof g)) {
            return false;
        }
        g gVar = (g) obj;
        return gi.k.d(this.f10983j, gVar.f10983j) && this.f10984k == gVar.f10984k;
    }

    @Override // com.honeyspace.sdk.source.entity.ModelItemSupplier
    public final BaseItem getItem() {
        return this.f10983j;
    }

    public final int hashCode() {
        return Integer.hashCode(this.f10984k) + (this.f10983j.hashCode() * 31);
    }

    @Override // fc.i, com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final boolean isPairAppsItem() {
        return true;
    }

    public final String toString() {
        return "PairApps(item=" + this.f10983j + ", rank=" + this.f10984k + ")";
    }
}

package fc;

import com.honeyspace.sdk.source.entity.AppsButtonItem;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.IconItem;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends i {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final AppsButtonItem f10977j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f10978k;

    public d(AppsButtonItem appsButtonItem, int i6) {
        this.f10977j = appsButtonItem;
        this.f10978k = i6;
    }

    @Override // fc.i
    public final IconItem b() {
        return this.f10977j;
    }

    @Override // fc.i
    public final int c() {
        return this.f10978k;
    }

    @Override // fc.i
    public final void d(int i6) {
        this.f10978k = i6;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof d)) {
            return false;
        }
        d dVar = (d) obj;
        return gi.k.d(this.f10977j, dVar.f10977j) && this.f10978k == dVar.f10978k;
    }

    @Override // com.honeyspace.sdk.source.entity.ModelItemSupplier
    public final BaseItem getItem() {
        return this.f10977j;
    }

    public final int hashCode() {
        return Integer.hashCode(this.f10978k) + (this.f10977j.hashCode() * 31);
    }

    @Override // fc.i, com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final boolean isAppsButton() {
        return true;
    }

    public final String toString() {
        return "AppsButton(item=" + this.f10977j + ", rank=" + this.f10978k + ")";
    }
}

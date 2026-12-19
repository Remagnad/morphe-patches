package fc;

import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.IconItem;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends i {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final AppItem f10975j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f10976k;

    public c(AppItem appItem, int i6) {
        gi.k.m(appItem, ParserConstants.TAG_ITEM);
        this.f10975j = appItem;
        this.f10976k = i6;
    }

    @Override // fc.i
    public final IconItem b() {
        return this.f10975j;
    }

    @Override // fc.i, com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final int badgeCounts() {
        Integer value = this.f10975j.getBadgeCount().getValue();
        if (value == null) {
            return 0;
        }
        return value.intValue();
    }

    @Override // fc.i
    public final int c() {
        return this.f10976k;
    }

    @Override // fc.i
    public final void d(int i6) {
        this.f10976k = i6;
    }

    public final AppItem e() {
        return this.f10975j;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof c)) {
            return false;
        }
        c cVar = (c) obj;
        return gi.k.d(this.f10975j, cVar.f10975j) && this.f10976k == cVar.f10976k;
    }

    @Override // com.honeyspace.sdk.source.entity.ModelItemSupplier
    public final BaseItem getItem() {
        return this.f10975j;
    }

    public final int hashCode() {
        return Integer.hashCode(this.f10976k) + (this.f10975j.hashCode() * 31);
    }

    @Override // fc.i, com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final boolean isApplicationItem() {
        return true;
    }

    public final String toString() {
        return "App(item=" + this.f10975j + ", rank=" + this.f10976k + ")";
    }
}

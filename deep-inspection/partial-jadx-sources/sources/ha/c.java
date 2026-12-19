package ha;

import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.IconItem;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final AppItem f12930e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f12931h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f12932i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f12933j;

    public c(AppItem appItem, int i6, int i10) {
        gi.k.m(appItem, ParserConstants.TAG_ITEM);
        this.f12930e = appItem;
        this.f12931h = i6;
        this.f12932i = i10;
        this.f12933j = false;
    }

    @Override // ha.e
    public final boolean b() {
        return this.f12933j;
    }

    @Override // ha.e, com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final int badgeCounts() {
        Integer value = this.f12930e.getBadgeCount().getValue();
        if (value == null) {
            return 0;
        }
        return value.intValue();
    }

    @Override // ha.e
    public final IconItem c() {
        return this.f12930e;
    }

    @Override // ha.e
    public final int d() {
        return this.f12931h;
    }

    @Override // ha.e
    public final int e() {
        return this.f12932i;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof c)) {
            return false;
        }
        c cVar = (c) obj;
        return gi.k.d(this.f12930e, cVar.f12930e) && this.f12931h == cVar.f12931h && this.f12932i == cVar.f12932i && this.f12933j == cVar.f12933j;
    }

    @Override // ha.e
    public final void f() {
        this.f12933j = false;
    }

    @Override // ha.e
    public final void g(int i6) {
        this.f12931h = i6;
    }

    @Override // com.honeyspace.sdk.source.entity.ModelItemSupplier
    public final BaseItem getItem() {
        return this.f12930e;
    }

    @Override // ha.e
    public final void h(int i6) {
        this.f12932i = i6;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v5, types: [int] */
    /* JADX WARN: Type inference failed for: r3v2, types: [int] */
    /* JADX WARN: Type inference failed for: r3v3 */
    /* JADX WARN: Type inference failed for: r3v4 */
    public final int hashCode() {
        int iE = i4.e.e(this.f12932i, i4.e.e(this.f12931h, this.f12930e.hashCode() * 31, 31), 31);
        boolean z2 = this.f12933j;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        return iE + r10;
    }

    @Override // ha.e, com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final boolean isApplicationItem() {
        return true;
    }

    public final String toString() {
        return "App(item=" + this.f12930e + ", pageRank=" + this.f12931h + ", rank=" + this.f12932i + ", dragged=" + this.f12933j + ")";
    }
}

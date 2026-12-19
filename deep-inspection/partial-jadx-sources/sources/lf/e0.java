package lf;

import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.PairAppsItem;

/* JADX INFO: loaded from: classes2.dex */
public final class e0 extends i0 {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final PairAppsItem f16917m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f16918n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f16919o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f16920p;

    public e0(PairAppsItem pairAppsItem, int i6, int i10, int i11) {
        gi.k.m(pairAppsItem, ParserConstants.TAG_ITEM);
        this.f16917m = pairAppsItem;
        this.f16918n = i6;
        this.f16919o = i10;
        this.f16920p = i11;
    }

    public static e0 i(e0 e0Var) {
        PairAppsItem pairAppsItem = e0Var.f16917m;
        int i6 = e0Var.f16918n;
        int i10 = e0Var.f16919o;
        int i11 = e0Var.f16920p;
        e0Var.getClass();
        gi.k.m(pairAppsItem, ParserConstants.TAG_ITEM);
        return new e0(pairAppsItem, i6, i10, i11);
    }

    @Override // lf.i0
    public final String b() {
        int id2 = getId();
        PairAppsItem pairAppsItem = this.f16917m;
        return "PairApps(id:" + id2 + " label:" + ((Object) pairAppsItem.getLabel().getValue()) + " intent:" + pairAppsItem + ")";
    }

    @Override // lf.i0
    public final int c() {
        return this.f16918n;
    }

    @Override // lf.i0
    public final int d() {
        return this.f16919o;
    }

    @Override // lf.i0
    public final int e() {
        return this.f16920p;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof e0)) {
            return false;
        }
        e0 e0Var = (e0) obj;
        return gi.k.d(this.f16917m, e0Var.f16917m) && this.f16918n == e0Var.f16918n && this.f16919o == e0Var.f16919o && this.f16920p == e0Var.f16920p;
    }

    @Override // lf.i0
    public final void f(int i6) {
        this.f16918n = i6;
    }

    @Override // lf.i0
    public final void g(int i6) {
        this.f16919o = i6;
    }

    @Override // lf.i0, com.honeyspace.sdk.source.entity.ModelItemSupplier
    public final BaseItem getItem() {
        return this.f16917m;
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final String getLabel() {
        return this.f16917m.getA11yLabel();
    }

    @Override // lf.i0
    public final void h(int i6) {
        this.f16920p = i6;
    }

    public final int hashCode() {
        return Integer.hashCode(this.f16920p) + i4.e.e(this.f16919o, i4.e.e(this.f16918n, this.f16917m.hashCode() * 31, 31), 31);
    }

    @Override // lf.i0, com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final boolean isPairAppsItem() {
        return true;
    }

    public final PairAppsItem j() {
        return this.f16917m;
    }

    public final String toString() {
        return "PairApps(item=" + this.f16917m + ", pageId=" + this.f16918n + ", x=" + this.f16919o + ", y=" + this.f16920p + ")";
    }
}

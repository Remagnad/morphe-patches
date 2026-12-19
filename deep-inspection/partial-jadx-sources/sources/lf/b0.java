package lf;

import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.BaseItem;

/* JADX INFO: loaded from: classes2.dex */
public final class b0 extends i0 {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final AppItem f16896m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f16897n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f16898o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f16899p;

    public b0(AppItem appItem, int i6, int i10, int i11) {
        gi.k.m(appItem, ParserConstants.TAG_ITEM);
        this.f16896m = appItem;
        this.f16897n = i6;
        this.f16898o = i10;
        this.f16899p = i11;
    }

    public static b0 i(b0 b0Var) {
        AppItem appItem = b0Var.f16896m;
        int i6 = b0Var.f16897n;
        int i10 = b0Var.f16898o;
        int i11 = b0Var.f16899p;
        b0Var.getClass();
        gi.k.m(appItem, ParserConstants.TAG_ITEM);
        return new b0(appItem, i6, i10, i11);
    }

    @Override // lf.i0, com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final int badgeCounts() {
        Integer value = this.f16896m.getBadgeCount().getValue();
        if (value == null) {
            return 0;
        }
        return value.intValue();
    }

    @Override // lf.i0
    public final int c() {
        return this.f16897n;
    }

    @Override // lf.i0
    public final int d() {
        return this.f16898o;
    }

    @Override // lf.i0
    public final int e() {
        return this.f16899p;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof b0)) {
            return false;
        }
        b0 b0Var = (b0) obj;
        return gi.k.d(this.f16896m, b0Var.f16896m) && this.f16897n == b0Var.f16897n && this.f16898o == b0Var.f16898o && this.f16899p == b0Var.f16899p;
    }

    @Override // lf.i0
    public final void f(int i6) {
        this.f16897n = i6;
    }

    @Override // lf.i0
    public final void g(int i6) {
        this.f16898o = i6;
    }

    @Override // lf.i0, com.honeyspace.sdk.source.entity.ModelItemSupplier
    public final BaseItem getItem() {
        return this.f16896m;
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final String getLabel() {
        return this.f16896m.getA11yLabel();
    }

    @Override // lf.i0
    public final void h(int i6) {
        this.f16899p = i6;
    }

    public final int hashCode() {
        return Integer.hashCode(this.f16899p) + i4.e.e(this.f16898o, i4.e.e(this.f16897n, this.f16896m.hashCode() * 31, 31), 31);
    }

    @Override // lf.i0, com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final boolean isApplicationItem() {
        return true;
    }

    public final AppItem j() {
        return this.f16896m;
    }

    public final String toString() {
        return "App(item=" + this.f16896m + ", pageId=" + this.f16897n + ", x=" + this.f16898o + ", y=" + this.f16899p + ")";
    }
}

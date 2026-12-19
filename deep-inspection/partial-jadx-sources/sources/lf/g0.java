package lf;

import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.IconState;
import com.honeyspace.sdk.source.entity.StackedWidgetItem;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.data.SharedDataConstants;

/* JADX INFO: loaded from: classes2.dex */
public final class g0 extends i0 implements StackedWidgetItem {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final int f16933m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f16934n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f16935o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f16936p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f16937q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f16938r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public String f16939s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public int f16940t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public int f16941u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final int f16942v;
    public final g0 w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public String f16943x;

    public /* synthetic */ g0(int i6, int i10, int i11, int i12, int i13, int i14, int i15, int i16) {
        this(i6, i10, i11, i12, i13, i14, (i16 & 64) != 0 ? "" : null, (i16 & 128) != 0 ? -1 : 0, 0, (i16 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? IconState.NONE.getState() : i15);
    }

    public static g0 i(g0 g0Var, int i6, int i10, int i11) {
        int i12 = (i11 & 1) != 0 ? g0Var.f16933m : 0;
        int i13 = (i11 & 2) != 0 ? g0Var.f16934n : i6;
        int i14 = (i11 & 4) != 0 ? g0Var.f16935o : i10;
        int i15 = (i11 & 8) != 0 ? g0Var.f16936p : 0;
        int i16 = (i11 & 16) != 0 ? g0Var.f16937q : 0;
        int i17 = (i11 & 32) != 0 ? g0Var.f16938r : 0;
        String str = (i11 & 64) != 0 ? g0Var.f16939s : null;
        int i18 = (i11 & 128) != 0 ? g0Var.f16940t : 0;
        int i19 = (i11 & 256) != 0 ? g0Var.f16941u : 0;
        int i20 = (i11 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? g0Var.f16942v : 0;
        g0Var.getClass();
        gi.k.m(str, "component");
        return new g0(i12, i13, i14, i15, i16, i17, str, i18, i19, i20);
    }

    @Override // lf.i0
    public final int c() {
        return this.f16936p;
    }

    @Override // lf.i0
    public final int d() {
        return this.f16937q;
    }

    @Override // lf.i0
    public final int e() {
        return this.f16938r;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof g0)) {
            return false;
        }
        g0 g0Var = (g0) obj;
        return this.f16933m == g0Var.f16933m && this.f16934n == g0Var.f16934n && this.f16935o == g0Var.f16935o && this.f16936p == g0Var.f16936p && this.f16937q == g0Var.f16937q && this.f16938r == g0Var.f16938r && gi.k.d(this.f16939s, g0Var.f16939s) && this.f16940t == g0Var.f16940t && this.f16941u == g0Var.f16941u && this.f16942v == g0Var.f16942v;
    }

    @Override // lf.i0
    public final void f(int i6) {
        this.f16936p = i6;
    }

    @Override // lf.i0
    public final void g(int i6) {
        this.f16937q = i6;
    }

    @Override // com.honeyspace.sdk.source.entity.StackedWidgetItem
    public final String getComponent() {
        return this.f16939s;
    }

    @Override // com.honeyspace.sdk.source.entity.StackedWidgetItem
    public final int getCurrentPage() {
        return this.f16941u;
    }

    @Override // com.honeyspace.sdk.source.entity.StackedWidgetItem
    public final int getCurrentPageWidgetId() {
        return this.f16940t;
    }

    @Override // lf.i0, com.honeyspace.sdk.source.entity.BaseItem
    public final int getId() {
        return this.f16933m;
    }

    @Override // lf.i0, com.honeyspace.sdk.source.entity.ModelItemSupplier
    public final BaseItem getItem() {
        return this.w;
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final String getLabel() {
        return this.f16943x;
    }

    @Override // com.honeyspace.sdk.source.entity.StackedWidgetItem
    public final int getRestored() {
        return this.f16942v;
    }

    @Override // lf.i0, com.honeyspace.sdk.source.entity.SpannableItem
    public final int getSpanX() {
        return this.f16934n;
    }

    @Override // lf.i0, com.honeyspace.sdk.source.entity.SpannableItem
    public final int getSpanY() {
        return this.f16935o;
    }

    @Override // lf.i0, com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final int getWidgetId() {
        return this.f16940t;
    }

    @Override // lf.i0, com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final int getWidgetSpanX() {
        return this.f16934n;
    }

    @Override // lf.i0, com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final int getWidgetSpanY() {
        return this.f16935o;
    }

    @Override // lf.i0
    public final void h(int i6) {
        this.f16938r = i6;
    }

    public final int hashCode() {
        return Integer.hashCode(this.f16942v) + i4.e.e(this.f16941u, i4.e.e(this.f16940t, i4.e.f(this.f16939s, i4.e.e(this.f16938r, i4.e.e(this.f16937q, i4.e.e(this.f16936p, i4.e.e(this.f16935o, i4.e.e(this.f16934n, Integer.hashCode(this.f16933m) * 31, 31), 31), 31), 31), 31), 31), 31), 31);
    }

    @Override // lf.i0, com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final boolean isStackedWidgetItem() {
        return true;
    }

    @Override // com.honeyspace.sdk.source.entity.StackedWidgetItem
    public final void setComponent(String str) {
        gi.k.m(str, "<set-?>");
        this.f16939s = str;
    }

    @Override // com.honeyspace.sdk.source.entity.StackedWidgetItem
    public final void setCurrentPage(int i6) {
        this.f16941u = i6;
    }

    @Override // com.honeyspace.sdk.source.entity.StackedWidgetItem
    public final void setCurrentPageWidgetId(int i6) {
        this.f16940t = i6;
    }

    @Override // lf.i0, com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final void setLabel(String str) {
        gi.k.m(str, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
        this.f16943x = str;
    }

    @Override // lf.i0, com.honeyspace.sdk.source.entity.SpannableItem
    public final void setSpanX(int i6) {
        this.f16934n = i6;
    }

    @Override // lf.i0, com.honeyspace.sdk.source.entity.SpannableItem
    public final void setSpanY(int i6) {
        this.f16935o = i6;
    }

    public final String toString() {
        int i6 = this.f16934n;
        int i10 = this.f16935o;
        int i11 = this.f16936p;
        int i12 = this.f16937q;
        int i13 = this.f16938r;
        String str = this.f16939s;
        int i14 = this.f16940t;
        int i15 = this.f16941u;
        StringBuilder sb2 = new StringBuilder("StackedWidget(id=");
        i4.e.u(sb2, this.f16933m, ", spanX=", i6, ", spanY=");
        i4.e.u(sb2, i10, ", pageId=", i11, ", x=");
        i4.e.u(sb2, i12, ", y=", i13, ", component=");
        com.honeyspace.ui.common.parser.a.x(sb2, str, ", currentPageWidgetId=", i14, ", currentPage=");
        sb2.append(i15);
        sb2.append(", restored=");
        return com.honeyspace.ui.common.parser.a.l(sb2, this.f16942v, ")");
    }

    public g0(int i6, int i10, int i11, int i12, int i13, int i14, String str, int i15, int i16, int i17) {
        gi.k.m(str, "component");
        this.f16933m = i6;
        this.f16934n = i10;
        this.f16935o = i11;
        this.f16936p = i12;
        this.f16937q = i13;
        this.f16938r = i14;
        this.f16939s = str;
        this.f16940t = i15;
        this.f16941u = i16;
        this.f16942v = i17;
        this.w = this;
        this.f16943x = "";
    }
}

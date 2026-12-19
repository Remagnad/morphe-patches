package lf;

import android.os.UserHandle;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.IconState;
import com.honeyspace.sdk.source.entity.WidgetItem;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.data.SharedDataConstants;

/* JADX INFO: loaded from: classes2.dex */
public final class h0 extends i0 implements WidgetItem {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final int f16950m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final int f16951n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final String f16952o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f16953p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f16954q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f16955r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f16956s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public int f16957t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final UserHandle f16958u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final int f16959v;
    public final h0 w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public String f16960x;

    public /* synthetic */ h0(int i6, int i10, String str, int i11, int i12, int i13, int i14, int i15, UserHandle userHandle) {
        this(i6, i10, str, i11, i12, i13, i14, i15, userHandle, IconState.NONE.getState());
    }

    public static h0 i(h0 h0Var, int i6, int i10, int i11) {
        int i12 = (i11 & 1) != 0 ? h0Var.f16950m : 0;
        int i13 = (i11 & 2) != 0 ? h0Var.f16951n : 0;
        String str = (i11 & 4) != 0 ? h0Var.f16952o : null;
        int i14 = (i11 & 8) != 0 ? h0Var.f16953p : i6;
        int i15 = (i11 & 16) != 0 ? h0Var.f16954q : i10;
        int i16 = (i11 & 32) != 0 ? h0Var.f16955r : 0;
        int i17 = (i11 & 64) != 0 ? h0Var.f16956s : 0;
        int i18 = (i11 & 128) != 0 ? h0Var.f16957t : 0;
        UserHandle userHandle = (i11 & 256) != 0 ? h0Var.f16958u : null;
        int i19 = (i11 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? h0Var.f16959v : 0;
        h0Var.getClass();
        gi.k.m(str, "component");
        gi.k.m(userHandle, "user");
        return new h0(i12, i13, str, i14, i15, i16, i17, i18, userHandle, i19);
    }

    @Override // lf.i0
    public final int c() {
        return this.f16955r;
    }

    @Override // lf.i0
    public final int d() {
        return this.f16956s;
    }

    @Override // lf.i0
    public final int e() {
        return this.f16957t;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof h0)) {
            return false;
        }
        h0 h0Var = (h0) obj;
        return this.f16950m == h0Var.f16950m && this.f16951n == h0Var.f16951n && gi.k.d(this.f16952o, h0Var.f16952o) && this.f16953p == h0Var.f16953p && this.f16954q == h0Var.f16954q && this.f16955r == h0Var.f16955r && this.f16956s == h0Var.f16956s && this.f16957t == h0Var.f16957t && gi.k.d(this.f16958u, h0Var.f16958u) && this.f16959v == h0Var.f16959v;
    }

    @Override // lf.i0
    public final void f(int i6) {
        this.f16955r = i6;
    }

    @Override // lf.i0
    public final void g(int i6) {
        this.f16956s = i6;
    }

    @Override // com.honeyspace.sdk.source.entity.WidgetItem
    public final int getAppWidgetId() {
        return this.f16951n;
    }

    @Override // com.honeyspace.sdk.source.entity.WidgetItem
    public final String getComponent() {
        return this.f16952o;
    }

    @Override // lf.i0, com.honeyspace.sdk.source.entity.BaseItem
    public final int getId() {
        return this.f16950m;
    }

    @Override // lf.i0, com.honeyspace.sdk.source.entity.ModelItemSupplier
    public final BaseItem getItem() {
        return this.w;
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final String getLabel() {
        return this.f16960x;
    }

    @Override // com.honeyspace.sdk.source.entity.WidgetItem
    public final int getRestored() {
        return this.f16959v;
    }

    @Override // lf.i0, com.honeyspace.sdk.source.entity.SpannableItem
    public final int getSpanX() {
        return this.f16953p;
    }

    @Override // lf.i0, com.honeyspace.sdk.source.entity.SpannableItem
    public final int getSpanY() {
        return this.f16954q;
    }

    @Override // com.honeyspace.sdk.source.entity.WidgetItem
    public final UserHandle getUser() {
        return this.f16958u;
    }

    @Override // lf.i0, com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final int getWidgetId() {
        return this.f16951n;
    }

    @Override // lf.i0, com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final int getWidgetSpanX() {
        return this.f16953p;
    }

    @Override // lf.i0, com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final int getWidgetSpanY() {
        return this.f16954q;
    }

    @Override // lf.i0
    public final void h(int i6) {
        this.f16957t = i6;
    }

    public final int hashCode() {
        return Integer.hashCode(this.f16959v) + ((this.f16958u.hashCode() + i4.e.e(this.f16957t, i4.e.e(this.f16956s, i4.e.e(this.f16955r, i4.e.e(this.f16954q, i4.e.e(this.f16953p, i4.e.f(this.f16952o, i4.e.e(this.f16951n, Integer.hashCode(this.f16950m) * 31, 31), 31), 31), 31), 31), 31), 31)) * 31);
    }

    @Override // lf.i0, com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final boolean isWidgetItem() {
        return true;
    }

    @Override // lf.i0, com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final void setLabel(String str) {
        gi.k.m(str, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
        this.f16960x = str;
    }

    @Override // lf.i0, com.honeyspace.sdk.source.entity.SpannableItem
    public final void setSpanX(int i6) {
        this.f16953p = i6;
    }

    @Override // lf.i0, com.honeyspace.sdk.source.entity.SpannableItem
    public final void setSpanY(int i6) {
        this.f16954q = i6;
    }

    public final String toString() {
        int i6 = this.f16953p;
        int i10 = this.f16954q;
        int i11 = this.f16955r;
        int i12 = this.f16956s;
        int i13 = this.f16957t;
        StringBuilder sb2 = new StringBuilder("Widget(id=");
        sb2.append(this.f16950m);
        sb2.append(", appWidgetId=");
        sb2.append(this.f16951n);
        sb2.append(", component=");
        com.honeyspace.ui.common.parser.a.x(sb2, this.f16952o, ", spanX=", i6, ", spanY=");
        i4.e.u(sb2, i10, ", pageId=", i11, ", x=");
        i4.e.u(sb2, i12, ", y=", i13, ", user=");
        sb2.append(this.f16958u);
        sb2.append(", restored=");
        return com.honeyspace.ui.common.parser.a.l(sb2, this.f16959v, ")");
    }

    public h0(int i6, int i10, String str, int i11, int i12, int i13, int i14, int i15, UserHandle userHandle, int i16) {
        gi.k.m(str, "component");
        gi.k.m(userHandle, "user");
        this.f16950m = i6;
        this.f16951n = i10;
        this.f16952o = str;
        this.f16953p = i11;
        this.f16954q = i12;
        this.f16955r = i13;
        this.f16956s = i14;
        this.f16957t = i15;
        this.f16958u = userHandle;
        this.f16959v = i16;
        this.w = this;
        this.f16960x = "";
    }

    @Override // com.honeyspace.sdk.source.entity.WidgetItem
    public final boolean equals(String str, UserHandle userHandle) {
        gi.k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
        gi.k.m(userHandle, "user");
        return WidgetItem.DefaultImpls.equals(this, str, userHandle);
    }
}

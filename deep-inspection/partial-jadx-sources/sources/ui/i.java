package ui;

import com.honeyspace.sdk.source.ExternalMethodEvent;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.data.SharedDataConstants;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f24123a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f24124b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f24125c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f24126d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public String f24127e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f24128f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public String f24129g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f24130h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f24131i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public String f24132j;

    public i(int i6, int i10, int i11, int i12, String str, int i13, String str2, int i14, int i15, String str3) {
        k.m(str, ExternalMethodEvent.COMPONENT_NAME);
        k.m(str2, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
        this.f24123a = i6;
        this.f24124b = i10;
        this.f24125c = i11;
        this.f24126d = i12;
        this.f24127e = str;
        this.f24128f = i13;
        this.f24129g = str2;
        this.f24130h = i14;
        this.f24131i = i15;
        this.f24132j = str3;
    }

    public static i a(i iVar) {
        int i6 = iVar.f24123a;
        int i10 = iVar.f24124b;
        int i11 = iVar.f24125c;
        int i12 = iVar.f24126d;
        String str = iVar.f24127e;
        int i13 = iVar.f24128f;
        String str2 = iVar.f24129g;
        int i14 = iVar.f24130h;
        int i15 = iVar.f24131i;
        String str3 = iVar.f24132j;
        iVar.getClass();
        k.m(str, ExternalMethodEvent.COMPONENT_NAME);
        k.m(str2, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
        return new i(i6, i10, i11, i12, str, i13, str2, i14, i15, str3);
    }

    public final String b() {
        return this.f24127e;
    }

    public final int c() {
        return this.f24128f;
    }

    public final void d(int i6) {
        this.f24126d = i6;
    }

    public final void e(int i6) {
        this.f24128f = i6;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof i)) {
            return false;
        }
        i iVar = (i) obj;
        return this.f24123a == iVar.f24123a && this.f24124b == iVar.f24124b && this.f24125c == iVar.f24125c && this.f24126d == iVar.f24126d && k.d(this.f24127e, iVar.f24127e) && this.f24128f == iVar.f24128f && k.d(this.f24129g, iVar.f24129g) && this.f24130h == iVar.f24130h && this.f24131i == iVar.f24131i && k.d(this.f24132j, iVar.f24132j);
    }

    public final int hashCode() {
        int iE = i4.e.e(this.f24131i, i4.e.e(this.f24130h, i4.e.f(this.f24129g, i4.e.e(this.f24128f, i4.e.f(this.f24127e, i4.e.e(this.f24126d, i4.e.e(this.f24125c, i4.e.e(this.f24124b, Integer.hashCode(this.f24123a) * 31, 31), 31), 31), 31), 31), 31), 31), 31);
        String str = this.f24132j;
        return iE + (str == null ? 0 : str.hashCode());
    }

    public final String toString() {
        int i6 = this.f24123a;
        int i10 = this.f24124b;
        int i11 = this.f24126d;
        String str = this.f24127e;
        int i12 = this.f24128f;
        String str2 = this.f24129g;
        int i13 = this.f24130h;
        int i14 = this.f24131i;
        String str3 = this.f24132j;
        StringBuilder sbS = android.support.v4.media.e.s("ItemData(id=", i6, ", containerId=", i10, ", type=");
        i4.e.u(sbS, this.f24125c, ", pos=", i11, ", componentName=");
        com.honeyspace.ui.common.parser.a.x(sbS, str, ", userId=", i12, ", label=");
        com.honeyspace.ui.common.parser.a.x(sbS, str2, ", colorIndex=", i13, ", options=");
        sbS.append(i14);
        sbS.append(", intent=");
        sbS.append(str3);
        sbS.append(")");
        return sbS.toString();
    }

    public /* synthetic */ i(int i6, int i10, int i11, String str, int i12, String str2, int i13, int i14, String str3, int i15) {
        this((i15 & 1) != 0 ? 0 : i6, (i15 & 2) != 0 ? -1 : 0, i10, (i15 & 8) != 0 ? -1 : i11, (i15 & 16) != 0 ? "" : str, (i15 & 32) != 0 ? -1 : i12, (i15 & 64) != 0 ? "" : str2, (i15 & 128) != 0 ? 0 : i13, (i15 & 256) != 0 ? 0 : i14, (i15 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? null : str3);
    }
}

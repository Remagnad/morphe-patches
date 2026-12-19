package di;

import com.honeyspace.sdk.source.ExternalMethodEvent;
import com.honeyspace.transition.data.AppTransitionParams;

/* JADX INFO: loaded from: classes2.dex */
public final class h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f8895a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public String f8896b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f8897c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f8898d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public String f8899e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f8900f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public String f8901g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f8902h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public String f8903i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f8904j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f8905k;

    public h(int i6, String str, int i10, int i11, String str2, int i12, int i13, String str3, int i14, int i15, int i16) {
        i6 = (i16 & 1) != 0 ? 0 : i6;
        str = (i16 & 2) != 0 ? "" : str;
        i10 = (i16 & 4) != 0 ? 0 : i10;
        i11 = (i16 & 8) != 0 ? 0 : i11;
        str2 = (i16 & 16) != 0 ? "" : str2;
        i12 = (i16 & 32) != 0 ? 0 : i12;
        String str4 = (i16 & 64) != 0 ? "" : null;
        i13 = (i16 & 128) != 0 ? -1 : i13;
        str3 = (i16 & 256) != 0 ? "" : str3;
        i14 = (i16 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? 0 : i14;
        i15 = (i16 & 1024) != 0 ? 0 : i15;
        gi.k.m(str, "info");
        gi.k.m(str2, ExternalMethodEvent.COMPONENT_NAME);
        gi.k.m(str4, "infoArray");
        gi.k.m(str3, "intent");
        this.f8895a = i6;
        this.f8896b = str;
        this.f8897c = i10;
        this.f8898d = i11;
        this.f8899e = str2;
        this.f8900f = i12;
        this.f8901g = str4;
        this.f8902h = i13;
        this.f8903i = str3;
        this.f8904j = i14;
        this.f8905k = i15;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof h)) {
            return false;
        }
        h hVar = (h) obj;
        return this.f8895a == hVar.f8895a && gi.k.d(this.f8896b, hVar.f8896b) && this.f8897c == hVar.f8897c && this.f8898d == hVar.f8898d && gi.k.d(this.f8899e, hVar.f8899e) && this.f8900f == hVar.f8900f && gi.k.d(this.f8901g, hVar.f8901g) && this.f8902h == hVar.f8902h && gi.k.d(this.f8903i, hVar.f8903i) && this.f8904j == hVar.f8904j && this.f8905k == hVar.f8905k;
    }

    public final int hashCode() {
        return Integer.hashCode(this.f8905k) + i4.e.e(this.f8904j, i4.e.f(this.f8903i, i4.e.e(this.f8902h, i4.e.f(this.f8901g, i4.e.e(this.f8900f, i4.e.f(this.f8899e, i4.e.e(this.f8898d, i4.e.e(this.f8897c, i4.e.f(this.f8896b, Integer.hashCode(this.f8895a) * 31, 31), 31), 31), 31), 31), 31), 31), 31), 31);
    }

    public final String toString() {
        int i6 = this.f8895a;
        String str = this.f8896b;
        int i10 = this.f8897c;
        int i11 = this.f8898d;
        String str2 = this.f8899e;
        int i12 = this.f8900f;
        String str3 = this.f8901g;
        int i13 = this.f8902h;
        String str4 = this.f8903i;
        int i14 = this.f8904j;
        int i15 = this.f8905k;
        StringBuilder sbL = i4.e.l("AppsEdgeBackupValue(id=", i6, ", info=", str, ", type=");
        i4.e.u(sbL, i10, ", pos=", i11, ", componentName=");
        com.honeyspace.ui.common.parser.a.x(sbL, str2, ", userId=", i12, ", infoArray=");
        com.honeyspace.ui.common.parser.a.x(sbL, str3, ", containerId=", i13, ", intent=");
        com.honeyspace.ui.common.parser.a.x(sbL, str4, ", colorIndex=", i14, ", customColor=");
        return com.honeyspace.ui.common.parser.a.l(sbL, i15, ")");
    }
}

package u9;

import android.content.Context;
import android.net.Uri;
import com.android.systemui.shared.launcher.ViewCompat;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.transition.data.AppTransitionParams;
import java.util.ArrayList;
import java.util.List;
import kotlinx.coroutines.BuildersKt__BuildersKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;
import s9.h0;
import s9.i0;

/* JADX INFO: loaded from: classes.dex */
public final class c {
    public um.a A;
    public StateFlow B;
    public um.a C;
    public String D;
    public String E;
    public String F;
    public int G;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f23707a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f23708b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f23709c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public String f23710d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f23711e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final String f23712f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final String f23713g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f23714h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f23715i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f23716j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public StateFlow f23717k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final Uri f23718l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final StateFlow f23719m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final Uri f23720n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final int f23721o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final int f23722p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final Uri f23723q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final boolean f23724r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final b f23725s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final h0 f23726t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final int f23727u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final um.e f23728v;
    public um.a w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public um.e f23729x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public List f23730y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final ArrayList f23731z;

    public c(int i6, String str, int i10, String str2, String str3, String str4, String str5, String str6, String str7, String str8, MutableStateFlow mutableStateFlow, Uri uri, Uri uri2, int i11, int i12, Uri uri3, boolean z2, s9.i iVar, h0 h0Var, int i13, um.e eVar, int i14) {
        int i15 = (i14 & 1) != 0 ? 0 : i6;
        String str9 = (i14 & 8) != 0 ? null : str2;
        String str10 = (i14 & 16) != 0 ? null : str3;
        String str11 = (i14 & 32) != 0 ? null : str4;
        String str12 = (i14 & 64) != 0 ? null : str5;
        String str13 = (i14 & 128) != 0 ? null : str6;
        String str14 = (i14 & 256) != 0 ? null : str7;
        String str15 = (i14 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? "" : str8;
        MutableStateFlow mutableStateFlow2 = (i14 & 1024) != 0 ? null : mutableStateFlow;
        Uri uri4 = (i14 & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) != 0 ? null : uri;
        Uri uri5 = (i14 & AppTransitionParams.TransitionParams.FLAG_CROP) != 0 ? null : uri2;
        int i16 = (i14 & AppTransitionParams.TransitionParams.FLAG_WITHOUT_ICON) != 0 ? -1 : i11;
        int i17 = (i14 & AppTransitionParams.TransitionParams.FLAG_WIDGET_ANIM) != 0 ? 0 : i12;
        Uri uri6 = (i14 & AppTransitionParams.TransitionParams.FLAG_WIDGET) != 0 ? null : uri3;
        boolean z3 = (i14 & AppTransitionParams.TransitionParams.FLAG_DY) != 0 ? false : z2;
        s9.i iVar2 = (i14 & AppTransitionParams.TransitionParams.FLAG_WIDTH) != 0 ? null : iVar;
        h0 h0Var2 = (i14 & 2097152) != 0 ? null : h0Var;
        int i18 = (i14 & AppTransitionParams.TransitionParams.FLAG_WIDGET_WINDOW) != 0 ? 0 : i13;
        um.e eVar2 = (i14 & AppTransitionParams.TransitionParams.FLAG_GESTURE) != 0 ? null : eVar;
        gi.k.m(str, "informantKey");
        this.f23707a = i15;
        this.f23708b = str;
        this.f23709c = i10;
        this.f23710d = str9;
        this.f23711e = str10;
        this.f23712f = str11;
        this.f23713g = str12;
        this.f23714h = str13;
        this.f23715i = str14;
        this.f23716j = str15;
        this.f23717k = mutableStateFlow2;
        this.f23718l = uri4;
        this.f23719m = null;
        this.f23720n = uri5;
        this.f23721o = i16;
        this.f23722p = i17;
        this.f23723q = uri6;
        this.f23724r = z3;
        this.f23725s = iVar2;
        this.f23726t = h0Var2;
        this.f23727u = i18;
        this.f23728v = eVar2;
        this.f23730y = new ArrayList();
        this.f23731z = new ArrayList();
        this.D = "";
        this.G = -1;
    }

    public final String a() {
        return this.f23710d;
    }

    public final String b() {
        return this.f23711e;
    }

    public final String c() {
        return this.f23712f;
    }

    public final um.a d() {
        return this.A;
    }

    public final StateFlow e(Context context) {
        b bVar = this.f23725s;
        if (bVar == null) {
            return null;
        }
        s9.i iVar = (s9.i) bVar;
        int i6 = iVar.f22178a;
        i0 i0Var = iVar.f22179b;
        switch (i6) {
            case 0:
                StateFlow stateFlow = this.f23717k;
                if (stateFlow != null) {
                    LogTagBuildersKt.info(i0Var, "loadDrawable: reUse " + this.E + " " + stateFlow);
                    return stateFlow;
                }
                String str = this.E;
                if (str != null && this.F != null) {
                    BuildersKt__BuildersKt.runBlocking$default(null, new s9.h(this, i0Var, null), 1, null);
                    return this.f23717k;
                }
                LogTagBuildersKt.info(i0Var, "loadDrawable: invalid " + str + " " + this.F);
                return null;
            default:
                StateFlow stateFlow2 = this.f23717k;
                if (stateFlow2 != null) {
                    return stateFlow2;
                }
                Uri uri = this.f23718l;
                if (uri == null) {
                    return null;
                }
                w9.d dVar = i0Var.f22184k;
                int i10 = this.f23721o;
                Uri uri2 = this.f23723q;
                int i11 = this.f23727u;
                return w9.d.b(dVar, context, uri, i10, uri2, i11 == 0, i11 == 2, 8);
        }
    }

    public final boolean equals(Object obj) {
        c cVar = obj instanceof c ? (c) obj : null;
        return cVar != null && gi.k.d(this.f23708b, cVar.f23708b) && gi.k.d(this.f23710d, cVar.f23710d) && gi.k.d(this.f23711e, cVar.f23711e) && gi.k.d(this.f23712f, cVar.f23712f) && gi.k.d(this.f23713g, cVar.f23713g) && gi.k.d(this.f23714h, cVar.f23714h);
    }

    public final int hashCode() {
        return super.hashCode();
    }
}

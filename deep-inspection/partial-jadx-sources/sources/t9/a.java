package t9;

import android.content.Context;
import android.graphics.Bitmap;
import com.android.systemui.shared.launcher.ViewCompat;
import com.honeyspace.transition.data.AppTransitionParams;
import java.util.Iterator;
import java.util.List;
import s9.r;

/* JADX INFO: loaded from: classes.dex */
public final class a {
    public int A;
    public boolean B;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f22877a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f22878b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f22879c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final List f22880d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Bitmap f22881e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f22882f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f22883g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f22884h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f22885i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final um.c f22886j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f22887k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final um.c f22888l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final int f22889m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final int f22890n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f22891o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final int f22892p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final s9.k f22893q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final s9.k f22894r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final String f22895s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final long f22896t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final String f22897u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public um.a f22898v;
    public final String w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public int f22899x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public int f22900y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final int f22901z;

    /* JADX WARN: Code duplicated, block: B:85:0x0138  */
    public a(String str, String str2, String str3, List list, Bitmap bitmap, int i6, int i10, int i11, String str4, um.c cVar, String str5, r rVar, int i12, int i13, int i14, int i15, s9.k kVar, s9.k kVar2, String str6, int i16) {
        int i17;
        int i18;
        String str7 = (i16 & 4) != 0 ? "" : str3;
        Bitmap bitmap2 = (i16 & 16) != 0 ? null : bitmap;
        int i19 = (i16 & 32) != 0 ? 1 : i6;
        int i20 = (i16 & 64) != 0 ? -1 : i10;
        int i21 = (i16 & 128) != 0 ? 0 : i11;
        String str8 = (i16 & 256) == 0 ? str4 : "";
        um.c cVar2 = (i16 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? null : cVar;
        String str9 = (i16 & 1024) != 0 ? null : str5;
        r rVar2 = (i16 & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) != 0 ? null : rVar;
        int i22 = (i16 & AppTransitionParams.TransitionParams.FLAG_SCALE) != 0 ? 1 : i12;
        int i23 = (i16 & AppTransitionParams.TransitionParams.FLAG_CROP) != 0 ? 1 : i13;
        int i24 = (i16 & AppTransitionParams.TransitionParams.FLAG_WITHOUT_ICON) != 0 ? 3 : i14;
        int i25 = (i16 & AppTransitionParams.TransitionParams.FLAG_WIDGET_ANIM) != 0 ? -1 : i15;
        s9.k kVar3 = (i16 & AppTransitionParams.TransitionParams.FLAG_WIDGET) != 0 ? null : kVar;
        s9.k kVar4 = (i16 & AppTransitionParams.TransitionParams.FLAG_WIDGET_BACKGROUND) != 0 ? null : kVar2;
        gi.k.m(str, "informantKey");
        gi.k.m(str2, "keyword");
        gi.k.m(str7, "title");
        gi.k.m(list, "cardItemList");
        gi.k.m(str8, "headerActionTitle");
        gi.k.m(str6, "distinctKey");
        this.f22877a = str;
        this.f22878b = str2;
        this.f22879c = str7;
        this.f22880d = list;
        this.f22881e = bitmap2;
        this.f22882f = i19;
        this.f22883g = i20;
        this.f22884h = i21;
        this.f22885i = str8;
        this.f22886j = cVar2;
        this.f22887k = str9;
        this.f22888l = rVar2;
        this.f22889m = i22;
        this.f22890n = i23;
        this.f22891o = i24;
        this.f22892p = i25;
        s9.k kVar5 = kVar3;
        this.f22893q = kVar5;
        s9.k kVar6 = kVar4;
        this.f22894r = kVar6;
        this.f22895s = str6;
        this.f22896t = System.currentTimeMillis();
        this.f22897u = "Card";
        this.w = "isExpand";
        this.f22899x = b(this.f22891o);
        int size = list.size();
        int i26 = this.f22899x;
        this.f22900y = size > i26 ? i26 : size;
        int size2 = list.size();
        this.f22901z = size2;
        if (i21 == 1) {
            i17 = 4;
        } else if (i21 == 2) {
            i17 = i23;
        } else {
            if (str7.length() > 0) {
                i17 = i23;
            } else {
                if (size2 > this.f22899x) {
                    i17 = i23;
                } else {
                    i17 = list.size() <= this.f22882f ? 2 : 3;
                }
            }
        }
        this.f22890n = i17;
        if (kVar5 != null) {
            Context context = kVar5.f22207b.f22180e;
            gi.k.m(context, "context");
            boolean z2 = context.getSharedPreferences("pref_default", 0).getBoolean("expand_suggestion_apps", false) && gi.k.d(kVar5.f22206a.f4268a, "SUGGESTED_APPS");
            this.B = z2;
            this.f22900y = z2 ? size2 : this.f22899x;
        }
        if (kVar6 != null) {
            if (gi.k.d(kVar6.f22206a.f4268a, "HOT_WORDS")) {
                Context context2 = kVar6.f22207b.f22180e;
                gi.k.m(context2, "context");
                i18 = context2.getSharedPreferences("pref_default", 0).getInt("refresh_hot_words", 0);
            } else {
                i18 = 0;
            }
            this.A = i18;
        }
    }

    public final int a() {
        return this.f22884h;
    }

    public final int b(int i6) {
        Iterator it = this.f22880d.iterator();
        int i10 = 0;
        int i11 = 0;
        while (it.hasNext()) {
            i10++;
            if (((u9.c) it.next()).f23707a != 2) {
                i11++;
            }
            if (i11 >= i6) {
                break;
            }
        }
        return i10;
    }

    public final um.c c() {
        return this.f22886j;
    }

    public final Bitmap d() {
        return this.f22881e;
    }

    public final int e() {
        return this.f22882f;
    }

    public final List f() {
        return this.f22880d.subList(this.A, this.f22900y);
    }

    public final List g() {
        List list = this.f22880d;
        if (list.size() < this.A || list.size() - this.A < 6) {
            this.A = 0;
        }
        return list.subList(this.A, list.size());
    }
}

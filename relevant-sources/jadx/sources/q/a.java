package q;

import android.R;
import android.content.res.Resources;
import android.graphics.drawable.Drawable;
import android.os.Looper;
import com.honeyspace.common.utils.IconBaseInfo;
import java.text.Collator;
import java.util.Locale;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public final class a extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f20437e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final a f20419h = new a(3);

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final a f20420i = new a(4);

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final a f20421j = new a(5);

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final a f20422k = new a(6);

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final a f20423l = new a(7);

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final a f20424m = new a(8);

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final a f20425n = new a(9);

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final a f20426o = new a(10);

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final a f20427p = new a(11);

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static final a f20428q = new a(12);

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public static final a f20429r = new a(13);

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public static final a f20430s = new a(14);

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public static final a f20431t = new a(15);

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public static final a f20432u = new a(16);

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public static final a f20433v = new a(17);
    public static final a w = new a(18);

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public static final a f20434x = new a(19);

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public static final a f20435y = new a(20);

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public static final a f20436z = new a(21);
    public static final a A = new a(22);
    public static final a B = new a(23);
    public static final a C = new a(24);
    public static final a D = new a(25);
    public static final a E = new a(26);
    public static final a F = new a(27);
    public static final a G = new a(28);
    public static final a H = new a(29);

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ a(int i6) {
        super(0);
        this.f20437e = i6;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        x4.j jVar;
        x4.j jVar2;
        n nVar = n.f17980a;
        int i6 = this.f20437e;
        boolean z2 = true;
        char c3 = 1;
        switch (i6) {
            case 0:
                return Looper.getMainLooper() != null ? d.f20443e : i.f20446e;
            case 1:
            case 2:
                return null;
            case 3:
                androidx.compose.ui.platform.f.a("LocalConfiguration");
                throw null;
            case 4:
                androidx.compose.ui.platform.f.a("LocalContext");
                throw null;
            case 5:
                androidx.compose.ui.platform.f.a("LocalLifecycleOwner");
                throw null;
            case 6:
                androidx.compose.ui.platform.f.a("LocalSavedStateRegistryOwner");
                throw null;
            case 7:
                androidx.compose.ui.platform.f.a("LocalView");
                throw null;
            case 8:
            case 9:
                return null;
            case 10:
                androidx.compose.ui.platform.i.a("LocalAutofillTree");
                throw null;
            case 11:
                androidx.compose.ui.platform.i.a("LocalClipboardManager");
                throw null;
            case 12:
                androidx.compose.ui.platform.i.a("LocalDensity");
                throw null;
            case 13:
                androidx.compose.ui.platform.i.a("LocalFocusManager");
                throw null;
            case 14:
                androidx.compose.ui.platform.i.a("LocalFontLoader");
                throw null;
            case 15:
                androidx.compose.ui.platform.i.a("LocalHapticFeedback");
                throw null;
            case 16:
                androidx.compose.ui.platform.i.a("LocalLayoutDirection");
                throw null;
            case 17:
                return null;
            case 18:
                androidx.compose.ui.platform.i.a("LocalTextToolbar");
                throw null;
            case 19:
                androidx.compose.ui.platform.i.a("LocalUriHandler");
                throw null;
            case 20:
                androidx.compose.ui.platform.i.a("LocalViewConfiguration");
                throw null;
            case 21:
                androidx.compose.ui.platform.i.a("LocalWindowInfo");
                throw null;
            case 22:
                return new m2.e();
            case 23:
                switch (i6) {
                    case 23:
                        if (x4.j.f25162l == null) {
                            x4.j.f25162l = new x4.j();
                        }
                        jVar = x4.j.f25162l;
                        if (jVar == null) {
                            gi.k.Z("instance");
                            throw null;
                        }
                        return jVar;
                    default:
                        if (x4.j.f25162l == null) {
                            x4.j.f25162l = new x4.j();
                        }
                        jVar = x4.j.f25162l;
                        if (jVar == null) {
                            gi.k.Z("instance");
                            throw null;
                        }
                        return jVar;
                }
            case 24:
                switch (i6) {
                    case 23:
                        if (x4.j.f25162l == null) {
                            x4.j.f25162l = new x4.j();
                        }
                        jVar2 = x4.j.f25162l;
                        if (jVar2 == null) {
                            gi.k.Z("instance");
                            throw null;
                        }
                        return jVar2;
                    default:
                        if (x4.j.f25162l == null) {
                            x4.j.f25162l = new x4.j();
                        }
                        jVar2 = x4.j.f25162l;
                        if (jVar2 == null) {
                            gi.k.Z("instance");
                            throw null;
                        }
                        return jVar2;
                }
            case 25:
                Locale[] availableLocales = Collator.getAvailableLocales();
                gi.k.l(availableLocales, "getAvailableLocales()");
                for (Locale locale : availableLocales) {
                    if (Locale.CHINESE.equals(locale)) {
                        return new d8.b(z2);
                    }
                }
                z2 = false;
                return new d8.b(z2);
            case 26:
                return new d8.d(new e8.b(c3 == true ? 1 : 0));
            case 27:
                Drawable drawableForDensity = Resources.getSystem().getDrawableForDensity(R.drawable.sym_def_app_icon, 480, null);
                if (drawableForDensity == null) {
                    return null;
                }
                IconBaseInfo iconBaseInfo = IconBaseInfo.INSTANCE;
                return k9.a.v0(drawableForDensity, iconBaseInfo.getRequiredIconSize(), iconBaseInfo.getRequiredIconSize(), 4);
            default:
                return nVar;
        }
    }
}

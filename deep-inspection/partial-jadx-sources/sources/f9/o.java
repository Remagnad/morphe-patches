package f9;

import android.content.Context;
import android.content.res.Configuration;
import android.net.Uri;
import android.util.Log;
import com.honeyspace.common.Rune;

/* JADX INFO: loaded from: classes.dex */
public abstract class o {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final mm.j f10662a = gi.k.G(n.f10651h);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final mm.j f10663b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final mm.j f10664c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static Boolean f10665d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final Uri f10666e;

    static {
        gi.k.G(n.f10653j);
        gi.k.G(n.f10652i);
        f10663b = gi.k.G(n.f10655l);
        f10664c = gi.k.G(n.f10654k);
        f10666e = Uri.parse("content://com.samsung.android.scs.ai.search/v1");
    }

    public static boolean a() {
        return ((Boolean) f10662a.getValue()).booleanValue();
    }

    public static boolean b(Configuration configuration) {
        Rune.Companion companion = Rune.Companion;
        if (companion.getSUPPORT_TABLET_TYPE()) {
            return false;
        }
        if (companion.getSUPPORT_FOLDABLE_COVER_HOME() && configuration.semDisplayDeviceType == 0) {
            return false;
        }
        return !(configuration.semDesktopModeEnabled == 1);
    }

    public static boolean c() {
        return ((Boolean) f10663b.getValue()).booleanValue();
    }

    public static boolean d(Context context) {
        gi.k.m(context, "context");
        if (f10665d == null) {
            long jA = en.d.a();
            String authority = f10666e.getAuthority();
            if (authority != null) {
                f10665d = Boolean.valueOf(context.getPackageManager().resolveContentProvider(authority, 128) != null);
            }
            Log.d("DeviceFeature", "Lucene took ".concat(en.a.f(en.e.a(jA))));
        }
        Log.d("DeviceFeature", "supportBixbySearch: " + f10665d);
        Boolean bool = f10665d;
        if (bool != null) {
            return bool.booleanValue();
        }
        return false;
    }
}

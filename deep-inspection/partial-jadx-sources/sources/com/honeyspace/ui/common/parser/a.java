package com.honeyspace.ui.common.parser;

import android.content.Context;
import android.content.res.Resources;
import android.util.Pair;
import androidx.appcompat.widget.b3;
import com.samsung.android.rubin.sdk.common.RunestoneVersion;
import com.samsung.android.rubin.sdk.common.servicelocator.InjectorKt;
import com.samsung.android.rubin.sdk.common.servicelocator.RunestoneSdkSL;
import com.samsung.android.rubin.sdk.module.generalpreference.GeneralPreferenceResultCode;
import com.sec.android.app.launcher.R;
import dagger.internal.DoubleCheck;
import g0.e;
import gi.k;
import gl.j;
import gl.q;
import gl.s;
import gl.t;
import j1.d;
import java.util.HashMap;
import java.util.List;
import javax.inject.Provider;

/* JADX INFO: loaded from: classes2.dex */
public abstract /* synthetic */ class a {
    public static /* synthetic */ String A(int i6) {
        if (i6 == 1) {
            return "MERGE";
        }
        if (i6 == 2) {
            return "ADD";
        }
        if (i6 == 3) {
            return "SUBTRACT";
        }
        if (i6 == 4) {
            return "INTERSECT";
        }
        return i6 == 5 ? "EXCLUDE_INTERSECTIONS" : "null";
    }

    public static int[] _values() {
        return b3.i(8);
    }

    public static /* synthetic */ int a(int i6) {
        if (i6 == 1) {
            return R.drawable.folder_color_white;
        }
        if (i6 == 2) {
            return R.drawable.folder_color_orange;
        }
        if (i6 == 3) {
            return R.drawable.folder_color_yellow;
        }
        if (i6 == 4) {
            return R.drawable.folder_color_green;
        }
        if (i6 == 5) {
            return R.drawable.folder_color_blue;
        }
        throw null;
    }

    public static /* synthetic */ int b(int i6) {
        if (i6 == 1) {
            return 1;
        }
        if (i6 == 2) {
            return 2;
        }
        throw null;
    }

    public static float c(float f10, float f11, float f12, float f13) {
        return ((f10 - f11) * f12) + f13;
    }

    public static int d(List list, int i6, int i10) {
        return (list.hashCode() + i6) * i10;
    }

    public static Resources e(Context context, String str, String str2) {
        k.m(context, str);
        Resources resources = context.getResources();
        k.l(resources, str2);
        return resources;
    }

    public static Character f(Boolean bool, Boolean bool2, hk.k kVar, Character ch2, char c3) {
        kVar.put(ch2, new Pair(bool, bool2));
        return Character.valueOf(c3);
    }

    public static Object g(LegacyDbMigrator.AppsTray appsTray, List list, String str) {
        Object obj = list.get(appsTray.ordinal());
        k.k(obj, str);
        return obj;
    }

    public static Object h(LegacyDbMigrator.Favorites favorites, List list, String str) {
        Object obj = list.get(favorites.ordinal());
        k.k(obj, str);
        return obj;
    }

    public static String i(Context context) {
        return new RunestoneVersion(context).getAppVersion();
    }

    public static String j(String str, String str2) {
        return str + str2;
    }

    public static String k(String str, String str2, String str3) {
        return str + str2 + str3;
    }

    public static String l(StringBuilder sb2, int i6, String str) {
        sb2.append(i6);
        sb2.append(str);
        return sb2.toString();
    }

    public static String m(StringBuilder sb2, String str, String str2) {
        sb2.append(str);
        sb2.append(str2);
        return sb2.toString();
    }

    public static String n(StringBuilder sb2, boolean z2, String str) {
        sb2.append(z2);
        sb2.append(str);
        return sb2.toString();
    }

    public static StringBuilder o(String str) {
        StringBuilder sb2 = new StringBuilder();
        sb2.append(str);
        return sb2;
    }

    public static StringBuilder p(String str, d dVar, String str2, Object obj, String str3) {
        StringBuilder sb2 = new StringBuilder(str);
        sb2.append(dVar);
        sb2.append(str2);
        sb2.append(obj);
        sb2.append(str3);
        return sb2;
    }

    public static StringBuilder q(String str, String str2) {
        StringBuilder sb2 = new StringBuilder();
        sb2.append(str);
        sb2.append(str2);
        return sb2;
    }

    public static Provider r(t tVar, int i6) {
        return DoubleCheck.provider(new s(tVar, i6));
    }

    public static Provider s(t tVar, q qVar, int i6, int i10) {
        return DoubleCheck.provider(new j(tVar, qVar, i6, i10));
    }

    public static um.a t(GeneralPreferenceResultCode.Companion companion, String str) {
        InjectorKt.e(companion.getLogger(), str);
        return companion.getLogger();
    }

    public static /* synthetic */ void u(int i6, String str) {
        if (i6 != 0) {
            return;
        }
        NullPointerException nullPointerException = new NullPointerException(k.u(str));
        k.N(k.class.getName(), nullPointerException);
        throw nullPointerException;
    }

    public static void v(Context context, String str, Class cls, Context context2) {
        HashMap map = RunestoneSdkSL.moduleMap;
        k.k(context, str);
        map.put(cls, context2);
    }

    public static /* synthetic */ void w(e eVar) {
        if (eVar != null) {
            throw new ClassCastException();
        }
    }

    public static void x(StringBuilder sb2, String str, String str2, int i6, String str3) {
        sb2.append(str);
        sb2.append(str2);
        sb2.append(i6);
        sb2.append(str3);
    }

    public static /* synthetic */ String y(int i6) {
        if (i6 == 1) {
            return "UNKNOWN_ERR";
        }
        if (i6 == 2) {
            return "BAD_REQUEST_ERR";
        }
        if (i6 == 3) {
            return "UNAUTHORIZED_ERR";
        }
        if (i6 == 4) {
            return "NOT_SUPPORTED_ERROR";
        }
        if (i6 == 5) {
            return "NO_INTERNET_PERMISSION_ERR";
        }
        if (i6 == 6) {
            return "BRANCH_NO_CONNECTIVITY_ERR";
        }
        if (i6 == 7) {
            return "INTERNAL_SERVER_ERR";
        }
        if (i6 == 8) {
            return "REQUEST_TIMED_OUT_ERR";
        }
        if (i6 == 9) {
            return "REQUEST_CANCELED";
        }
        if (i6 == 10) {
            return "SERVICE_DISABLED_ERR";
        }
        if (i6 == 11) {
            return "ROUTING_ERR_UNABLE_TO_OPEN_APP";
        }
        if (i6 == 12) {
            return "ROUTING_ERR_UNABLE_TO_OPEN_WEB_URL";
        }
        if (i6 == 13) {
            return "ROUTING_ERR_UNABLE_TO_OPEN_PS";
        }
        return i6 == 14 ? "ROUTING_ERR_UNABLE_TO_COMPLETE_ACTION" : "null";
    }

    public static /* synthetic */ String z(int i6) {
        if (i6 == 1) {
            return "UNKNOWN";
        }
        if (i6 == 2) {
            return "HORIZONTAL_DIMENSION";
        }
        if (i6 == 3) {
            return "VERTICAL_DIMENSION";
        }
        if (i6 == 4) {
            return "LEFT";
        }
        if (i6 == 5) {
            return "RIGHT";
        }
        if (i6 == 6) {
            return "TOP";
        }
        if (i6 == 7) {
            return "BOTTOM";
        }
        return i6 == 8 ? "BASELINE" : "null";
    }
}

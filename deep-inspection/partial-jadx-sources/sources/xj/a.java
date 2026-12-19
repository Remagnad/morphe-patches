package xj;

import android.util.Log;
import com.honeyspace.common.utils.OverlayAppsHelper;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.samsung.android.lib.episode.EternalContract;
import k9.c;
import kotlinx.coroutines.DebugKt;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final boolean f25715a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final boolean f25716b;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final boolean f25719e;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final boolean f25721g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final boolean f25722h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final boolean f25723i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final boolean f25724j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final boolean f25725k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final boolean f25726l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final boolean f25727m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final boolean f25728n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final boolean f25729o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final boolean f25730p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static final boolean f25731q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public static final float f25732r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public static final boolean f25733s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public static final boolean f25734t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public static final boolean f25735u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public static final boolean f25736v;
    public static final boolean w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public static final boolean f25737x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public static final boolean f25738y;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final boolean f25717c = "US".equals(b.b());

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final boolean f25718d = hi.a.r("SEC_FLOATING_FEATURE_COMMON_SUPPORT_DISABLED_MENU_K05");

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final boolean f25720f = hi.a.r("SEC_FLOATING_FEATURE_SYSTEMUI_SUPPORT_BRIEF_NOTIFICATION");

    static {
        boolean zR = hi.a.r("SEC_FLOATING_FEATURE_FRAMEWORK_SUPPORT_FOLDABLE_TYPE_FLIP");
        f25730p = zR;
        f25736v = hi.a.r("SEC_FLOATING_FEATURE_AUDIO_SUPPORT_DC_MOTOR_HAPTIC_FEEDBACK");
        f25716b = "CHINA".equalsIgnoreCase(b.a());
        "USA".equalsIgnoreCase(b.a());
        String strV = hi.a.V("SEC_FLOATING_FEATURE_COMMON_CONFIG_EDGE");
        f25719e = strV != null && strV.contains("phonecolor");
        String strV2 = hi.a.V("SEC_FLOATING_FEATURE_COMMON_CONFIG_EDGE");
        f25722h = strV2 == null || !strV2.isEmpty();
        String strV3 = hi.a.V("SEC_FLOATING_FEATURE_COMMON_CONFIG_EDGE");
        f25725k = strV3 != null && strV3.contains("WINNER");
        String strV4 = hi.a.V("SEC_FLOATING_FEATURE_COMMON_CONFIG_EDGE");
        f25726l = strV4 != null && strV4.contains("TOP");
        String strV5 = hi.a.V("SEC_FLOATING_FEATURE_COMMON_CONFIG_EDGE");
        f25727m = strV5 != null && strV5.contains("q2");
        boolean zR2 = hi.a.r("SEC_FLOATING_FEATURE_FRAMEWORK_SUPPORT_FOLDABLE_TYPE_FOLD");
        f25729o = zR2;
        String strN = hi.a.n("ro.build.characteristics");
        boolean z2 = strN != null && strN.contains(EternalContract.DEVICE_TYPE_TABLET);
        f25735u = z2;
        f25724j = z2 || zR2;
        String strN2 = hi.a.n("ro.product.vendor.device");
        boolean zContains = strN2 != null ? strN2.toLowerCase().contains("bloom") : false;
        f25728n = zContains;
        f25731q = zR && !zContains;
        String strV6 = hi.a.V("SEC_FLOATING_FEATURE_COMMON_CONFIG_EDGE");
        String strN3 = hi.a.n("ro.build.characteristics");
        float f10 = strN3 != null && strN3.contains(EternalContract.DEVICE_TYPE_TABLET) ? 1.064f : 1.0f;
        if (strV6 != null && strV6.contains("devicescale")) {
            for (String str : strV6.split(",")) {
                if (str.contains("devicescale")) {
                    String[] strArrSplit = str.split(PairAppsItem.DELIMITER_USER_ID);
                    if (strArrSplit.length < 2) {
                        break;
                    }
                    try {
                        f10 = Float.parseFloat(strArrSplit[1]);
                        break;
                    } catch (NumberFormatException e3) {
                        Log.e("Edge.Feature", e3.toString());
                        break;
                    }
                }
            }
        }
        f25732r = f10;
        String strV7 = hi.a.V("SEC_FLOATING_FEATURE_COMMON_CONFIG_EDGE");
        String strV8 = hi.a.V("SEC_FLOATING_FEATURE_COMMON_CONFIG_SEP_CATEGORY");
        f25733s = (strV7 != null && strV7.contains(DebugKt.DEBUG_PROPERTY_VALUE_OFF)) || (strV8 != null && strV8.contains("sep_lite"));
        boolean zR3 = hi.a.r("SEC_FLOATING_FEATURE_GRAPHICS_SUPPORT_3D_SURFACE_TRANSITION_FLAG");
        f25721g = zR3;
        f25734t = !zR3 && hi.a.r("SEC_FLOATING_FEATURE_GRAPHICS_SUPPORT_CAPTURED_BLUR");
        String strV9 = hi.a.V("SEC_FLOATING_FEATURE_COMMON_CONFIG_EDGE");
        f25723i = (strV9 != null && strV9.contains("landscape")) || f25724j;
        String strV10 = hi.a.V("SEC_FLOATING_FEATURE_COMMON_CONFIG_EDGE");
        f25715a = (strV10 != null && strV10.contains(OverlayAppsHelper.DATA_SEARCH)) && !f25724j;
        String strV11 = hi.a.V("SEC_FLOATING_FEATURE_COMMON_CONFIG_EDGE");
        w = strV11 != null && strV11.contains("avoidNotch");
        f25737x = hi.a.P0();
        dk.a aVarR = c.R();
        if (aVarR.f9090e == -1) {
            aVarR.f9090e = aVarR.getIntStaticValue("SEC_CUJ_EDGE_OPEN_PANEL", -1);
        }
        f25738y = aVarR.f9090e != -1;
    }

    public static boolean a() {
        String strV = hi.a.V("SEC_FLOATING_FEATURE_COMMON_CONFIG_EDGE");
        return strV != null && strV.contains("handler_long_press_off");
    }
}

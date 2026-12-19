package ki;

import com.honeyspace.ui.common.ModelFeature;
import dn.n;
import gi.k;
import java.util.Locale;

/* JADX INFO: loaded from: classes2.dex */
public abstract class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final boolean f16552a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final boolean f16553b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final boolean f16554c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final boolean f16555d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final boolean f16556e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final boolean f16557f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final boolean f16558g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final boolean f16559h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final boolean f16560i;

    static {
        ModelFeature.Companion companion = ModelFeature.Companion;
        boolean zIsTabletModel = companion.isTabletModel();
        hi.a.q("SEC_FLOATING_FEATURE_FRAMEWORK_SUPPORT_FOLDABLE_TYPE_FOLD");
        String lowerCase = hi.a.m().toLowerCase(Locale.ROOT);
        k.l(lowerCase, "this as java.lang.String).toLowerCase(Locale.ROOT)");
        boolean z2 = false;
        f16552a = n.h0(lowerCase, "bloom", false);
        f16553b = companion.isFoldModel() || companion.isTabletModel();
        f16554c = zIsTabletModel;
        f16555d = hi.a.q("SEC_FLOATING_FEATURE_SETTINGS_SUPPORT_S_PEN_HOVERING_N_DETACHMENT");
        f16556e = hi.a.N() > 140000;
        f16557f = hi.a.F() % 10 == 3;
        boolean zQ = hi.a.q("SEC_FLOATING_FEATURE_GRAPHICS_SUPPORT_3D_SURFACE_TRANSITION_FLAG");
        f16558g = zQ;
        if (!zQ && hi.a.q("SEC_FLOATING_FEATURE_GRAPHICS_SUPPORT_CAPTURED_BLUR")) {
            z2 = true;
        }
        f16559h = z2;
        f16560i = zIsTabletModel;
    }
}

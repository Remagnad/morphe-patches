package hk;

import android.content.Context;
import android.provider.Settings;
import android.util.Log;

/* JADX INFO: loaded from: classes2.dex */
public final class i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final boolean f13886a = hi.a.P0();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static i f13887b = null;

    public i(Context context) {
        if (!k9.c.c0(context).getBoolean("edge_handle_setting_value", false)) {
            wk.a.d(context).i();
            k9.c.G0(context, true);
            a(context);
            k9.c.K0(context, 70);
            return;
        }
        float f10 = Settings.Secure.getFloat(context.getContentResolver(), "edge_handle_size_percent", -1.0f);
        float f11 = Settings.System.getFloat(context.getContentResolver(), "edge_handler_position_percent", -1.0f);
        float f12 = Settings.Secure.getInt(context.getContentResolver(), "edge_handle_transparency", -1);
        if (f10 < 0.0f) {
            q.f13906a.execute(new t2.e(context, 2));
            k9.c.J0(context, k9.c.I(context));
        }
        if (f11 < 0.0f) {
            k9.c.I0(context, k9.c.J(context));
        }
        if (f12 < 0.0f) {
            k9.c.K0(context, 70);
        }
        b(context);
    }

    public static void a(final Context context) {
        final float fN;
        float fJ;
        final int i6 = Settings.Global.getInt(context.getContentResolver(), "edge_handle_size", 1);
        if (i6 != 0) {
            fN = i6 != 2 ? k9.c.I(context) : k9.c.K(context);
        } else {
            fN = k9.c.N(context);
        }
        q.f13906a.execute(new Runnable() { // from class: hk.g
            @Override // java.lang.Runnable
            public final void run() {
                oc.a aVarR = oc.a.r();
                String str = "initHandlerSetting size : " + i6 + ", handlerSizeInPercent : " + fN;
                aVarR.getClass();
                oc.a.D(context, "Edge.CocktailSettingHelper", str);
            }
        });
        k9.c.J0(context, fN);
        b(context);
        int i10 = Settings.System.getInt(context.getContentResolver(), "edge_handler_position", 1);
        if (i10 == 1) {
            fJ = k9.c.J(context);
        } else {
            float f10 = (100.0f - fN) / 5.0f;
            Log.i("Edge.CocktailSettingHelper", "unitLength(%)=" + f10);
            fJ = (((float) i10) * f10) + (fN / 2.0f);
        }
        k9.c.I0(context, fJ);
        if (f13886a) {
            Log.i("Edge.CocktailSettingHelper", "initSettingValues handleSize(%)=" + fN + " oldPositionIndex=" + i10 + " handlePosition(%)=" + fJ);
        }
    }

    public static void b(final Context context) {
        final float fM = k9.c.M(context);
        final float fN = k9.c.N(context);
        final float fK = k9.c.K(context);
        q.f13906a.execute(new Runnable() { // from class: hk.h
            @Override // java.lang.Runnable
            public final void run() {
                oc.a aVarR = oc.a.r();
                String str = "modifyHandlerSize curHandleSize : " + fM + ", smallestHandleSize : " + fN + ", largestHandleSize : " + fK;
                aVarR.getClass();
                oc.a.D(context, "Edge.CocktailSettingHelper", str);
            }
        });
        if (fM < fN) {
            k9.c.J0(context, fN);
        } else if (fM > fK) {
            k9.c.J0(context, fK);
        }
    }
}

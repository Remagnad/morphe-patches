package com.samsung.app.honeyspace.edge.settings;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;
import android.util.Log;
import com.samsung.app.honeyspace.edge.CocktailBarService;
import hk.t;
import ie.c0;
import k9.c;
import xj.a;

/* JADX INFO: loaded from: classes2.dex */
public final class RetailResetReceiver extends BroadcastReceiver {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final /* synthetic */ int f8082a = 0;

    @Override // android.content.BroadcastReceiver
    public final void onReceive(Context context, Intent intent) {
        if (a.f25722h && "com.samsung.sea.rm.DEMO_RESET_STARTED".equals(intent.getAction()) && zn.a.M(context)) {
            Log.i("Edge.RetailResetReceiver", "onReceive : RETAIL_MODE_RESET");
            oc.a.r().getClass();
            oc.a.C(context, "Edge.RetailResetReceiver", "stopService : RetailResetReceiver");
            Intent intent2 = new Intent(context, (Class<?>) CocktailBarService.class);
            context.stopService(intent2);
            wk.a.d(context).i();
            Settings.System.putFloat(context.getContentResolver(), "edge_handler_position_percent", c.J(context));
            Settings.Secure.putFloat(context.getContentResolver(), "edge_handle_size_percent", c.I(context));
            Settings.Secure.putInt(context.getContentResolver(), "edge_handle_transparency", 70);
            Settings.System.putInt(context.getContentResolver(), "active_edge_area", 1);
            if (a.f25719e) {
                t.e(context, 12, 0);
            }
            c.L0(context, true);
            c.H0(context, !a.a());
            c.M0(context, a.f25729o ? 1 : 0);
            zn.a.a0(context, 1);
            new Handler(Looper.getMainLooper()).post(new c0(11, context, intent2));
            SharedPreferences.Editor editorEdit = context.getSharedPreferences("security_panel_shared_prefs", 0).edit();
            editorEdit.clear();
            editorEdit.apply();
        }
    }
}

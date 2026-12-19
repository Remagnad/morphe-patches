package com.samsung.app.honeyspace.edge.settings;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.provider.Settings;
import android.util.Log;
import hk.t;
import k9.c;
import xj.a;

/* JADX INFO: loaded from: classes2.dex */
public final class ResetReceiver extends BroadcastReceiver {
    @Override // android.content.BroadcastReceiver
    public final void onReceive(Context context, Intent intent) {
        if (a.f25722h && "com.samsung.intent.action.SETTINGS_SOFT_RESET".equals(intent.getAction())) {
            Log.i("Edge.ResetReceiver", "onReceive : SOFT_RESET");
            zn.a.b0(context, null);
            Settings.Secure.getInt(context.getContentResolver(), "edge_enable", -1);
            zn.a.a0(context, !a.f25733s ? 1 : 0);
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
            SharedPreferences.Editor editorEdit = context.getSharedPreferences("security_panel_shared_prefs", 0).edit();
            editorEdit.clear();
            editorEdit.apply();
        }
    }
}

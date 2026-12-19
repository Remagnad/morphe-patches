package qj;

import android.content.Context;
import android.content.Intent;
import android.util.Log;
import com.samsung.app.honeyspace.edge.cocktailsettings.HandleSettings;
import com.samsung.app.honeyspace.edge.common.logging.SALoggingId;
import hk.r;
import hk.s;
import hk.t;

/* JADX INFO: loaded from: classes2.dex */
public final class e implements zj.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ HandleSettings f20945a;

    public e(HandleSettings handleSettings) {
        this.f20945a = handleSettings;
    }

    public final int a(Context context, int i6) {
        if (i6 > 0 && i6 <= t.d()) {
            return ((s) t.f13911a.get(i6 - 1)).f13908a;
        }
        Log.e("Edge.SettingProviderUtils", "Wrong default color index");
        int i10 = ((s) t.f13911a.get(11 >= t.d() ? 0 : 11)).f13908a;
        uh.a.Z(context, 12, i10);
        return i10;
    }

    public final int b(int i6) {
        if (i6 <= 0) {
            r rVar = t.f13911a;
        } else if (i6 <= t.d()) {
            return ((s) t.f13911a.get(i6 - 1)).f13909b;
        }
        Log.e("Edge.HandleColorUtils", "Wrong default color index");
        return ((s) t.f13911a.get(11 >= t.d() ? 0 : 11)).f13909b;
    }

    public final void c(int i6, boolean z2) {
        HandleSettings handleSettings = this.f20945a;
        handleSettings.f7896r = i6;
        handleSettings.f7885e.setHandleColor(i6);
        handleSettings.f7887i.setHandleColor(i6);
        if (z2) {
            Intent intent = new Intent("edge_handler_color");
            intent.putExtra("extra_edge_handler_color", i6);
            intent.setPackage(handleSettings.getBaseContext().getPackageName());
            handleSettings.sendBroadcast(intent);
            gi.k.P(handleSettings.getBaseContext(), SALoggingId.EdgeHandleSettings.SCREEN_ID, SALoggingId.EdgeHandleSettings.COLOR, uh.a.s(handleSettings.getApplicationContext()));
        }
    }
}

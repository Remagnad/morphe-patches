package qj;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.util.Log;
import com.samsung.app.honeyspace.edge.cocktailsettings.UninstallPanels;
import com.samsung.app.honeyspace.edge.common.logging.SALoggingId;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes2.dex */
public final class m extends BroadcastReceiver {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ UninstallPanels f20958a;

    public m(UninstallPanels uninstallPanels) {
        this.f20958a = uninstallPanels;
    }

    @Override // android.content.BroadcastReceiver
    public final void onReceive(Context context, Intent intent) {
        if (intent.getAction().equals("com.samsung.android.app.cocktailbarservice.action.COCKTAIL_BAR_COCKTAIL_UNINSTALLED")) {
            Log.i("Edge.UninstallPanels", "Received message : ACTION_COCKTAIL_BAR_COCKTAIL_UNINSTALLED");
            UninstallPanels uninstallPanels = this.f20958a;
            gi.k.O(uninstallPanels.getBaseContext(), SALoggingId.EdgePanelsUninstall.SCREEN_ID, SALoggingId.EdgePanelsUninstall.OK);
            ArrayList arrayListH = uninstallPanels.h();
            tj.f fVar = uninstallPanels.f7920e;
            if (fVar != null && uninstallPanels.f7921h != null) {
                fVar.f23255h.clear();
                uninstallPanels.f7921h.removeAllViewsInLayout();
                tj.f fVar2 = uninstallPanels.f7920e;
                fVar2.f23255h = arrayListH;
                fVar2.notifyDataSetChanged();
            }
            tj.f fVar3 = uninstallPanels.f7920e;
            if (fVar3 == null || fVar3.getItemCount() != 0) {
                return;
            }
            uninstallPanels.finish();
        }
    }
}

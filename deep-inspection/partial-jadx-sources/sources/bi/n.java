package bi;

import android.content.ComponentName;
import android.content.DialogInterface;
import android.content.Intent;
import android.util.Log;
import com.honeyspace.ui.common.widget.WidgetSearchProvider;
import com.samsung.app.honeyspace.edge.appsedge.app.DeletePairAppActivity;
import com.samsung.app.honeyspace.edge.cocktailsettings.widget.ColorSelectorPreference;
import com.samsung.app.honeyspace.edge.routine.EdgePanelRoutineSetting;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class n implements DialogInterface.OnDismissListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f3838e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f3839h;

    public /* synthetic */ n(int i6, Object obj) {
        this.f3838e = i6;
        this.f3839h = obj;
    }

    @Override // android.content.DialogInterface.OnDismissListener
    public final void onDismiss(DialogInterface dialogInterface) {
        int i6 = this.f3838e;
        Object obj = this.f3839h;
        switch (i6) {
            case 0:
                DeletePairAppActivity deletePairAppActivity = (DeletePairAppActivity) obj;
                int i10 = DeletePairAppActivity.f7707o;
                gi.k.m(deletePairAppActivity, "this$0");
                BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getIO()), null, null, new q(deletePairAppActivity, null), 3, null);
                deletePairAppActivity.f7709k.getClass();
                Intent intent = new Intent("com.samsung.android.app.appsedge.action.PANEL_UPDATE");
                intent.setComponent(new ComponentName(WidgetSearchProvider.LAUNCHER_PACKAGE, "com.samsung.app.honeyspace.edge.appsedge.ui.panel.AppsEdgePanelProvider"));
                intent.setFlags(536870912);
                deletePairAppActivity.sendBroadcast(intent);
                deletePairAppActivity.finish();
                break;
            case 1:
                ColorSelectorPreference colorSelectorPreference = (ColorSelectorPreference) obj;
                colorSelectorPreference.getClass();
                Log.i("Edge.ColorSelectorPreference", " onDismiss ");
                ((qj.e) colorSelectorPreference.f7983j0).c(colorSelectorPreference.f7981h0, true);
                break;
            default:
                EdgePanelRoutineSetting edgePanelRoutineSetting = (EdgePanelRoutineSetting) obj;
                edgePanelRoutineSetting.f8059o = null;
                edgePanelRoutineSetting.finish();
                break;
        }
    }
}

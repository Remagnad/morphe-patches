package ca;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import androidx.fragment.app.d0;
import com.honeyspace.search.ui.setting.SettingsPreferenceFragment;
import com.honeyspace.ui.common.util.PackageUtils;
import com.honeyspace.ui.honeypots.homescreen.pageedit.ThemeButton;
import com.samsung.app.honeyspace.edge.appsedge.app.DeletePairAppActivity;
import com.samsung.app.honeyspace.edge.routine.EdgePanelRoutineSetting;
import f9.p1;
import f9.t0;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class y implements DialogInterface.OnClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f4347e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f4348h;

    public /* synthetic */ y(int i6, Object obj) {
        this.f4347e = i6;
        this.f4348h = obj;
    }

    @Override // android.content.DialogInterface.OnClickListener
    public final void onClick(DialogInterface dialogInterface, int i6) {
        int i10 = this.f4347e;
        Object obj = this.f4348h;
        switch (i10) {
            case 0:
                SettingsPreferenceFragment settingsPreferenceFragment = (SettingsPreferenceFragment) obj;
                int i11 = SettingsPreferenceFragment.F;
                gi.k.m(settingsPreferenceFragment, "this$0");
                t0 t0VarQ = settingsPreferenceFragment.q();
                t0VarQ.n(true);
                t0VarQ.i(false);
                t0VarQ.j(true);
                t0VarQ.k(true);
                t0VarQ.h(true);
                t0VarQ.m(true);
                t0VarQ.l(true);
                t0VarQ.g(true);
                f9.y yVar = settingsPreferenceFragment.historyManager;
                if (yVar == null) {
                    gi.k.Z("historyManager");
                    throw null;
                }
                BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getDefault()), null, null, new f9.w(yVar, null), 3, null);
                p1 p1Var = settingsPreferenceFragment.searchableManager;
                if (p1Var == null) {
                    gi.k.Z("searchableManager");
                    throw null;
                }
                p1Var.initSearchableState();
                dialogInterface.dismiss();
                d0 activity = settingsPreferenceFragment.getActivity();
                if (activity != null) {
                    activity.finish();
                    return;
                }
                return;
            case 1:
                ThemeButton themeButton = (ThemeButton) obj;
                int i12 = ThemeButton.f6894o;
                gi.k.m(themeButton, "this$0");
                dialogInterface.dismiss();
                PackageUtils packageUtils = PackageUtils.INSTANCE;
                Context context = themeButton.getContext();
                gi.k.l(context, "context");
                if (packageUtils.isAppEnabled(context, "com.sec.android.app.samsungapps")) {
                    themeButton.getContext().startActivity(themeButton.f6898m);
                    return;
                }
                return;
            case 2:
                DeletePairAppActivity deletePairAppActivity = (DeletePairAppActivity) obj;
                int i13 = DeletePairAppActivity.f7707o;
                gi.k.m(deletePairAppActivity, "this$0");
                deletePairAppActivity.finish();
                return;
            default:
                EdgePanelRoutineSetting edgePanelRoutineSetting = (EdgePanelRoutineSetting) obj;
                AlertDialog alertDialog = edgePanelRoutineSetting.f8059o;
                if (alertDialog != null) {
                    alertDialog.dismiss();
                    edgePanelRoutineSetting.finish();
                    return;
                }
                return;
        }
    }
}

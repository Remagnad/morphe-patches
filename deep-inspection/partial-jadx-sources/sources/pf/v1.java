package pf;

import android.content.Context;
import android.content.SharedPreferences;
import com.honeyspace.common.constants.HoneySpaceConstants;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.BnrUtils;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;

/* JADX INFO: loaded from: classes2.dex */
public final class v1 extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f20292e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ HoneyState f20293h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ l f20294i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ int f20295j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ boolean f20296k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ boolean f20297l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public v1(WorkspaceViewModel workspaceViewModel, HoneyState honeyState, l lVar, int i6, boolean z2, boolean z3) {
        super(0);
        this.f20292e = workspaceViewModel;
        this.f20293h = honeyState;
        this.f20294i = lVar;
        this.f20295j = i6;
        this.f20296k = z2;
        this.f20297l = z3;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        l lVar;
        WorkspaceViewModel workspaceViewModel = this.f20292e;
        workspaceViewModel.f7578e0.clear();
        if (!workspaceViewModel.X1) {
            Context context = workspaceViewModel.f7577e;
            SharedPreferences sharedPreferences = context.getSharedPreferences(HoneySpaceConstants.HONEY_SHARED_PREFERENCES_KEY, 0);
            SharedPreferences.Editor editorEdit = sharedPreferences.edit();
            if (sharedPreferences.contains(BnrUtils.RESTORE_STATE_PREFERENCE_KEY) && !workspaceViewModel.s0(context)) {
                editorEdit.remove(BnrUtils.RESTORE_STATE_PREFERENCE_KEY);
                editorEdit.apply();
                LogTagBuildersKt.info(workspaceViewModel, "Removed first restore flag because SmartSwitch restore process is terminated");
            } else if (sharedPreferences.contains(BnrUtils.SMART_SWITCH_RESTORE_START_KEY) && !workspaceViewModel.s0(context)) {
                editorEdit.remove(BnrUtils.SMART_SWITCH_RESTORE_START_KEY);
                editorEdit.apply();
                LogTagBuildersKt.info(workspaceViewModel, "Removed restore start flag because SmartSwitch restore process is terminated");
            }
            if (sharedPreferences.contains(BnrUtils.KEEP_DUMMY_PREF_KEY) && !workspaceViewModel.s0(context)) {
                editorEdit.remove(BnrUtils.KEEP_DUMMY_PREF_KEY);
                editorEdit.apply();
                LogTagBuildersKt.info(workspaceViewModel, "Remove kep dummy list because restore process is terminated");
            }
        }
        mf.a aVar = workspaceViewModel.X1 ? mf.a.ONLY_PREVIEW : mf.a.ONLY_DEFAULT;
        if (!gi.k.d(this.f20293h, HomeScreen.Grid.INSTANCE) || (lVar = this.f20294i) == null) {
            WorkspaceViewModel.k(workspaceViewModel, workspaceViewModel.O, aVar, this.f20295j, this.f20293h, this.f20296k, this.f20297l);
        } else {
            LogTagBuildersKt.info(workspaceViewModel, "load grid modified items instead of repository ones");
            a aVar2 = lVar.f20158a;
            gi.k.m(aVar2, "<set-?>");
            workspaceViewModel.E1 = aVar2;
            workspaceViewModel.x0(((jf.q) workspaceViewModel.f7588j).n().size());
            workspaceViewModel.f7578e0.addAll(lVar.f20160c);
            workspaceViewModel.f7581g0.setValue(Boolean.FALSE);
        }
        return mm.n.f17980a;
    }
}

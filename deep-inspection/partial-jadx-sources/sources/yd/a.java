package yd;

import android.view.View;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.ui.common.util.TaskbarUtil;
import com.honeyspace.ui.honeypots.taskbar.viewmodel.TaskbarViewModel;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceCellLayout;
import gi.k;
import gl.q;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class a implements View.OnLongClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f26078e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ LogTag f26079h;

    public /* synthetic */ a(LogTag logTag, int i6) {
        this.f26078e = i6;
        this.f26079h = logTag;
    }

    @Override // android.view.View.OnLongClickListener
    public final boolean onLongClick(View view) {
        int i6 = this.f26078e;
        LogTag logTag = this.f26079h;
        switch (i6) {
            case 0:
                b bVar = (b) logTag;
                k.m(bVar, "this$0");
                TaskbarViewModel taskbarViewModel = bVar.f26093i;
                if (!((Boolean) taskbarViewModel.Z.getValue()).booleanValue()) {
                    StateFlow stateFlow = taskbarViewModel.f0;
                    if (((Number) stateFlow.getValue()).intValue() == 1 && !((Boolean) taskbarViewModel.f7259p.getValue()).booleanValue() && ((Boolean) bVar.f26090x.getValue()).booleanValue()) {
                        if (((Number) taskbarViewModel.K.getValue()).intValue() != 1 || !bVar.d()) {
                            return true;
                        }
                        MutableStateFlow state = HoneySharedDataKt.getState(((q) bVar.f26096l).getHoneySharedData(), "IsTaskbarStashed");
                        k.j(state);
                        boolean z2 = !((Boolean) state.getValue()).booleanValue();
                        taskbarViewModel.m(z2);
                        if (!z2 || bVar.f26087t || !bVar.d() || bVar.c() || taskbarViewModel.j() || ((Number) stateFlow.getValue()).intValue() != 1) {
                            return true;
                        }
                        bVar.a().show();
                        bVar.f26084q.edit().putBoolean(TaskbarUtil.PREFS_IS_TASK_BAR_STASH_TIPS_SHOWN, true).apply();
                        bVar.f26087t = true;
                        return true;
                    }
                }
                return false;
            default:
                WorkspaceCellLayout.c((WorkspaceCellLayout) logTag);
                return true;
        }
    }
}

package pf;

import android.content.pm.LauncherActivityInfo;
import androidx.lifecycle.ViewModelKt;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import java.util.Iterator;
import java.util.List;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes2.dex */
public final class v0 extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f20290e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f20291h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ v0(WorkspaceViewModel workspaceViewModel, int i6) {
        super(1);
        this.f20290e = i6;
        this.f20291h = workspaceViewModel;
    }

    public final void a(List list) {
        int i6 = this.f20290e;
        WorkspaceViewModel workspaceViewModel = this.f20291h;
        switch (i6) {
            case 4:
                gi.k.m(list, "removed");
                if (!list.isEmpty()) {
                    LogTagBuildersKt.info(workspaceViewModel, "Package removed : ".concat(nm.m.M0(list, null, null, null, of.f1.f19054y, 31)));
                    Iterator it = list.iterator();
                    while (it.hasNext()) {
                        lf.i0 i0Var = (lf.i0) it.next();
                        workspaceViewModel.L0(i0Var);
                        workspaceViewModel.f7578e0.remove(i0Var);
                        if (i0Var instanceof lf.h0) {
                            workspaceViewModel.H((lf.h0) i0Var, "package removed");
                        }
                        ((jf.q) workspaceViewModel.f7588j).i(i0Var, "package removed");
                    }
                }
                break;
            default:
                gi.k.m(list, "removedItems");
                Iterator it2 = list.iterator();
                while (it2.hasNext()) {
                    lf.i0 i0Var2 = (lf.i0) it2.next();
                    LogTagBuildersKt.info(workspaceViewModel, "checkValidationForSecureFolder [REMOVED] : " + i0Var2);
                    ((jf.q) workspaceViewModel.f7588j).i(i0Var2, "checkValidationForSecureFolder");
                    workspaceViewModel.L0(i0Var2);
                    workspaceViewModel.f7578e0.remove(i0Var2);
                }
                break;
        }
    }

    public final void b(lf.i0 i0Var) {
        int i6 = this.f20290e;
        WorkspaceViewModel workspaceViewModel = this.f20291h;
        switch (i6) {
            case 1:
                gi.k.m(i0Var, ParserConstants.TAG_ITEM);
                LogTagBuildersKt.info(workspaceViewModel, "Package changed [REMOVED] : " + i0Var);
                ((jf.q) workspaceViewModel.f7588j).i(i0Var, "package changed");
                workspaceViewModel.L0(i0Var);
                workspaceViewModel.f7578e0.remove(i0Var);
                break;
            case 2:
                gi.k.m(i0Var, ParserConstants.TAG_ITEM);
                ((jf.q) workspaceViewModel.f7588j).D(i0Var);
                break;
            case 3:
                gi.k.m(i0Var, ParserConstants.TAG_ITEM);
                BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(workspaceViewModel), null, null, new c1(workspaceViewModel, i0Var, null), 3, null);
                break;
            case 4:
            case 5:
            case 6:
            default:
                gi.k.m(i0Var, "it");
                workspaceViewModel.f7593k1.add(i0Var.a());
                i0Var.g(-1);
                i0Var.h(-1);
                break;
            case 7:
                gi.k.m(i0Var, "updateItem");
                ((jf.q) workspaceViewModel.f7588j).D(i0Var);
                break;
        }
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        mm.n nVar = mm.n.f17980a;
        int i6 = this.f20290e;
        WorkspaceViewModel workspaceViewModel = this.f20291h;
        switch (i6) {
            case 0:
                return Integer.valueOf(workspaceViewModel.Z(((lf.i0) obj).c()));
            case 1:
                b((lf.i0) obj);
                return nVar;
            case 2:
                b((lf.i0) obj);
                return nVar;
            case 3:
                b((lf.i0) obj);
                return nVar;
            case 4:
                a((List) obj);
                return nVar;
            case 5:
                LauncherActivityInfo launcherActivityInfo = (LauncherActivityInfo) obj;
                gi.k.m(launcherActivityInfo, "it");
                if (!workspaceViewModel.U1) {
                    BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(workspaceViewModel), null, null, new g1(launcherActivityInfo, workspaceViewModel, null), 3, null);
                }
                return nVar;
            case 6:
                AppItem appItem = (AppItem) obj;
                gi.k.m(appItem, "appItem");
                appItem.updatePromiseItem(workspaceViewModel.f7618t);
                return nVar;
            case 7:
                b((lf.i0) obj);
                return nVar;
            case 8:
                a((List) obj);
                return nVar;
            default:
                b((lf.i0) obj);
                return nVar;
        }
    }
}

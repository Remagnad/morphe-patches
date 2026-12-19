package of;

import android.app.Activity;
import android.content.Context;
import androidx.lifecycle.ViewModelKt;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.utils.SparseArrayExtension;
import com.honeyspace.ui.common.FastRecyclerView;
import com.honeyspace.ui.common.widget.HoneyAppWidgetHost;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceFastRecyclerView;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import java.util.ArrayList;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class y2 extends kotlin.jvm.internal.j implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f19392e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public y2(int i6, Object obj) {
        super(2, obj, b5.class, "widgetConfigActivityStater", "widgetConfigActivityStater(IZ)Z");
        this.f19392e = i6;
        if (i6 != 1) {
        } else {
            super(2, obj, b5.class, "updateReorderedPage", "updateReorderedPage(II)V");
        }
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        switch (this.f19392e) {
            case 0:
                int iIntValue = ((Number) obj).intValue();
                boolean zBooleanValue = ((Boolean) obj2).booleanValue();
                b5 b5Var = (b5) this.receiver;
                HoneyAppWidgetHost honeyAppWidgetHost = b5Var.G;
                Context context = b5Var.getContext();
                gi.k.k(context, "null cannot be cast to non-null type android.app.Activity");
                return Boolean.valueOf(honeyAppWidgetHost.startConfigActivityIfNeeded((Activity) context, iIntValue, zBooleanValue ? 15 : 5));
            default:
                int iIntValue2 = ((Number) obj).intValue();
                int iIntValue3 = ((Number) obj2).intValue();
                b5 b5Var2 = (b5) this.receiver;
                WorkspaceViewModel workspaceViewModelK = b5Var2.k();
                mf.b bVar = workspaceViewModelK.f7588j;
                int iS = ((jf.q) bVar).s(iIntValue2, false);
                StringBuilder sbS = android.support.v4.media.e.s("updateReorderedPage (rank = ", iIntValue2, ", id = ", iS, ") -> rank = ");
                sbS.append(iIntValue3);
                LogTagBuildersKt.info(workspaceViewModelK, sbS.toString());
                jf.q qVar = (jf.q) bVar;
                ArrayList<Integer> valueArray = SparseArrayExtension.INSTANCE.getValueArray(qVar.n());
                LogTagBuildersKt.info(workspaceViewModelK, "originalPageIds " + valueArray);
                valueArray.remove(iIntValue2);
                valueArray.add(iIntValue3, Integer.valueOf(iS));
                LogTagBuildersKt.info(workspaceViewModelK, "reorderedPageIds " + valueArray);
                int i6 = iIntValue2 > iIntValue3 ? iIntValue3 : iIntValue2;
                int i10 = iIntValue2 < iIntValue3 ? iIntValue3 : iIntValue2;
                if (i6 <= i10) {
                    while (true) {
                        Integer num = valueArray.get(i6);
                        gi.k.l(num, "pageIds[rank]");
                        qVar.H(num.intValue(), i6, "reorder page");
                        if (i6 != i10) {
                            i6++;
                        }
                    }
                }
                BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(workspaceViewModelK), null, null, new pf.e2(workspaceViewModelK, null), 3, null);
                pf.k.e(workspaceViewModelK.e0(), SALogging.Constants.Screen.HOME_PAGE_EDIT, SALogging.Constants.Event.EDIT_MOVE_PAGE, 0L, null, null, 28);
                WorkspaceFastRecyclerView workspaceFastRecyclerView = b5Var2.H;
                if (workspaceFastRecyclerView == null) {
                    gi.k.Z("workspaceFastRecyclerView");
                    throw null;
                }
                FastRecyclerView.FastRecyclerViewAdapter<androidx.recyclerview.widget.t2> adapter = workspaceFastRecyclerView.getAdapter();
                if (adapter != null) {
                    adapter.changePage(iIntValue2, iIntValue3);
                }
                return mm.n.f17980a;
        }
    }
}

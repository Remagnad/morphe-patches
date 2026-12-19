package ka;

import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import androidx.recyclerview.widget.RecyclerView;
import com.honeyspace.common.data.PanelState;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.RunningTaskViewModel;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import of.n2;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class b implements View.OnTouchListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f16229e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f16230h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f16231i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ Object f16232j;

    public /* synthetic */ b(Object obj, Object obj2, int i6, Object obj3) {
        this.f16229e = i6;
        this.f16230h = obj;
        this.f16232j = obj2;
        this.f16231i = obj3;
    }

    @Override // android.view.View.OnTouchListener
    public final boolean onTouch(View view, MotionEvent motionEvent) {
        CoroutineScope viewScope;
        int i6 = this.f16229e;
        Object obj = this.f16231i;
        Object obj2 = this.f16232j;
        Object obj3 = this.f16230h;
        switch (i6) {
            case 0:
                q qVar = (q) obj3;
                ha.e eVar = (ha.e) obj;
                gi.k.m(qVar, "this$0");
                gi.k.m((FolderItem) obj2, "$iconItem");
                gi.k.m(eVar, "$appItem");
                if (motionEvent.getAction() == 0 && motionEvent.getButtonState() == 2) {
                    gi.k.l(view, "v");
                    qVar.r(view, eVar);
                }
                break;
            case 1:
                q qVar2 = (q) obj3;
                ha.e eVar2 = (ha.e) obj;
                gi.k.m(qVar2, "this$0");
                gi.k.m((AppItem) obj2, "$iconItem");
                gi.k.m(eVar2, "$appListItem");
                if (motionEvent.getAction() == 0 && motionEvent.getButtonState() == 2) {
                    gi.k.l(view, "v");
                    qVar2.r(view, eVar2);
                }
                break;
            case 2:
                yc.g gVar = (yc.g) obj3;
                hc.u1 u1Var = (hc.u1) obj2;
                View view2 = (View) obj;
                gi.k.m(gVar, "$item");
                gi.k.m(u1Var, "this$0");
                gi.k.m(view2, "$itemView");
                int action = motionEvent.getAction();
                if (action == 0) {
                    if (motionEvent.getButtonState() == 2 && gVar.f26073n != null) {
                        gi.k.k(view, "null cannot be cast to non-null type android.view.ViewGroup");
                        View childAt = ((ViewGroup) view).getChildAt(0);
                        gi.k.l(childAt, "v as ViewGroup).getChildAt(0)");
                        u1Var.a(childAt, gVar);
                    }
                } else if (action == 1 && !u1Var.f13505h.isQuickOptionWindowOpen()) {
                    RunningTaskViewModel runningTaskViewModel = u1Var.f13504e;
                    runningTaskViewModel.f7033q.f4501g = true;
                    IconItem iconItem = gVar.f26073n;
                    if (iconItem != null) {
                        runningTaskViewModel.e(gVar.f26074o, view2, iconItem);
                        AppItem appItem = (AppItem) iconItem;
                        if (!appItem.isRunning() || appItem.getRunningTaskIdList().size() <= 1) {
                            runningTaskViewModel.f7033q.b(view2, PanelState.CLOSE);
                            RecyclerView recyclerView = u1Var.f13511n;
                            if (recyclerView != null && (viewScope = ViewExtensionKt.getViewScope(recyclerView)) != null) {
                                BuildersKt__Builders_commonKt.launch$default(viewScope, null, null, new hc.t1(u1Var, view, null), 3, null);
                            }
                        }
                    }
                }
                break;
            default:
                n2 n2Var = (n2) obj3;
                Honey honey = (Honey) obj2;
                lf.g0 g0Var = (lf.g0) obj;
                gi.k.m(n2Var, "this$0");
                gi.k.m(honey, "$this_apply");
                gi.k.m(g0Var, "$this_addToPage");
                if (motionEvent.getAction() == 0 && motionEvent.getButtonState() == 2) {
                    gi.k.l(view, "v");
                    n2Var.u(honey, g0Var, view);
                }
                break;
        }
        return false;
    }
}

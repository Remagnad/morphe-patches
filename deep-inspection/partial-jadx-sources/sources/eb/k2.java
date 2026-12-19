package eb;

import android.content.Context;
import android.graphics.Point;
import android.graphics.PointF;
import android.view.KeyEvent;
import android.view.View;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.AccessibilityUtils;
import com.honeyspace.common.utils.OverlayAppsHelper;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.source.entity.IconState;
import com.honeyspace.ui.common.CellLayout;
import com.honeyspace.ui.common.drag.DragAnimationOperator;
import com.honeyspace.ui.common.drag.DragInfo;
import com.honeyspace.ui.common.drag.DragItem;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.common.widget.HoneyAppWidgetProviderInfo;
import com.honeyspace.ui.honeypots.folder.presentation.DialogFolderContainer;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceFastRecyclerViewModel;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.CoroutineContext;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class k2 extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f9428e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ KeyEvent.Callback f9429h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f9430i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ Object f9431j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ Object f9432k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ Object f9433l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ k2(KeyEvent.Callback callback, Object obj, Object obj2, Object obj3, Object obj4, int i6) {
        super(0);
        this.f9428e = i6;
        this.f9429h = callback;
        this.f9430i = obj;
        this.f9431j = obj2;
        this.f9432k = obj3;
        this.f9433l = obj4;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        mm.n nVar = mm.n.f17980a;
        switch (this.f9428e) {
            case 0:
                invoke();
                return nVar;
            case 1:
                invoke();
                return nVar;
            default:
                CellLayout cellLayout = (CellLayout) this.f9429h;
                Context context = cellLayout.getContext();
                lf.h0 h0Var = (lf.h0) this.f9430i;
                int i6 = h0Var.f16951n;
                of.n2 n2Var = (of.n2) this.f9431j;
                T value = n2Var.f19187e.D1.getValue();
                gi.k.j(value);
                int i10 = ((Point) value).x;
                WorkspaceViewModel workspaceViewModel = n2Var.f19187e;
                T value2 = workspaceViewModel.D1.getValue();
                gi.k.j(value2);
                Point point = new Point(i10, ((Point) value2).y);
                boolean z2 = false;
                boolean z3 = h0Var.f16959v == IconState.SMARTSWITCH_RESTORED.getState();
                int iZ = workspaceViewModel.Z(h0Var.f16955r);
                WorkspaceFastRecyclerViewModel workspaceFastRecyclerViewModel = n2Var.f19188h;
                if (iZ == workspaceFastRecyclerViewModel.getCurrentPage().getValue().intValue() || (n2Var.f19204y.isCoverSyncedDisplay() && iZ == workspaceFastRecyclerViewModel.getCurrentPage().getValue().intValue() + 1)) {
                    z2 = true;
                }
                Boolean bool = (Boolean) this.f9432k;
                LogTagBuildersKt.info(n2Var, "addWidget immediate=" + z2 + " item=" + h0Var + " boostAppWidgetOptionChanged=" + bool);
                CoroutineContext immediate = Dispatchers.getDefault();
                kotlin.jvm.internal.z zVar = new kotlin.jvm.internal.z();
                zVar.f16619e = Dispatchers.getMain();
                if (z2) {
                    immediate = Dispatchers.getMain().getImmediate();
                    zVar.f16619e = Dispatchers.getMain().getImmediate();
                }
                return BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(cellLayout), immediate, null, new of.x1((HoneyAppWidgetProviderInfo) this.f9433l, context, i6, point, z3, n2Var, h0Var, bool, zVar, cellLayout, null), 2, null);
        }
    }

    public final void invoke() {
        Flow flowOnEach;
        Flow flowOnEach2;
        hb.i0 i0Var;
        DragInfo dragInfo;
        DragAnimationOperator dragAnimationOperator;
        PointF downTouchRawPos;
        int i6 = this.f9428e;
        Object obj = this.f9433l;
        int i10 = 1;
        Object obj2 = this.f9432k;
        Object obj3 = this.f9431j;
        int i11 = 4;
        Object obj4 = this.f9430i;
        KeyEvent.Callback callback = this.f9429h;
        switch (i6) {
            case 0:
                View view = (View) callback;
                view.updateDragShadow((View.DragShadowBuilder) obj4);
                view.setVisibility(4);
                ArrayList arrayList = new ArrayList();
                Iterator it = ((ArrayList) obj3).iterator();
                while (it.hasNext()) {
                    View view2 = ((DragItem) it.next()).getView();
                    if (view2 != null) {
                        arrayList.add(view2);
                    }
                }
                m2 m2Var = (m2) obj2;
                Iterator it2 = arrayList.iterator();
                while (it2.hasNext()) {
                    Honey honeyH = m2Var.h((View) it2.next());
                    if (honeyH != null) {
                        m2Var.f9460i.removeHoney(honeyH, true);
                    }
                }
                cb.h hVar = m2Var.f9458e.H;
                if (!(hVar != null && hVar.f4424r) || !m2Var.f9460i.getHoneyScreenManager().isOpenFolderMode() || (dragInfo = (i0Var = m2Var.f9458e).X) == null || (dragAnimationOperator = (DragAnimationOperator) obj) == null || (downTouchRawPos = dragAnimationOperator.getDownTouchRawPos()) == null) {
                    return;
                }
                i0Var.getClass();
                if (hb.i0.M0(m2Var.f9464m, downTouchRawPos)) {
                    LogTagBuildersKt.info(m2Var, "checkDragPositionExited " + i0Var.d0());
                    List<DragItem> dragItems = dragInfo.getDragItems();
                    ArrayList arrayList2 = new ArrayList(cn.n.u0(dragItems, 10));
                    Iterator<T> it3 = dragItems.iterator();
                    while (it3.hasNext()) {
                        arrayList2.add(((DragItem) it3.next()).getItem());
                    }
                    i0Var.q(arrayList2, new f2(m2Var, i10));
                    return;
                }
                return;
            default:
                w0 w0Var = (w0) callback;
                LogTagBuildersKt.info(w0Var, "onStart");
                w2 w2Var = (w2) obj4;
                HoneySharedData honeySharedData = w2Var.f9617l;
                if (honeySharedData != null) {
                    w0Var.getClass();
                    Flow flowOnEach3 = FlowKt.onEach(w0Var.f9610n, new s0(w0Var, null));
                    DialogFolderContainer dialogFolderContainer = w0Var.f9608l;
                    FlowKt.launchIn(flowOnEach3, ViewExtensionKt.getViewScope(dialogFolderContainer));
                    if (w0Var.f9603e) {
                        FlowKt.launchIn(FlowKt.onEach(OverlayAppsHelper.INSTANCE.getAppExecuteNotifyFlow(), new t0(w0Var, null)), ViewExtensionKt.getViewScope(dialogFolderContainer));
                        MutableSharedFlow event = HoneySharedDataKt.getEvent(honeySharedData, "ExecuteCloseExternal");
                        if (event != null && (flowOnEach2 = FlowKt.onEach(event, new u0(w0Var, null))) != null) {
                            FlowKt.launchIn(flowOnEach2, ViewExtensionKt.getViewScope(dialogFolderContainer));
                        }
                        MutableSharedFlow event2 = HoneySharedDataKt.getEvent(honeySharedData, "CloseExternalFolder");
                        if (event2 != null && (flowOnEach = FlowKt.onEach(event2, new v0(w0Var, null))) != null) {
                            FlowKt.launchIn(flowOnEach, ViewExtensionKt.getViewScope(dialogFolderContainer));
                        }
                    }
                    u1 u1Var = w2Var.f9613h;
                    if (u1Var != null) {
                        IconView iconView = (IconView) obj3;
                        Context context = (Context) obj2;
                        AccessibilityUtils accessibilityUtils = (AccessibilityUtils) obj;
                        w2.a(w2Var, u1Var.getContainer(), dialogFolderContainer);
                        if (iconView != null) {
                            w2Var.f(context, dialogFolderContainer, iconView);
                        }
                        dialogFolderContainer.post(new androidx.emoji2.text.l(w2Var, context, i11, accessibilityUtils));
                        u1Var.setCloseAction(new p0(w0Var, 1));
                        return;
                    }
                    return;
                }
                gi.k.Z("honeySharedData");
                throw null;
        }
    }
}

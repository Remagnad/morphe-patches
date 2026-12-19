package of;

import android.graphics.Point;
import android.graphics.PointF;
import android.graphics.Rect;
import android.util.SparseIntArray;
import android.view.View;
import androidx.databinding.ObservableArrayList;
import androidx.databinding.ObservableInt;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.SparseArrayExtension;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.sdk.source.entity.MultiSelectMode;
import com.honeyspace.ui.common.FastRecyclerView;
import com.honeyspace.ui.common.widget.SpannableView;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceFastRecyclerView;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import java.util.ArrayList;
import java.util.Iterator;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes2.dex */
public final class h1 extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f19086e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f19087h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f19088i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ h1(int i6, Object obj, Object obj2) {
        super(1);
        this.f19086e = i6;
        this.f19087h = obj;
        this.f19088i = obj2;
    }

    /* JADX WARN: Code duplicated, block: B:72:0x024b  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // um.c
    public final Object invoke(Object obj) {
        boolean z2;
        mm.n nVar = mm.n.f17980a;
        int i6 = this.f19086e;
        Object obj2 = this.f19088i;
        Object obj3 = this.f19087h;
        switch (i6) {
            case 0:
                View view = (View) obj;
                gi.k.m(view, "it");
                if (view instanceof SpannableView) {
                    PointF pointF = (PointF) obj2;
                    int i10 = WorkspaceFastRecyclerView.f7525r;
                    ((WorkspaceFastRecyclerView) obj3).getClass();
                    Rect rect = new Rect();
                    view.getGlobalVisibleRect(rect);
                    z2 = rect.contains((int) pointF.x, (int) pointF.y);
                }
                return Boolean.valueOf(z2);
            case 1:
                Point point = (Point) obj;
                b5 b5Var = (b5) obj2;
                boolean z3 = b5Var.k().f7582g1.get() > 0;
                if (((Boolean) b5Var.k().P1.mo181invoke()).booleanValue() || z3) {
                    LogTagBuildersKt.info(b5Var, "isInGrid : " + b5Var.k().P1.mo181invoke() + "  isAnimationInProgress : " + z3);
                    WorkspaceViewModel workspaceViewModelK = b5Var.k();
                    gi.k.j(point);
                    workspaceViewModelK.getClass();
                    lf.s sVar = workspaceViewModelK.X;
                    if (sVar != null) {
                        int iconSize = sVar.f17052p.getIconSize();
                        LogTagBuildersKt.info(sVar, "updateLayoutStyle for grid, " + point);
                        sVar.f17048l = point;
                        sVar.f17050n.setValue(sVar.a());
                        IconStyle iconStyleB = sVar.b();
                        sVar.f17052p = iconStyleB;
                        if (iconSize != iconStyleB.getIconSize()) {
                            workspaceViewModelK.u0();
                        }
                        IconStyle.applyHomeUpSetting$default(sVar.f17052p, workspaceViewModelK.f7609q.getHomeUp().getIconView().getValue(), false, 2, null);
                        workspaceViewModelK.J0(sVar.f17052p);
                        workspaceViewModelK.K0(sVar.f17049m.R());
                    }
                    workspaceViewModelK.I0(point);
                    um.c cVar = workspaceViewModelK.f7630x1;
                    if (cVar == null) {
                        gi.k.Z("whiteBgColorUpdater");
                        throw null;
                    }
                    cVar.invoke(1);
                    WorkspaceFastRecyclerView workspaceFastRecyclerView = (WorkspaceFastRecyclerView) obj3;
                    workspaceFastRecyclerView.removeAllViews();
                    FastRecyclerView.FastRecyclerViewAdapter<androidx.recyclerview.widget.t2> adapter = workspaceFastRecyclerView.getAdapter();
                    if (adapter != null) {
                        adapter.clearPages();
                    }
                    WorkspaceViewModel workspaceViewModelK2 = b5Var.k();
                    k3 k3Var = new k3(b5Var);
                    workspaceViewModelK2.getClass();
                    mf.b bVar = workspaceViewModelK2.f7588j;
                    jf.q qVar = (jf.q) bVar;
                    SparseIntArray sparseIntArrayN = qVar.n();
                    pf.a aVar = workspaceViewModelK2.E1;
                    if (aVar == null) {
                        gi.k.Z("gridUpdater");
                        throw null;
                    }
                    SparseIntArray sparseIntArray = aVar.f19992i;
                    try {
                        ArrayList<Integer> valueArray = SparseArrayExtension.INSTANCE.getValueArray(sparseIntArrayN);
                        ArrayList arrayList = new ArrayList();
                        for (Object obj4 : valueArray) {
                            if (!(sparseIntArray.indexOfValue(((Number) obj4).intValue()) >= 0)) {
                                arrayList.add(obj4);
                            }
                        }
                        Iterator it = nm.m.R0(arrayList, new e0.g(10, sparseIntArrayN)).iterator();
                        while (it.hasNext()) {
                            ((jf.q) bVar).j(sparseIntArrayN.keyAt(sparseIntArrayN.indexOfValue(((Number) it.next()).intValue())), "delete by home grid");
                        }
                    } catch (Exception e3) {
                        LogTagBuildersKt.info(workspaceViewModelK2, "exception while deleting temporary pages : " + e3);
                    }
                    pf.a aVar2 = workspaceViewModelK2.E1;
                    if (aVar2 == null) {
                        LogTagBuildersKt.warn(workspaceViewModelK2, "gridUpdater || _gridStyle. data is not initialized.");
                    } else {
                        if (aVar2 == null) {
                            gi.k.Z("gridUpdater");
                            throw null;
                        }
                        T value = workspaceViewModelK2.D1.getValue();
                        gi.k.j(value);
                        ArrayList arrayListD = aVar2.d(workspaceViewModelK2.f7577e, (Point) value, true);
                        k3Var.invoke(Integer.valueOf(qVar.n().size()));
                        ArrayList arrayList2 = new ArrayList();
                        Iterator it2 = arrayListD.iterator();
                        while (true) {
                            boolean zHasNext = it2.hasNext();
                            ObservableArrayList observableArrayList = workspaceViewModelK2.f7578e0;
                            if (zHasNext) {
                                Object next = it2.next();
                                if (!observableArrayList.contains((lf.i0) next)) {
                                    arrayList2.add(next);
                                }
                            } else {
                                observableArrayList.addAll(arrayList2);
                                ObservableInt observableInt = workspaceViewModelK2.f7580f1;
                                observableInt.set(2);
                                observableInt.set(0);
                            }
                        }
                    }
                    BuildersKt__Builders_commonKt.launch$default(b5Var.getHoneyPotScope(), null, null, new l3(b5Var, null), 3, null);
                    break;
                }
                return nVar;
            case 2:
                MultiSelectMode multiSelectMode = (MultiSelectMode) obj;
                kf.m mVar = (kf.m) obj3;
                mVar.f16525j.setMultiSelectMode(multiSelectMode.getVisibility());
                LogTagBuildersKt.info((b5) obj2, "setMultiSelectMode() visibility: " + multiSelectMode.getVisibility());
                boolean visibility = multiSelectMode.getVisibility();
                WorkspaceFastRecyclerView workspaceFastRecyclerView2 = mVar.f16525j;
                if (visibility) {
                    workspaceFastRecyclerView2.updateCellLayoutAlphaInSelectMode(false);
                } else {
                    workspaceFastRecyclerView2.updateCellLayoutAlphaInSelectMode(true);
                }
                return nVar;
            default:
                hn.a aVar3 = (hn.a) obj;
                gi.k.m(aVar3, "$receiver");
                for (Enum r10 : (Enum[]) ((jn.r) obj3).f15827c) {
                    hn.a.a(aVar3, r10.name(), zn.a.f(((String) obj2) + '.' + r10.name(), hn.l.f13983d, new hn.g[0], dn.i.f9117i));
                }
                return nVar;
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h1(b5 b5Var, WorkspaceFastRecyclerView workspaceFastRecyclerView) {
        super(1);
        this.f19086e = 1;
        this.f19088i = b5Var;
        this.f19087h = workspaceFastRecyclerView;
    }
}

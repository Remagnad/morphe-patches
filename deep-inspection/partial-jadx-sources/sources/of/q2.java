package of;

import androidx.databinding.ObservableArrayList;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceFastRecyclerView;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.Map;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.flow.MutableStateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class q2 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ boolean f19232e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ b5 f19233h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ kf.m f19234i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public q2(b5 b5Var, kf.m mVar, Continuation continuation) {
        super(2, continuation);
        this.f19233h = b5Var;
        this.f19234i = mVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        q2 q2Var = new q2(this.f19233h, this.f19234i, continuation);
        q2Var.f19232e = ((Boolean) obj).booleanValue();
        return q2Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        q2 q2Var = (q2) create(Boolean.valueOf(((Boolean) obj).booleanValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        q2Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        HashMap map;
        HashMap map2;
        MutableStateFlow state;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        boolean z2 = this.f19232e;
        b5 b5Var = this.f19233h;
        LogTagBuildersKt.info(b5Var, "loading ? " + z2);
        if (!b5Var.l() && (state = HoneySharedDataKt.getState(b5Var.f18962e, "HomeDataLoading")) != null) {
            state.setValue(Boxing.boxBoolean(z2));
        }
        if (!z2) {
            kf.m mVar = this.f19234i;
            WorkspaceFastRecyclerView workspaceFastRecyclerView = mVar.f16525j;
            gi.k.l(workspaceFastRecyclerView, "workspaceFastRecyclerView");
            b5Var.k().D1.observe(b5Var, new p2(0, new h1(b5Var, workspaceFastRecyclerView)));
            mVar.f16525j.loadComplete();
            WorkspaceViewModel workspaceViewModelK = b5Var.k();
            pf.a aVar = workspaceViewModelK.E1;
            if (aVar != null) {
                if (aVar == null) {
                    gi.k.Z("gridUpdater");
                    throw null;
                }
                ObservableArrayList observableArrayList = workspaceViewModelK.f0;
                um.a aVar2 = workspaceViewModelK.f7633y1;
                if (aVar2 == null) {
                    gi.k.Z("widgetInfoRetriever");
                    throw null;
                }
                HashMap map3 = (HashMap) aVar2.mo181invoke();
                gi.k.m(observableArrayList, "workspaceItem");
                gi.k.m(map3, "widgetInfoRetriever");
                LogTagBuildersKt.info(aVar, "updateOriginalItems, items = " + observableArrayList.size() + ", widgetInfo = " + map3.size());
                ArrayList<lf.i0> arrayList = new ArrayList();
                Iterator<T> it = observableArrayList.iterator();
                while (true) {
                    boolean zHasNext = it.hasNext();
                    map = aVar.f19993j;
                    if (!zHasNext) {
                        break;
                    }
                    Object next = it.next();
                    if (!map.containsKey(Integer.valueOf(((lf.i0) next).getId()))) {
                        arrayList.add(next);
                    }
                }
                for (lf.i0 i0Var : arrayList) {
                    map.put(Integer.valueOf(i0Var.getId()), i0Var);
                }
                LinkedHashMap linkedHashMap = new LinkedHashMap();
                Iterator it2 = map3.entrySet().iterator();
                while (true) {
                    boolean zHasNext2 = it2.hasNext();
                    map2 = aVar.f19994k;
                    if (!zHasNext2) {
                        break;
                    }
                    Map.Entry entry = (Map.Entry) it2.next();
                    if (!map2.containsKey(entry.getKey())) {
                        linkedHashMap.put(entry.getKey(), entry.getValue());
                    }
                }
                for (Map.Entry entry2 : linkedHashMap.entrySet()) {
                    map2.put(entry2.getKey(), entry2.getValue());
                }
                LogTagBuildersKt.info(aVar, "updateOriginalItems end, " + aVar.e());
            }
            WorkspaceViewModel workspaceViewModelK2 = b5Var.k();
            workspaceViewModelK2.getClass();
            ArrayList arrayList2 = new ArrayList();
            for (Object obj2 : workspaceViewModelK2.f7578e0) {
                if (((lf.i0) obj2).isStackedWidgetItem()) {
                    arrayList2.add(obj2);
                }
            }
            ArrayList arrayList3 = new ArrayList(cn.n.u0(arrayList2, 10));
            Iterator it3 = arrayList2.iterator();
            while (it3.hasNext()) {
                arrayList3.add(Integer.valueOf(((lf.i0) it3.next()).getId()));
            }
            BuildersKt__Builders_commonKt.launch$default(b5Var.getHoneyPotScope(), b5Var.f18975t, null, new x4(b5Var, arrayList3, null), 2, null);
        }
        return mm.n.f17980a;
    }
}

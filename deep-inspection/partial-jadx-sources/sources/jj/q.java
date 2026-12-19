package jj;

import android.app.ActivityManager;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.TaskStateChecker;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.Outcome;
import com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem;
import com.samsung.app.honeyspace.edge.appsedge.ui.panel.viewmodel.AppsEdgeViewModel;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class q extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f15689e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ AppsEdgeViewModel f15690h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public q(AppsEdgeViewModel appsEdgeViewModel, Continuation continuation) {
        super(2, continuation);
        this.f15690h = appsEdgeViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        q qVar = new q(this.f15690h, continuation);
        qVar.f15689e = obj;
        return qVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        q qVar = (q) create((Outcome) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        qVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Outcome outcome = (Outcome) this.f15689e;
        if (!(outcome instanceof Outcome.Start)) {
            boolean z2 = outcome instanceof Outcome.Success;
            AppsEdgeViewModel appsEdgeViewModel = this.f15690h;
            if (z2) {
                Object data = ((Outcome.Success) outcome).getData();
                gi.k.k(data, "null cannot be cast to non-null type kotlin.collections.List<com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem>");
                ArrayList arrayList = new ArrayList();
                List<ActivityManager.RunningTaskInfo> visibleTask = TaskStateChecker.INSTANCE.getVisibleTask();
                Iterator it = ((List) data).iterator();
                while (true) {
                    boolean z3 = true;
                    boolean zIsShowingComponent = false;
                    if (!it.hasNext()) {
                        List list = (List) appsEdgeViewModel.K.getValue();
                        if (list.size() != arrayList.size()) {
                            z3 = false;
                            break;
                        }
                        int i6 = 0;
                        for (Object obj2 : list) {
                            int i10 = i6 + 1;
                            if (i6 < 0) {
                                uh.a.k0();
                                throw null;
                            }
                            if (!gi.k.d((AppsEdgeItem) obj2, arrayList.get(i6))) {
                                z3 = false;
                                break;
                            }
                            i6 = i10;
                        }
                        if (!z3) {
                            appsEdgeViewModel.K.setValue(arrayList);
                            ArrayList arrayList2 = appsEdgeViewModel.U;
                            arrayList2.clear();
                            arrayList2.addAll(arrayList);
                            break;
                        }
                        break;
                    }
                    AppsEdgeItem appsEdgeItem = (AppsEdgeItem) it.next();
                    if (arrayList.size() < 4) {
                        if (visibleTask != null) {
                            appsEdgeViewModel.getClass();
                            if (appsEdgeItem instanceof AppsEdgeItem.App) {
                                IconItem item = appsEdgeItem.getItem();
                                AppItem appItem = item instanceof AppItem ? (AppItem) item : null;
                                if (appItem != null) {
                                    zIsShowingComponent = TaskStateChecker.INSTANCE.isShowingComponent(visibleTask, appItem.getComponent().getComponentName(), appItem.getComponent().getUserId(), ((AppsEdgeItem.App) appsEdgeItem).getTaskId());
                                }
                            } else if (appsEdgeItem instanceof AppsEdgeItem.Pair) {
                                IconItem item2 = appsEdgeItem.getItem();
                                PairAppsItem pairAppsItem = item2 instanceof PairAppsItem ? (PairAppsItem) item2 : null;
                                if (pairAppsItem != null) {
                                    int i11 = 0;
                                    int i12 = 0;
                                    for (Object obj3 : pairAppsItem.getChildren()) {
                                        int i13 = i12 + 1;
                                        if (i12 < 0) {
                                            uh.a.k0();
                                            throw null;
                                        }
                                        PairAppsItem.PairAppChildren pairAppChildren = (PairAppsItem.PairAppChildren) obj3;
                                        if (TaskStateChecker.INSTANCE.isShowingComponent(visibleTask, pairAppChildren.getComponentKey().getComponentName(), pairAppChildren.getComponentKey().getUserId(), ((AppsEdgeItem.Pair) appsEdgeItem).getTaskIds()[i12].intValue())) {
                                            i11++;
                                        }
                                        i12 = i13;
                                    }
                                    if (i11 == pairAppsItem.getChildren().size()) {
                                        zIsShowingComponent = true;
                                    }
                                }
                            }
                            if (zIsShowingComponent) {
                                continue;
                            }
                        }
                        if (ModelFeature.Companion.isFoldModel()) {
                            DeviceStatusSource deviceStatusSource = appsEdgeViewModel.deviceStatusSource;
                            if (deviceStatusSource == null) {
                                gi.k.Z("deviceStatusSource");
                                throw null;
                            }
                            if (deviceStatusSource.isCoverState(true)) {
                                IconItem item3 = appsEdgeItem.getItem();
                                PairAppsItem pairAppsItem2 = item3 instanceof PairAppsItem ? (PairAppsItem) item3 : null;
                                if (pairAppsItem2 == null || pairAppsItem2.getChildren().size() != 3) {
                                }
                            }
                        }
                        arrayList.add(appsEdgeItem);
                    }
                }
            } else if (outcome instanceof Outcome.Failure) {
                LogTagBuildersKt.errorInfo(appsEdgeViewModel, "load recent items failed " + ((Outcome.Failure) outcome).getE());
            } else if (!(outcome instanceof Outcome.Progress)) {
                boolean z9 = outcome instanceof Outcome.PartialComplete;
            }
        }
        return mm.n.f17980a;
    }
}

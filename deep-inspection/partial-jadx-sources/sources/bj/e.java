package bj;

import androidx.databinding.ObservableArrayList;
import cb.j;
import cb.l;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.IconState;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.Outcome;
import com.samsung.app.honeyspace.edge.appsedge.ui.folder.viewmodel.AppsEdgeFolderViewModel;
import gi.k;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f3865e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ AppsEdgeFolderViewModel f3866h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f3867i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ boolean f3868j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(AppsEdgeFolderViewModel appsEdgeFolderViewModel, int i6, boolean z2, Continuation continuation) {
        super(2, continuation);
        this.f3866h = appsEdgeFolderViewModel;
        this.f3867i = i6;
        this.f3868j = z2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        e eVar = new e(this.f3866h, this.f3867i, this.f3868j, continuation);
        eVar.f3865e = obj;
        return eVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((e) create((Outcome) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v11 */
    /* JADX WARN: Type inference failed for: r0v12 */
    /* JADX WARN: Type inference failed for: r0v28 */
    /* JADX WARN: Type inference failed for: r10v14 */
    /* JADX WARN: Type inference failed for: r10v3 */
    /* JADX WARN: Type inference failed for: r10v4 */
    /* JADX WARN: Type inference failed for: r5v14 */
    /* JADX WARN: Type inference failed for: r5v18 */
    /* JADX WARN: Type inference failed for: r5v19 */
    /* JADX WARN: Type inference failed for: r5v25 */
    /* JADX WARN: Type inference failed for: r5v7 */
    /* JADX WARN: Type inference failed for: r5v8 */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        ?? r10;
        ?? r11;
        ComponentKey component;
        ComponentKey component2;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Outcome outcome = (Outcome) this.f3865e;
        boolean z2 = outcome instanceof Outcome.Start;
        n nVar = n.f17980a;
        AppsEdgeFolderViewModel appsEdgeFolderViewModel = this.f3866h;
        if (z2) {
            appsEdgeFolderViewModel.f13075l.setValue(Boxing.boxBoolean(true));
        } else {
            boolean z3 = outcome instanceof Outcome.Success;
            int iE = 0;
            int i6 = this.f3867i;
            if (z3) {
                LogTagBuildersKt.info(appsEdgeFolderViewModel, "loadItems success : " + i6 + " " + appsEdgeFolderViewModel);
                if (((c) appsEdgeFolderViewModel.W0.getValue()).f3859a && appsEdgeFolderViewModel.f7752a1) {
                    LogTagBuildersKt.info(appsEdgeFolderViewModel, "onDrag");
                    return nVar;
                }
                List<cb.n> list = (List) ((Outcome.Success) outcome).getData();
                if (list == null) {
                    return nVar;
                }
                if (this.f3868j && list.size() < 2) {
                    appsEdgeFolderViewModel.I0(true);
                    return nVar;
                }
                ObservableArrayList<cb.n> observableArrayList = appsEdgeFolderViewModel.f13071j;
                if (observableArrayList.size() != list.size()) {
                    r10 = false;
                    break;
                }
                Iterator it = observableArrayList.iterator();
                int i10 = 0;
                while (true) {
                    if (!it.hasNext()) {
                        r10 = true;
                        break;
                    }
                    Object next = it.next();
                    int i11 = i10 + 1;
                    if (i10 < 0) {
                        uh.a.k0();
                        throw null;
                    }
                    cb.n nVar2 = (cb.n) next;
                    Object obj2 = list.get(i10);
                    cb.n nVar3 = obj2 instanceof cb.n ? (cb.n) obj2 : null;
                    if ((nVar3 != null && nVar2.e() == nVar3.e()) != true) {
                        r11 = false;
                    } else if (nVar2 instanceof j) {
                        if (obj2 instanceof j) {
                            AppItem appItem = ((j) nVar2).f4430e;
                            if (!(appItem instanceof AppItem)) {
                                appItem = null;
                            }
                            if (appItem != null && (component = appItem.getComponent()) != null) {
                                AppItem appItem2 = ((j) obj2).f4430e;
                                AppItem appItem3 = appItem2 instanceof AppItem ? appItem2 : null;
                                if (appItem3 != null && (component2 = appItem3.getComponent()) != null && k.d(component, component2)) {
                                    r11 = true;
                                }
                            }
                        }
                        r11 = false;
                    } else {
                        if (nVar2 instanceof l) {
                            if (obj2 instanceof l) {
                                PairAppsItem pairAppsItem = ((l) nVar2).f4436e;
                                if (!(pairAppsItem instanceof PairAppsItem)) {
                                    pairAppsItem = null;
                                }
                                if (pairAppsItem != null) {
                                    PairAppsItem pairAppsItem2 = ((l) obj2).f4436e;
                                    PairAppsItem pairAppsItem3 = pairAppsItem2 instanceof PairAppsItem ? pairAppsItem2 : null;
                                    if (pairAppsItem3 != null && k.d(pairAppsItem.getData(), pairAppsItem3.getData())) {
                                    }
                                }
                            }
                            r11 = false;
                        }
                        r11 = true;
                    }
                    if (r11 != true) {
                        r10 = false;
                        break;
                    }
                    i10 = i11;
                }
                if (r10 == true) {
                    return nVar;
                }
                observableArrayList.clear();
                for (cb.n nVar4 : list) {
                    nVar4.h(appsEdgeFolderViewModel.P0());
                    if ((appsEdgeFolderViewModel.f7757f1 && ModelFeature.Companion.isFoldModel()) != false) {
                        IconItem iconItemD = nVar4.d();
                        boolean zIsCoverState = appsEdgeFolderViewModel.K0.isCoverState(true);
                        k.m(iconItemD, ParserConstants.TAG_ITEM);
                        if ((iconItemD instanceof PairAppsItem) && ((PairAppsItem) iconItemD).getChildren().size() == 3) {
                            if (zIsCoverState) {
                                iconItemD.getIconState().setValue(IconState.DISABLED);
                            } else {
                                iconItemD.getIconState().setValue(IconState.NONE);
                            }
                        }
                    }
                    observableArrayList.add(nVar4);
                }
                appsEdgeFolderViewModel.f13075l.setValue(Boxing.boxBoolean(false));
                appsEdgeFolderViewModel.Y0(false);
                LogTagBuildersKt.info(appsEdgeFolderViewModel, "load folder items success : id=" + i6 + " size=" + observableArrayList.size());
                for (cb.n nVar5 : observableArrayList) {
                    if (nVar5.e() > iE) {
                        iE = nVar5.e();
                    }
                }
                if (iE > observableArrayList.size() - 1) {
                    LogTagBuildersKt.info(appsEdgeFolderViewModel, "checkAndUpdateEmptyItem: remove empty cell");
                    appsEdgeFolderViewModel.j1(true, true);
                }
                for (cb.n nVar6 : observableArrayList) {
                    if ((nVar6.d() instanceof AppItem) && nVar6.d().getLabel().getValue() == null) {
                        appsEdgeFolderViewModel.f7760x0.c(nVar6, "");
                    }
                }
            } else if (outcome instanceof Outcome.Failure) {
                appsEdgeFolderViewModel.f13075l.setValue(Boxing.boxBoolean(false));
                LogTagBuildersKt.errorInfo(appsEdgeFolderViewModel, "load folder items failed : id=" + i6 + " " + ((Outcome.Failure) outcome).getE());
            } else if (!(outcome instanceof Outcome.Progress)) {
                boolean z9 = outcome instanceof Outcome.PartialComplete;
            }
        }
        return nVar;
    }
}

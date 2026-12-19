package fd;

import android.view.View;
import com.google.api.client.http.HttpStatusCodes;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.source.entity.AddToStackedWidgetEventData;
import com.honeyspace.sdk.source.entity.WidgetItem;
import com.honeyspace.ui.common.widget.HoneyAppWidgetHostView;
import com.honeyspace.ui.honeypots.stackedwidget.presentation.StackedWidgetFastRecyclerView;
import com.honeyspace.ui.honeypots.stackedwidget.viewmodel.StackedWidgetViewModel;
import java.util.ArrayList;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.DelayKt;
import kotlinx.coroutines.Job;

/* JADX INFO: loaded from: classes2.dex */
public final class k0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f11090e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f11091h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f11092i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ v0 f11093j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k0(v0 v0Var, Continuation continuation) {
        super(2, continuation);
        this.f11093j = v0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        k0 k0Var = new k0(this.f11093j, continuation);
        k0Var.f11092i = obj;
        return k0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((k0) create((AddToStackedWidgetEventData) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        AddToStackedWidgetEventData addToStackedWidgetEventData;
        int iMax;
        mm.n nVar;
        Object next;
        StackedWidgetFastRecyclerView stackedWidgetFastRecyclerView;
        int i6;
        bd.c cVar;
        StackedWidgetFastRecyclerView stackedWidgetFastRecyclerView2;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = this.f11091h;
        mm.n nVar2 = mm.n.f17980a;
        v0 v0Var = this.f11093j;
        if (i10 != 0) {
            if (i10 == 1) {
                iMax = this.f11090e;
                addToStackedWidgetEventData = (AddToStackedWidgetEventData) this.f11092i;
                uh.a.l0(obj);
                nVar = nVar2;
            } else {
                if (i10 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                i6 = this.f11090e;
                uh.a.l0(obj);
                nVar = nVar2;
            }
            cVar = v0Var.f11150r;
            if (cVar != null && (stackedWidgetFastRecyclerView2 = cVar.f3756h) != null) {
                stackedWidgetFastRecyclerView2.resetScroll();
            }
            v0Var.h(i6 + 1, HttpStatusCodes.STATUS_CODE_BAD_REQUEST);
            return nVar;
        }
        uh.a.l0(obj);
        addToStackedWidgetEventData = (AddToStackedWidgetEventData) this.f11092i;
        if (!v0Var.e().j()) {
            LogTagBuildersKt.info(v0Var, "Can't Add Item. Item count max");
            return nVar2;
        }
        if (v0Var.e().f7150x.isEmpty()) {
            LogTagBuildersKt.info(v0Var, "Can't Add Item. There is no Item");
            v0Var.e().v();
            return nVar2;
        }
        if (addToStackedWidgetEventData.getId() != v0Var.getHoneyData().getId()) {
            return nVar2;
        }
        LogTagBuildersKt.info(v0Var, "id=" + addToStackedWidgetEventData.getId() + " AddToStackedWidget - fromState: " + addToStackedWidgetEventData.getFromState() + ", fromContainerId: " + addToStackedWidgetEventData.getFromContainerId());
        bd.c cVar2 = v0Var.f11150r;
        iMax = Integer.max((cVar2 == null || (stackedWidgetFastRecyclerView = cVar2.f3756h) == null) ? 0 : stackedWidgetFastRecyclerView.getCurrentPage(), 0);
        HoneyState fromState = addToStackedWidgetEventData.getFromState();
        boolean z2 = (fromState instanceof HomeScreen.Normal) || ((fromState instanceof HomeScreen.StackedWidgetEdit) && addToStackedWidgetEventData.getFromContainerId() != v0Var.getHoneyData().getId());
        StackedWidgetViewModel stackedWidgetViewModelE = v0Var.e();
        View view = addToStackedWidgetEventData.getView();
        WidgetItem widgetItem = addToStackedWidgetEventData.getWidgetItem();
        int i11 = iMax + 1;
        if (widgetItem != null) {
            ArrayList arrayList = stackedWidgetViewModelE.w;
            Iterator it = arrayList.iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
            } while (!(((cd.e) next).f4532a.f4536h == widgetItem.getAppWidgetId()));
            if (next != null) {
                LogTagBuildersKt.info(stackedWidgetViewModelE, "Id=" + stackedWidgetViewModelE.f7145r + ", failed addWidget appWidgetId Duplication appWidgetId=" + widgetItem.getAppWidgetId());
                nVar = nVar2;
            } else {
                LogTagBuildersKt.info(stackedWidgetViewModelE, "addWidget - item: " + widgetItem + ", rank: " + i11 + ", isTempItem: " + z2);
                int id2 = widgetItem.getId();
                int appWidgetId = widgetItem.getAppWidgetId();
                String component = widgetItem.getComponent();
                cd.g gVar = stackedWidgetViewModelE.f7146s;
                int spanX = gVar != null ? gVar.f4546b : widgetItem.getSpanX();
                cd.g gVar2 = stackedWidgetViewModelE.f7146s;
                nVar = nVar2;
                cd.f fVar = new cd.f(id2, appWidgetId, component, spanX, gVar2 != null ? gVar2.f4547c : widgetItem.getSpanY(), widgetItem.getUser(), i11, 0, z2, 128);
                if (view instanceof HoneyAppWidgetHostView) {
                    ((HoneyAppWidgetHostView) view).setContainerItemId(stackedWidgetViewModelE.f7145r);
                }
                stackedWidgetViewModelE.c(i11, view, fVar);
                if (!z2) {
                    ((ad.e) stackedWidgetViewModelE.f7129h).c(fVar, stackedWidgetViewModelE.f7145r);
                }
                if (arrayList.size() >= 2) {
                    SALogging.insertEventLog$default(stackedWidgetViewModelE.f7139m, stackedWidgetViewModelE.f7126e, SALogging.Constants.Screen.EDIT_STACKED_WIDGETS, SALogging.Constants.Event.STACKED_WIDGET_ADDWIDGET, 0L, "1", null, 40, null);
                }
            }
        } else {
            nVar = nVar2;
            stackedWidgetViewModelE.getClass();
        }
        View view2 = addToStackedWidgetEventData.getView();
        if (view2 != null) {
            view2.setVisibility(0);
        }
        Job jobJ = v0Var.j();
        this.f11092i = addToStackedWidgetEventData;
        this.f11090e = iMax;
        this.f11091h = 1;
        if (jobJ.join(this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        v0Var.c(v0Var.f11142j);
        if (addToStackedWidgetEventData.getShouldOpenEdit()) {
            v0Var.f(false);
            return nVar;
        }
        this.f11092i = null;
        this.f11090e = iMax;
        this.f11091h = 2;
        if (DelayKt.delay(100L, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        i6 = iMax;
        cVar = v0Var.f11150r;
        if (cVar != null) {
            stackedWidgetFastRecyclerView2.resetScroll();
        }
        v0Var.h(i6 + 1, HttpStatusCodes.STATUS_CODE_BAD_REQUEST);
        return nVar;
    }
}

package pf;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.source.entity.AddToStackedWidgetEventData;
import com.honeyspace.sdk.source.entity.WidgetItem;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class a0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f20001e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f20002h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f20003i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ int f20004j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ int f20005k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ WidgetItem f20006l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a0(WorkspaceViewModel workspaceViewModel, int i6, int i10, int i11, WidgetItem widgetItem, Continuation continuation) {
        super(2, continuation);
        this.f20002h = workspaceViewModel;
        this.f20003i = i6;
        this.f20004j = i10;
        this.f20005k = i11;
        this.f20006l = widgetItem;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new a0(this.f20002h, this.f20003i, this.f20004j, this.f20005k, this.f20006l, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((a0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object next;
        lf.i0 i0Var;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f20001e;
        if (i6 == 0) {
            uh.a.l0(obj);
            WorkspaceViewModel workspaceViewModel = this.f20002h;
            Iterator<T> it = workspaceViewModel.f7578e0.iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
                i0Var = (lf.i0) next;
            } while (!(i0Var.isStackedWidgetItem() && i0Var.c() == this.f20003i && i0Var.d() == this.f20004j && i0Var.e() == this.f20005k));
            lf.i0 i0Var2 = (lf.i0) next;
            if (i0Var2 != null) {
                WidgetItem widgetItem = this.f20006l;
                LogTagBuildersKt.info(workspaceViewModel, "addToStackedWidget stackedWidget=" + i0Var2);
                MutableSharedFlow event = HoneySharedDataKt.getEvent(workspaceViewModel.f7600n, "AddToStackedWidget");
                if (event != null) {
                    AddToStackedWidgetEventData addToStackedWidgetEventData = new AddToStackedWidgetEventData(i0Var2.getId(), null, widgetItem, false, null, 0, 48, null);
                    this.f20001e = 1;
                    if (event.emit(addToStackedWidgetEventData, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return mm.n.f17980a;
    }
}

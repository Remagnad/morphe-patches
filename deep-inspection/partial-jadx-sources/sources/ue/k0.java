package ue;

import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;

/* JADX INFO: loaded from: classes2.dex */
public final class k0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f23894e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ List f23895h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ TaskListViewModel f23896i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ int f23897j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k0(List list, TaskListViewModel taskListViewModel, int i6, Continuation continuation) {
        super(2, continuation);
        this.f23895h = list;
        this.f23896i = taskListViewModel;
        this.f23897j = i6;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new k0(this.f23895h, this.f23896i, this.f23897j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((k0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        mm.n nVar;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f23894e;
        mm.n nVar2 = mm.n.f17980a;
        if (i6 == 0) {
            uh.a.l0(obj);
            TaskListViewModel taskListViewModel = this.f23896i;
            List list = this.f23895h;
            if (list != null) {
                TaskListViewModel.a(taskListViewModel, list);
                nVar = nVar2;
            } else {
                nVar = null;
            }
            if (nVar == null) {
                ce.l lVar = (ce.l) taskListViewModel.f7316e;
                lVar.getClass();
                Flow flowFlowOn = FlowKt.flowOn(FlowKt.flow(new ce.k(lVar, true, null)), lVar.f4598b);
                j0 j0Var = new j0(this.f23897j, taskListViewModel);
                this.f23894e = 1;
                if (flowFlowOn.collect(j0Var, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return nVar2;
    }
}

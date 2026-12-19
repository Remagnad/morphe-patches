package ue;

import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import java.util.function.Consumer;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;

/* JADX INFO: loaded from: classes2.dex */
public final class i0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f23875e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f23876h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ TaskListViewModel f23877i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ int f23878j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ Consumer f23879k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i0(TaskListViewModel taskListViewModel, int i6, Consumer consumer, Continuation continuation) {
        super(2, continuation);
        this.f23877i = taskListViewModel;
        this.f23878j = i6;
        this.f23879k = consumer;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        i0 i0Var = new i0(this.f23877i, this.f23878j, this.f23879k, continuation);
        i0Var.f23876h = obj;
        return i0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((i0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f23875e;
        if (i6 == 0) {
            uh.a.l0(obj);
            CoroutineScope coroutineScope = (CoroutineScope) this.f23876h;
            TaskListViewModel taskListViewModel = this.f23877i;
            ce.l lVar = (ce.l) taskListViewModel.f7316e;
            lVar.getClass();
            Flow flowFlowOn = FlowKt.flowOn(FlowKt.flow(new ce.k(lVar, true, null)), lVar.f4598b);
            h0 h0Var = new h0(coroutineScope, taskListViewModel, this.f23878j, this.f23879k);
            this.f23875e = 1;
            if (flowFlowOn.collect(h0Var, this) == coroutine_suspended) {
                return coroutine_suspended;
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

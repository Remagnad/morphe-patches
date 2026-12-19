package bf;

import androidx.lifecycle.ViewModelKt;
import com.honeyspace.ui.honeypots.taskswitcher.viewmodel.TaskSwitcherViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.flow.FlowKt;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends SuspendLambda implements e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f3802e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ TaskSwitcherViewModel f3803h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a(TaskSwitcherViewModel taskSwitcherViewModel, Continuation continuation) {
        super(2, continuation);
        this.f3803h = taskSwitcherViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new a(this.f3803h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((a) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f3802e;
        n nVar = n.f17980a;
        TaskSwitcherViewModel taskSwitcherViewModel = this.f3803h;
        if (i6 != 0) {
            if (i6 == 1) {
                uh.a.l0(obj);
            } else {
                if (i6 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
        }
        uh.a.l0(obj);
        taskSwitcherViewModel.f7376i.clear();
        we.c cVar = (we.c) taskSwitcherViewModel.f7374e;
        cVar.getClass();
        Job jobLaunchIn = FlowKt.launchIn(FlowKt.onEach(FlowKt.flow(new we.a(cVar, null)), new b(taskSwitcherViewModel, null)), ViewModelKt.getViewModelScope(taskSwitcherViewModel));
        this.f3802e = 1;
        if (jobLaunchIn.join(this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        this.f3802e = 2;
        Object objCollect = ((we.c) taskSwitcherViewModel.f7374e).f25017i.collect(new q4.e(26, taskSwitcherViewModel), this);
        if (objCollect != IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
            objCollect = nVar;
        }
        return objCollect == coroutine_suspended ? coroutine_suspended : nVar;
    }
}

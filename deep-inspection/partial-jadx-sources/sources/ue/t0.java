package ue;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class t0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ TaskListViewModel f23961e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public t0(TaskListViewModel taskListViewModel, Continuation continuation) {
        super(2, continuation);
        this.f23961e = taskListViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new t0(this.f23961e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((t0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        TaskListViewModel taskListViewModel = this.f23961e;
        LogTagBuildersKt.info(taskListViewModel, "unregisterSensorListener: sensor = " + taskListViewModel.f7351x0);
        boolean z2 = taskListViewModel.f7353y0;
        mm.n nVar = mm.n.f17980a;
        if (!z2) {
            LogTagBuildersKt.info(taskListViewModel, "return: not registered");
            return nVar;
        }
        if (taskListViewModel.f7351x0 != null) {
            taskListViewModel.f7349w0.unregisterListener(taskListViewModel.f7355z0);
            taskListViewModel.f7353y0 = false;
        }
        return nVar;
    }
}

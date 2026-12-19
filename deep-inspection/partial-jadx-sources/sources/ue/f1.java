package ue;

import com.honeyspace.sdk.transition.ShellTransition;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class f1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f23849e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ TaskViewModel f23850h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ ShellTransition.TaskInfo f23851i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f1(TaskViewModel taskViewModel, ShellTransition.TaskInfo taskInfo, Continuation continuation) {
        super(2, continuation);
        this.f23850h = taskViewModel;
        this.f23851i = taskInfo;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new f1(this.f23850h, this.f23851i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((f1) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f23849e;
        if (i6 == 0) {
            uh.a.l0(obj);
            TaskViewModel taskViewModel = this.f23850h;
            taskViewModel.f7359j.startSplitTask(this.f23851i);
            CoroutineDispatcher coroutineDispatcher = taskViewModel.f7360k;
            e1 e1Var = new e1(taskViewModel, null);
            this.f23849e = 1;
            if (BuildersKt.withContext(coroutineDispatcher, e1Var, this) == coroutine_suspended) {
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

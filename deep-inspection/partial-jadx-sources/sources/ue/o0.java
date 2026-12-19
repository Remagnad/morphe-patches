package ue;

import com.android.systemui.shared.recents.model.Task;
import com.android.systemui.shared.system.ActivityManagerWrapper;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class o0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ List f23935e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ TaskListViewModel f23936h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public o0(List list, TaskListViewModel taskListViewModel, Continuation continuation) {
        super(2, continuation);
        this.f23935e = list;
        this.f23936h = taskListViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new o0(this.f23935e, this.f23936h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        o0 o0Var = (o0) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        o0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        for (Task task : this.f23935e) {
            LogTagBuildersKt.info(this.f23936h, "ActivityManagerService.removeTask, taskId = " + task.key.f4893id);
            ActivityManagerWrapper.getInstance().removeTask(task.key.f4893id);
        }
        return mm.n.f17980a;
    }
}

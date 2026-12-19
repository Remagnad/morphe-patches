package ue;

import android.hardware.Sensor;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class m0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ TaskListViewModel f23918e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public m0(TaskListViewModel taskListViewModel, Continuation continuation) {
        super(2, continuation);
        this.f23918e = taskListViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new m0(this.f23918e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((m0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        TaskListViewModel taskListViewModel = this.f23918e;
        LogTagBuildersKt.info(taskListViewModel, "registerSensorListener: sensor = " + taskListViewModel.f7351x0);
        boolean z2 = taskListViewModel.f7353y0;
        mm.n nVar = mm.n.f17980a;
        if (z2) {
            LogTagBuildersKt.info(taskListViewModel, "return: already registered");
            return nVar;
        }
        Sensor sensor = taskListViewModel.f7351x0;
        if (sensor != null) {
            taskListViewModel.f7349w0.registerListener(taskListViewModel.f7355z0, sensor, 1);
            taskListViewModel.f7353y0 = true;
        }
        return nVar;
    }
}

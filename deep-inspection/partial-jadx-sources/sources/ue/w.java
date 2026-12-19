package ue;

import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class w extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f23969e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ TaskListViewModel f23970h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public w(TaskListViewModel taskListViewModel, Continuation continuation) {
        super(2, continuation);
        this.f23970h = taskListViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        w wVar = new w(this.f23970h, continuation);
        wVar.f23969e = obj;
        return wVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        w wVar = (w) create((Integer) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        wVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Integer num = (Integer) this.f23969e;
        TaskListViewModel taskListViewModel = this.f23970h;
        boolean z2 = false;
        taskListViewModel.f7322i0.setValue(Boxing.boxBoolean(num != null && num.intValue() == 1));
        if (taskListViewModel.f7320h0 && gi.k.d(taskListViewModel.f7322i0.getValue(), Boxing.boxBoolean(true))) {
            z2 = true;
        }
        TaskListViewModel.b(taskListViewModel, z2);
        return mm.n.f17980a;
    }
}

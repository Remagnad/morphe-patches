package ue;

import com.honeyspace.common.ui.window.NavigationMode;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class a0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f23803e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ TaskListViewModel f23804h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a0(TaskListViewModel taskListViewModel, Continuation continuation) {
        super(2, continuation);
        this.f23804h = taskListViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        a0 a0Var = new a0(this.f23804h, continuation);
        a0Var.f23803e = obj;
        return a0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        a0 a0Var = (a0) create((Integer) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        a0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Integer num = (Integer) this.f23803e;
        NavigationMode.SIDE_BOTTOM_GESTURE.ordinal();
        if (num != null) {
            num.intValue();
        }
        TaskListViewModel taskListViewModel = this.f23804h;
        taskListViewModel.getClass();
        taskListViewModel.t();
        return mm.n.f17980a;
    }
}

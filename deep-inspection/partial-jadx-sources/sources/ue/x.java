package ue;

import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class x extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f23975e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ TaskListViewModel f23976h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public x(TaskListViewModel taskListViewModel, Continuation continuation) {
        super(2, continuation);
        this.f23976h = taskListViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        x xVar = new x(this.f23976h, continuation);
        xVar.f23975e = obj;
        return xVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        x xVar = (x) create((Integer) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        xVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Integer num;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Integer num2 = (Integer) this.f23975e;
        gi.k.k(num2, "null cannot be cast to non-null type kotlin.Int");
        int iIntValue = num2.intValue();
        TaskListViewModel taskListViewModel = this.f23976h;
        taskListViewModel.f7328l0.setValue((taskListViewModel.f7320h0 && gi.k.d(taskListViewModel.f7322i0.getValue(), Boxing.boxBoolean(true))) ? Boxing.boxInt(iIntValue) : Boxing.boxInt(taskListViewModel.f7326k0));
        taskListViewModel.f7336p0.setValue(Boxing.boxBoolean(taskListViewModel.f7320h0 && gi.k.d(taskListViewModel.f7324j0.getValue(), Boxing.boxBoolean(true)) && (num = (Integer) taskListViewModel.f7329m.get(TaskListViewModel.E0).getValue()) != null && num.intValue() == 1 && taskListViewModel.j()));
        return mm.n.f17980a;
    }
}

package ue;

import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class y extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ TaskListViewModel f23980e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public y(TaskListViewModel taskListViewModel, Continuation continuation) {
        super(2, continuation);
        this.f23980e = taskListViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new y(this.f23980e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        y yVar = (y) create((Integer) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        yVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        this.f23980e.t();
        return mm.n.f17980a;
    }
}

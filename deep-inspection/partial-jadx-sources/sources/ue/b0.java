package ue;

import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class b0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ boolean f23810e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ TaskListViewModel f23811h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b0(TaskListViewModel taskListViewModel, Continuation continuation) {
        super(2, continuation);
        this.f23811h = taskListViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        b0 b0Var = new b0(this.f23811h, continuation);
        b0Var.f23810e = ((Boolean) obj).booleanValue();
        return b0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        b0 b0Var = (b0) create(Boolean.valueOf(((Boolean) obj).booleanValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        b0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        boolean z2 = this.f23810e;
        TaskListViewModel taskListViewModel = this.f23811h;
        taskListViewModel.P.setValue(Boxing.boxBoolean(z2));
        taskListViewModel.R = z2;
        return mm.n.f17980a;
    }
}

package zd;

import com.honeyspace.ui.honeypots.taskbar.viewmodel.TaskbarViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class q extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ TaskbarViewModel f26379e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public q(TaskbarViewModel taskbarViewModel, Continuation continuation) {
        super(2, continuation);
        this.f26379e = taskbarViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new q(this.f26379e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        q qVar = (q) create(Boolean.valueOf(((Boolean) obj).booleanValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        qVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        TaskbarViewModel taskbarViewModel = this.f26379e;
        taskbarViewModel.D.setValue(Boxing.boxInt(taskbarViewModel.f7256m.getTaskbarHeight(taskbarViewModel.f7246e)));
        return mm.n.f17980a;
    }
}

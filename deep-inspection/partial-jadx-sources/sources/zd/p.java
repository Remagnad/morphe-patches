package zd;

import com.honeyspace.ui.honeypots.taskbar.viewmodel.TaskbarViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.MutableStateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class p extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f26377e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ TaskbarViewModel f26378h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public p(TaskbarViewModel taskbarViewModel, Continuation continuation) {
        super(2, continuation);
        this.f26378h = taskbarViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        p pVar = new p(this.f26378h, continuation);
        pVar.f26377e = obj;
        return pVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        p pVar = (p) create((Integer) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        pVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Integer num = (Integer) this.f26377e;
        TaskbarViewModel taskbarViewModel = this.f26378h;
        MutableStateFlow mutableStateFlow = taskbarViewModel.J;
        gi.k.j(num);
        mutableStateFlow.setValue(num);
        taskbarViewModel.Y.setValue(Boxing.boxBoolean(taskbarViewModel.i()));
        taskbarViewModel.k();
        return mm.n.f17980a;
    }
}

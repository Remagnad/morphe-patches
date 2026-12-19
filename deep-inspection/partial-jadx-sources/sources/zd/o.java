package zd;

import com.honeyspace.ui.honeypots.taskbar.viewmodel.TaskbarViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.MutableStateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class o extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f26375e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ TaskbarViewModel f26376h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public o(TaskbarViewModel taskbarViewModel, Continuation continuation) {
        super(2, continuation);
        this.f26376h = taskbarViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        o oVar = new o(this.f26376h, continuation);
        oVar.f26375e = obj;
        return oVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        o oVar = (o) create((Integer) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        oVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Integer num = (Integer) this.f26375e;
        TaskbarViewModel taskbarViewModel = this.f26376h;
        MutableStateFlow mutableStateFlow = taskbarViewModel.V;
        gi.k.j(num);
        mutableStateFlow.setValue(num);
        taskbarViewModel.Y.setValue(Boxing.boxBoolean(taskbarViewModel.i()));
        taskbarViewModel.k();
        return mm.n.f17980a;
    }
}

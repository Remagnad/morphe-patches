package zd;

import com.honeyspace.ui.honeypots.taskbar.viewmodel.TaskbarViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.MutableStateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f26356e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ TaskbarViewModel f26357h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(TaskbarViewModel taskbarViewModel, Continuation continuation) {
        super(2, continuation);
        this.f26357h = taskbarViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        d dVar = new d(this.f26357h, continuation);
        dVar.f26356e = obj;
        return dVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        d dVar = (d) create((Integer) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        dVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Integer num = (Integer) this.f26356e;
        MutableStateFlow mutableStateFlow = this.f26357h.N;
        gi.k.j(num);
        mutableStateFlow.setValue(num);
        return mm.n.f17980a;
    }
}

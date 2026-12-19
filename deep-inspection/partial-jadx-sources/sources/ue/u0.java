package ue;

import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableStateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class u0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f23964e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ TaskListViewModel f23965h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ mm.f f23966i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public u0(TaskListViewModel taskListViewModel, mm.f fVar, Continuation continuation) {
        super(2, continuation);
        this.f23965h = taskListViewModel;
        this.f23966i = fVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new u0(this.f23965h, this.f23966i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((u0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f23964e;
        if (i6 == 0) {
            uh.a.l0(obj);
            MutableStateFlow mutableStateFlow = this.f23965h.K;
            mm.f fVar = this.f23966i;
            mm.f fVar2 = new mm.f(fVar.f17966e, fVar.f17967h);
            this.f23964e = 1;
            if (mutableStateFlow.emit(fVar2, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return mm.n.f17980a;
    }
}

package xd;

import com.honeyspace.sdk.source.entity.TaskbarEvent;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class j extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f25523e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f25524h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ k f25525i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j(k kVar, Continuation continuation) {
        super(2, continuation);
        this.f25525i = kVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        j jVar = new j(this.f25525i, continuation);
        jVar.f25524h = obj;
        return jVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((j) create((TaskbarEvent) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f25523e;
        if (i6 == 0) {
            uh.a.l0(obj);
            TaskbarEvent taskbarEvent = (TaskbarEvent) this.f25524h;
            if (taskbarEvent instanceof TaskbarEvent.SystemUiStateChanged ? true : taskbarEvent instanceof TaskbarEvent.NavButtonsDarkIntensityChanged ? true : taskbarEvent instanceof TaskbarEvent.HandleNavigationBarEvent ? true : taskbarEvent instanceof TaskbarEvent.OnRotationProposal ? true : taskbarEvent instanceof TaskbarEvent.NotifyPayInfo ? true : taskbarEvent instanceof TaskbarEvent.Disable ? true : taskbarEvent instanceof TaskbarEvent.OnSystemBarAttributesChanged) {
                MutableSharedFlow mutableSharedFlow = this.f25525i.f25529h;
                this.f25523e = 1;
                if (mutableSharedFlow.emit(taskbarEvent, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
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

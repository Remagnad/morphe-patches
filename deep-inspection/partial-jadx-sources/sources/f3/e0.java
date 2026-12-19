package f3;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.ContinuationInterceptor;
import kotlin.coroutines.CoroutineContext;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CancellableContinuation;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Job;

/* JADX INFO: loaded from: classes.dex */
public final class e0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f10189e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f10190h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ CancellableContinuation f10191i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ Job f10192j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e0(CancellableContinuation cancellableContinuation, Job job, Continuation continuation) {
        super(2, continuation);
        this.f10191i = cancellableContinuation;
        this.f10192j = job;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        e0 e0Var = new e0(this.f10191i, this.f10192j, continuation);
        e0Var.f10190h = obj;
        return e0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((e0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f10189e;
        if (i6 == 0) {
            uh.a.l0(obj);
            CoroutineContext.Element element = ((CoroutineScope) this.f10190h).getCoroutineContext().get(ContinuationInterceptor.Key);
            gi.k.j(element);
            this.f10191i.resumeWith(element);
            this.f10189e = 1;
            if (this.f10192j.join(this) == coroutine_suspended) {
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

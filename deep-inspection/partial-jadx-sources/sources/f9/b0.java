package f9;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes.dex */
public final class b0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f10438e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ c0 f10439h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ String f10440i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b0(c0 c0Var, String str, Continuation continuation) {
        super(2, continuation);
        this.f10439h = c0Var;
        this.f10440i = str;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new b0(this.f10439h, this.f10440i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((b0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f10438e;
        if (i6 == 0) {
            uh.a.l0(obj);
            MutableSharedFlow mutableSharedFlow = this.f10439h.f10463m;
            this.f10438e = 1;
            if (mutableSharedFlow.emit(this.f10440i, this) == coroutine_suspended) {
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

package nb;

import com.honeyspace.sdk.HoneySharedDataKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class g extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f18147e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ l f18148h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g(l lVar, Continuation continuation) {
        super(2, continuation);
        this.f18148h = lVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new g(this.f18148h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((g) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f18147e;
        n nVar = n.f17980a;
        if (i6 == 0) {
            uh.a.l0(obj);
            MutableSharedFlow event = HoneySharedDataKt.getEvent(this.f18148h.f18158e, "TaskbarLongClickEvent");
            if (event != null) {
                this.f18147e = 1;
                if (event.emit(nVar, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return nVar;
    }
}

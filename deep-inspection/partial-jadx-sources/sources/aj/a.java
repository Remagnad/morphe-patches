package aj;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import ti.w;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f452e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ n f453h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ cb.n f454i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a(n nVar, cb.n nVar2, Continuation continuation) {
        super(2, continuation);
        this.f453h = nVar;
        this.f454i = nVar2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new a(this.f453h, this.f454i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((a) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f452e;
        if (i6 == 0) {
            uh.a.l0(obj);
            w wVar = this.f453h.f503i;
            int id2 = this.f454i.d().getId();
            this.f452e = 1;
            if (wVar.i(id2, this) == coroutine_suspended) {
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

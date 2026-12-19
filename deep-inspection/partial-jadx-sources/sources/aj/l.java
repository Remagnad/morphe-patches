package aj;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import ti.w;

/* JADX INFO: loaded from: classes2.dex */
public final class l extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f492e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ n f493h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f494i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ int f495j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ int f496k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l(n nVar, int i6, int i10, int i11, Continuation continuation) {
        super(2, continuation);
        this.f493h = nVar;
        this.f494i = i6;
        this.f495j = i10;
        this.f496k = i11;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new l(this.f493h, this.f494i, this.f495j, this.f496k, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((l) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f492e;
        if (i6 == 0) {
            uh.a.l0(obj);
            w wVar = this.f493h.f503i;
            this.f492e = 1;
            if (wVar.t(this.f494i, this.f495j, this.f496k, this) == coroutine_suspended) {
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

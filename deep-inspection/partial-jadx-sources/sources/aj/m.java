package aj;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import ti.w;

/* JADX INFO: loaded from: classes2.dex */
public final class m extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f497e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ n f498h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f499i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ String f500j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public m(n nVar, int i6, String str, Continuation continuation) {
        super(2, continuation);
        this.f498h = nVar;
        this.f499i = i6;
        this.f500j = str;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new m(this.f498h, this.f499i, this.f500j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((m) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f497e;
        if (i6 == 0) {
            uh.a.l0(obj);
            w wVar = this.f498h.f503i;
            this.f497e = 1;
            if (wVar.v(this.f499i, this.f500j, this) == coroutine_suspended) {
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

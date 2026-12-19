package s9;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class k0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f22208e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ um.f f22209h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f22210i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ Object f22211j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k0(um.f fVar, int i6, Object obj, Continuation continuation) {
        super(2, continuation);
        this.f22209h = fVar;
        this.f22210i = i6;
        this.f22211j = obj;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new k0(this.f22209h, this.f22210i, this.f22211j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((k0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f22208e;
        if (i6 == 0) {
            uh.a.l0(obj);
            Integer numBoxInt = Boxing.boxInt(this.f22210i);
            this.f22208e = 1;
            obj = this.f22209h.invoke(numBoxInt, this.f22211j, this);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return obj;
    }
}

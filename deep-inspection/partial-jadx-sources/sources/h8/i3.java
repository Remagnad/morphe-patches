package h8;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineDispatcher;

/* JADX INFO: loaded from: classes.dex */
public final class i3 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f12840e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f12841h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ j3 f12842i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i3(j3 j3Var, Continuation continuation) {
        super(2, continuation);
        this.f12842i = j3Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        i3 i3Var = new i3(this.f12842i, continuation);
        i3Var.f12841h = obj;
        return i3Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((i3) create((Integer) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f12840e;
        if (i6 == 0) {
            uh.a.l0(obj);
            Integer num = (Integer) this.f12841h;
            j3 j3Var = this.f12842i;
            CoroutineDispatcher coroutineDispatcher = j3Var.f12844h;
            h3 h3Var = new h3(j3Var, num, null);
            this.f12840e = 1;
            if (BuildersKt.withContext(coroutineDispatcher, h3Var, this) == coroutine_suspended) {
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

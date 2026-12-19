package ie;

import com.honeyspace.sdk.HoneySharedDataKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableStateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class b1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f14318e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ q1 f14319h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b1(q1 q1Var, Continuation continuation) {
        super(2, continuation);
        this.f14319h = q1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new b1(this.f14319h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((b1) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f14318e;
        if (i6 == 0) {
            uh.a.l0(obj);
            q1 q1Var = this.f14319h;
            MutableStateFlow state = HoneySharedDataKt.getState(q1Var.f14438e, "IsNewDex");
            if (state == null) {
                return mm.n.f17980a;
            }
            q4.e eVar = new q4.e(20, q1Var);
            this.f14318e = 1;
            if (state.collect(eVar, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        throw new androidx.fragment.app.y();
    }
}

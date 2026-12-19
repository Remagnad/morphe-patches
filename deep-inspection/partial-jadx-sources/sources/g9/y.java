package g9;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Deferred;

/* JADX INFO: loaded from: classes.dex */
public final class y extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f12046e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ v f12047h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ f0 f12048i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public y(v vVar, f0 f0Var, Continuation continuation) {
        super(2, continuation);
        this.f12047h = vVar;
        this.f12048i = f0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new y(this.f12047h, this.f12048i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((y) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f12046e;
        if (i6 == 0) {
            uh.a.l0(obj);
            v vVar = this.f12047h;
            Deferred deferredAsync$default = BuildersKt__Builders_commonKt.async$default(vVar.f12008c, null, null, new x(vVar, this.f12048i, null), 3, null);
            this.f12046e = 1;
            obj = deferredAsync$default.await(this);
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

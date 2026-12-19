package g9;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowCollector;

/* JADX INFO: loaded from: classes.dex */
public final class e0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f11722e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f11723h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Flow f11724i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ f0 f11725j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ v f11726k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e0(Flow flow, f0 f0Var, v vVar, Continuation continuation) {
        super(2, continuation);
        this.f11724i = flow;
        this.f11725j = f0Var;
        this.f11726k = vVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        e0 e0Var = new e0(this.f11724i, this.f11725j, this.f11726k, continuation);
        e0Var.f11723h = obj;
        return e0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((e0) create((FlowCollector) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f11722e;
        if (i6 == 0) {
            uh.a.l0(obj);
            d0 d0Var = new d0(this.f11725j, this.f11726k, (FlowCollector) this.f11723h);
            this.f11722e = 1;
            if (this.f11724i.collect(d0Var, this) == coroutine_suspended) {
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

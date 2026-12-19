package g1;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.FlowCollector;
import kotlinx.coroutines.flow.FlowKt;

/* JADX INFO: loaded from: classes.dex */
public final class x extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f11544e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f11545h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ k0 f11546i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public x(k0 k0Var, Continuation continuation) {
        super(2, continuation);
        this.f11546i = k0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        x xVar = new x(this.f11546i, continuation);
        xVar.f11545h = obj;
        return xVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((x) create((FlowCollector) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) throws Throwable {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f11544e;
        if (i6 == 0) {
            uh.a.l0(obj);
            FlowCollector flowCollector = (FlowCollector) this.f11545h;
            k0 k0Var = this.f11546i;
            l0 l0Var = (l0) k0Var.f11505h.getValue();
            if (!(l0Var instanceof c)) {
                k0Var.f11507j.y(new n(l0Var));
            }
            w wVar = new w(FlowKt.dropWhile(k0Var.f11505h, new t(l0Var, null)), 0);
            this.f11544e = 1;
            if (FlowKt.emitAll(flowCollector, wVar, this) == coroutine_suspended) {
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

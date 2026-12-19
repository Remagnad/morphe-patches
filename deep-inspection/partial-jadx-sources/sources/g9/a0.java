package g9;

import android.util.Log;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.JobKt;
import kotlinx.coroutines.flow.FlowCollector;

/* JADX INFO: loaded from: classes.dex */
public final class a0 extends SuspendLambda implements um.f {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f11640e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ FlowCollector f11641h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Throwable f11642i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ f0 f11643j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a0(f0 f0Var, Continuation continuation) {
        super(3, continuation);
        this.f11643j = f0Var;
    }

    @Override // um.f
    public final Object invoke(Object obj, Object obj2, Object obj3) {
        a0 a0Var = new a0(this.f11643j, (Continuation) obj3);
        a0Var.f11641h = (FlowCollector) obj;
        a0Var.f11642i = (Throwable) obj2;
        return a0Var.invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f11640e;
        if (i6 == 0) {
            uh.a.l0(obj);
            FlowCollector flowCollector = this.f11641h;
            Throwable th2 = this.f11642i;
            f0 f0Var = this.f11643j;
            String str = f0Var.f11734i;
            StringBuilder sb2 = new StringBuilder("query: canceled ");
            String str2 = f0Var.f11732e;
            sb2.append(str2);
            sb2.append(" ");
            sb2.append(th2);
            Log.e(str, sb2.toString());
            if (JobKt.isActive(getContext())) {
                c9.v0 v0Var = new c9.v0(str2, f0Var.b());
                this.f11641h = null;
                this.f11640e = 1;
                if (flowCollector.emit(v0Var, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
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

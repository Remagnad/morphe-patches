package ce;

import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.FlowCollector;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class k extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f4593e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f4594h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ l f4595i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ boolean f4596j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k(l lVar, boolean z2, Continuation continuation) {
        super(2, continuation);
        this.f4595i = lVar;
        this.f4596j = z2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        k kVar = new k(this.f4595i, this.f4596j, continuation);
        kVar.f4594h = obj;
        return kVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((k) create((FlowCollector) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f4593e;
        if (i6 == 0) {
            uh.a.l0(obj);
            FlowCollector flowCollector = (FlowCollector) this.f4594h;
            List listA = l.a(this.f4595i);
            this.f4593e = 1;
            if (flowCollector.emit(listA, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return n.f17980a;
    }
}

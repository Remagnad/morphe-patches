package f3;

import java.util.concurrent.Callable;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.flow.FlowCollector;

/* JADX INFO: loaded from: classes.dex */
public final class h extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f10210e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f10211h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ boolean f10212i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ d0 f10213j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ String[] f10214k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ Callable f10215l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h(boolean z2, d0 d0Var, String[] strArr, Callable callable, Continuation continuation) {
        super(2, continuation);
        this.f10212i = z2;
        this.f10213j = d0Var;
        this.f10214k = strArr;
        this.f10215l = callable;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        h hVar = new h(this.f10212i, this.f10213j, this.f10214k, this.f10215l, continuation);
        hVar.f10211h = obj;
        return hVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((h) create((FlowCollector) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f10210e;
        if (i6 == 0) {
            uh.a.l0(obj);
            g gVar = new g(this.f10212i, this.f10213j, (FlowCollector) this.f10211h, this.f10214k, this.f10215l, null);
            this.f10210e = 1;
            if (CoroutineScopeKt.coroutineScope(gVar, this) == coroutine_suspended) {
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

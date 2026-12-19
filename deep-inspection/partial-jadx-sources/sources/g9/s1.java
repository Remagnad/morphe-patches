package g9;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableStateFlow;

/* JADX INFO: loaded from: classes.dex */
public final class s1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f11969e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f11970h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ u1 f11971i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ kotlin.jvm.internal.z f11972j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ v f11973k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public s1(u1 u1Var, kotlin.jvm.internal.z zVar, v vVar, Continuation continuation) {
        super(2, continuation);
        this.f11971i = u1Var;
        this.f11972j = zVar;
        this.f11973k = vVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        s1 s1Var = new s1(this.f11971i, this.f11972j, this.f11973k, continuation);
        s1Var.f11970h = obj;
        return s1Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((s1) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f11969e;
        if (i6 == 0) {
            uh.a.l0(obj);
            CoroutineScope coroutineScope = (CoroutineScope) this.f11970h;
            u1 u1Var = this.f11971i;
            MutableStateFlow mutableStateFlow = u1Var.f11998n.f10696a;
            r1 r1Var = new r1(u1Var, this.f11972j, this.f11973k, coroutineScope);
            this.f11969e = 1;
            if (mutableStateFlow.collect(r1Var, this) == coroutine_suspended) {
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

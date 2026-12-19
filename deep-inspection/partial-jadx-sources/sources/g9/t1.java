package g9;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Job;

/* JADX INFO: loaded from: classes.dex */
public final class t1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f11983e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f11984h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ u1 f11985i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ kotlin.jvm.internal.z f11986j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ v f11987k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public t1(u1 u1Var, kotlin.jvm.internal.z zVar, v vVar, Continuation continuation) {
        super(2, continuation);
        this.f11985i = u1Var;
        this.f11986j = zVar;
        this.f11987k = vVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        t1 t1Var = new t1(this.f11985i, this.f11986j, this.f11987k, continuation);
        t1Var.f11984h = obj;
        return t1Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((t1) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f11983e;
        if (i6 == 0) {
            uh.a.l0(obj);
            Job jobLaunch$default = BuildersKt__Builders_commonKt.launch$default((CoroutineScope) this.f11984h, null, null, new s1(this.f11985i, this.f11986j, this.f11987k, null), 3, null);
            this.f11983e = 1;
            if (jobLaunch$default.join(this) == coroutine_suspended) {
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

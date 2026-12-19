package hc;

import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Job;

/* JADX INFO: loaded from: classes2.dex */
public final class d3 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f13243e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f13244h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ k3 f13245i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ mm.f f13246j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d3(k3 k3Var, mm.f fVar, Continuation continuation) {
        super(2, continuation);
        this.f13245i = k3Var;
        this.f13246j = fVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        d3 d3Var = new d3(this.f13245i, this.f13246j, continuation);
        d3Var.f13244h = obj;
        return d3Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((d3) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f13243e;
        k3 k3Var = this.f13245i;
        if (i6 == 0) {
            uh.a.l0(obj);
            Job jobLaunch$default = BuildersKt__Builders_commonKt.launch$default((CoroutineScope) this.f13244h, null, null, new c3(k3Var, this.f13246j, null), 3, null);
            this.f13243e = 1;
            if (jobLaunch$default.join(this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        k3Var.c((List) k3Var.d().B.getValue(), false);
        return mm.n.f17980a;
    }
}

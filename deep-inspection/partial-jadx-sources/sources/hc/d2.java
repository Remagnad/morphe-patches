package hc;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class d2 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public kotlin.jvm.internal.z f13239e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f13240h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ kotlin.jvm.internal.z f13241i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ i2 f13242j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d2(kotlin.jvm.internal.z zVar, i2 i2Var, Continuation continuation) {
        super(2, continuation);
        this.f13241i = zVar;
        this.f13242j = i2Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new d2(this.f13241i, this.f13242j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((d2) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        kotlin.jvm.internal.z zVar;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f13240h;
        if (i6 == 0) {
            uh.a.l0(obj);
            cc.f fVar = this.f13242j.f13337l;
            kotlin.jvm.internal.z zVar2 = this.f13241i;
            this.f13239e = zVar2;
            this.f13240h = 1;
            obj = fVar.f(this);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            zVar = zVar2;
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            zVar = this.f13239e;
            uh.a.l0(obj);
        }
        zVar.f16619e = obj;
        return mm.n.f17980a;
    }
}

package hj;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.DelayKt;

/* JADX INFO: loaded from: classes2.dex */
public final class n extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f13775e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ int f13776h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ z f13777i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n(z zVar, Continuation continuation) {
        super(2, continuation);
        this.f13777i = zVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        n nVar = new n(this.f13777i, continuation);
        nVar.f13776h = ((Number) obj).intValue();
        return nVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((n) create(Integer.valueOf(((Number) obj).intValue()), (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        int i6;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = this.f13775e;
        if (i10 == 0) {
            uh.a.l0(obj);
            int i11 = this.f13776h;
            this.f13776h = i11;
            this.f13775e = 1;
            if (DelayKt.delay(300L, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            i6 = i11;
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            i6 = this.f13776h;
            uh.a.l0(obj);
        }
        z.d(this.f13777i, i6);
        return mm.n.f17980a;
    }
}

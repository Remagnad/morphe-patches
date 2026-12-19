package g1;

import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes.dex */
public final class d extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f11445e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f11446h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ List f11447i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(List list, Continuation continuation) {
        super(2, continuation);
        this.f11447i = list;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        d dVar = new d(this.f11447i, continuation);
        dVar.f11446h = obj;
        return dVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((d) create((c0) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f11445e;
        if (i6 == 0) {
            uh.a.l0(obj);
            c0 c0Var = (c0) this.f11446h;
            qh.a aVar = gi.k.f12238h;
            this.f11445e = 1;
            if (qh.a.q(aVar, this.f11447i, c0Var, this) == coroutine_suspended) {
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

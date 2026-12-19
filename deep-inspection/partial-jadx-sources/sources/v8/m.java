package v8;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes.dex */
public final class m extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f24327e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f24328h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ i0 f24329i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public m(i0 i0Var, Continuation continuation) {
        super(2, continuation);
        this.f24329i = i0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        m mVar = new m(this.f24329i, continuation);
        mVar.f24328h = obj;
        return mVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((m) create((um.a) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        um.a aVar;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f24327e;
        if (i6 == 0) {
            uh.a.l0(obj);
            um.a aVar2 = (um.a) this.f24328h;
            this.f24328h = aVar2;
            this.f24327e = 1;
            if (this.f24329i.p("theme update event", this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            aVar = aVar2;
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            aVar = (um.a) this.f24328h;
            uh.a.l0(obj);
        }
        aVar.mo181invoke();
        return mm.n.f17980a;
    }
}

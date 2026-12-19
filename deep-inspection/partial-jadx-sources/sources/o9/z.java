package o9;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class z extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f18756e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ k0 f18757h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ l9.a f18758i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ g9.v f18759j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public z(k0 k0Var, l9.a aVar, g9.v vVar, Continuation continuation) {
        super(2, continuation);
        this.f18757h = k0Var;
        this.f18758i = aVar;
        this.f18759j = vVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new z(this.f18757h, this.f18758i, this.f18759j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((z) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f18756e;
        g9.v vVar = this.f18759j;
        l9.a aVar = this.f18758i;
        k0 k0Var = this.f18757h;
        if (i6 != 0) {
            if (i6 == 1) {
                uh.a.l0(obj);
            } else {
                if (i6 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return mm.n.f17980a;
        }
        uh.a.l0(obj);
        this.f18756e = 1;
        if (k0.c(k0Var, aVar, vVar, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        this.f18756e = 2;
        if (k0.d(k0Var, aVar, vVar, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        return mm.n.f17980a;
    }
}

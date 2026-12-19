package aj;

import android.content.ComponentName;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import ti.w;

/* JADX INFO: loaded from: classes2.dex */
public final class j extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f484e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ n f485h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ cb.n f486i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ int f487j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j(n nVar, cb.n nVar2, int i6, Continuation continuation) {
        super(2, continuation);
        this.f485h = nVar;
        this.f486i = nVar2;
        this.f487j = i6;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new j(this.f485h, this.f486i, this.f487j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((j) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f484e;
        if (i6 == 0) {
            uh.a.l0(obj);
            w wVar = this.f485h.f503i;
            cb.n nVar = this.f486i;
            int id2 = nVar.d().getId();
            int i10 = this.f487j;
            int iE = nVar.e();
            ComponentName componentNameC = nVar.c();
            this.f484e = 1;
            if (wVar.u(id2, i10, iE, componentNameC, this) == coroutine_suspended) {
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

package f9;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.sync.Mutex;

/* JADX INFO: loaded from: classes.dex */
public final class v extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Mutex f10748e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public y f10749h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f10750i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ y f10751j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public v(y yVar, Continuation continuation) {
        super(2, continuation);
        this.f10751j = yVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new v(this.f10751j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((v) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        y yVar;
        Mutex mutex;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f10750i;
        if (i6 == 0) {
            uh.a.l0(obj);
            y yVar2 = this.f10751j;
            Mutex mutex2 = yVar2.f10781e;
            this.f10748e = mutex2;
            this.f10749h = yVar2;
            this.f10750i = 1;
            if (mutex2.lock(null, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            yVar = yVar2;
            mutex = mutex2;
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            yVar = this.f10749h;
            mutex = this.f10748e;
            uh.a.l0(obj);
        }
        try {
            yVar.d().clear();
            yVar.d().addAll(y.a(yVar));
            return mm.n.f17980a;
        } finally {
            mutex.unlock(null);
        }
    }
}

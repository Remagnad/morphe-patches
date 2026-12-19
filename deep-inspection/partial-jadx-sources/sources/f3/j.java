package f3;

import java.util.concurrent.Callable;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CancellableContinuation;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class j extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Callable f10222e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ CancellableContinuation f10223h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j(Callable callable, CancellableContinuation cancellableContinuation, Continuation continuation) {
        super(2, continuation);
        this.f10222e = callable;
        this.f10223h = cancellableContinuation;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new j(this.f10222e, this.f10223h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        j jVar = (j) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        jVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        CancellableContinuation cancellableContinuation = this.f10223h;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        try {
            cancellableContinuation.resumeWith(this.f10222e.call());
        } catch (Throwable th2) {
            cancellableContinuation.resumeWith(uh.a.n(th2));
        }
        return mm.n.f17980a;
    }
}

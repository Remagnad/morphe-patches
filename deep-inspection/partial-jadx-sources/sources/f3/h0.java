package f3;

import java.util.concurrent.CancellationException;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.CoroutineContext;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Job;

/* JADX INFO: loaded from: classes.dex */
public final class h0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f10216e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f10217h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ d0 f10218i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ um.c f10219j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h0(d0 d0Var, um.c cVar, Continuation continuation) {
        super(2, continuation);
        this.f10218i = d0Var;
        this.f10219j = cVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        h0 h0Var = new h0(this.f10218i, this.f10219j, continuation);
        h0Var.f10217h = obj;
        return h0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((h0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) throws Throwable {
        n0 n0Var;
        Throwable th2;
        Throwable th3;
        n0 n0Var2;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f10216e;
        d0 d0Var = this.f10218i;
        try {
            if (i6 == 0) {
                uh.a.l0(obj);
                CoroutineContext.Element element = ((CoroutineScope) this.f10217h).getCoroutineContext().get(n0.f10257j);
                gi.k.j(element);
                n0Var = (n0) element;
                n0Var.f10260i.incrementAndGet();
                try {
                    d0Var.c();
                    try {
                        um.c cVar = this.f10219j;
                        this.f10217h = n0Var;
                        this.f10216e = 1;
                        Object objInvoke = cVar.invoke(this);
                        if (objInvoke == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        obj = objInvoke;
                        n0Var2 = n0Var;
                    } catch (Throwable th4) {
                        th3 = th4;
                        d0Var.l();
                        throw th3;
                    }
                } catch (Throwable th5) {
                    th2 = th5;
                    int iDecrementAndGet = n0Var.f10260i.decrementAndGet();
                    if (iDecrementAndGet < 0) {
                        throw new IllegalStateException("Transaction was never started or was already released.");
                    }
                    if (iDecrementAndGet == 0) {
                        Job.DefaultImpls.cancel$default(n0Var.f10258e, (CancellationException) null, 1, (Object) null);
                    }
                    throw th2;
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                n0 n0Var3 = (n0) this.f10217h;
                try {
                    uh.a.l0(obj);
                    n0Var2 = n0Var3;
                } catch (Throwable th6) {
                    th3 = th6;
                    d0Var.l();
                    throw th3;
                }
            }
            d0Var.p();
            d0Var.l();
            int iDecrementAndGet2 = n0Var2.f10260i.decrementAndGet();
            if (iDecrementAndGet2 < 0) {
                throw new IllegalStateException("Transaction was never started or was already released.");
            }
            if (iDecrementAndGet2 == 0) {
                Job.DefaultImpls.cancel$default(n0Var2.f10258e, (CancellationException) null, 1, (Object) null);
            }
            return obj;
        } catch (Throwable th7) {
            n0Var = this;
            th2 = th7;
        }
    }
}

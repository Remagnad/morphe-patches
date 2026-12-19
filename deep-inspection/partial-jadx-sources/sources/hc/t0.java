package hc;

import java.util.ArrayList;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class t0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f13494e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ q1 f13495h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public t0(q1 q1Var, Continuation continuation) {
        super(2, continuation);
        this.f13495h = q1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        t0 t0Var = new t0(this.f13495h, continuation);
        t0Var.f13494e = obj;
        return t0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        t0 t0Var = (t0) create((ArrayList) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        t0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Iterator it = ((ArrayList) this.f13494e).iterator();
        while (it.hasNext()) {
            this.f13495h.f13451t.g(((Number) it.next()).intValue());
        }
        return mm.n.f17980a;
    }
}

package eb;

import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class h0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ o0 f9382e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ List f9383h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h0(o0 o0Var, List list, Continuation continuation) {
        super(2, continuation);
        this.f9382e = o0Var;
        this.f9383h = list;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new h0(this.f9382e, this.f9383h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        h0 h0Var = (h0) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        h0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        o0 o0Var = this.f9382e;
        o0Var.q().b(o0Var.getContext().getResources().getConfiguration().semDisplayDeviceType, this.f9383h);
        return mm.n.f17980a;
    }
}

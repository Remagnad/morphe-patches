package ra;

import com.honeyspace.sdk.source.entity.EneterAppscreenMethod;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class v extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f21560e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ g0 f21561h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public v(g0 g0Var, Continuation continuation) {
        super(2, continuation);
        this.f21561h = g0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        v vVar = new v(this.f21561h, continuation);
        vVar.f21560e = obj;
        return vVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        v vVar = (v) create((EneterAppscreenMethod) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        vVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        this.f21561h.f().f22954c = (EneterAppscreenMethod) this.f21560e;
        return mm.n.f17980a;
    }
}

package of;

import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class x4 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ b5 f19373e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ List f19374h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public x4(b5 b5Var, List list, Continuation continuation) {
        super(2, continuation);
        this.f19373e = b5Var;
        this.f19374h = list;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new x4(this.f19373e, this.f19374h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        x4 x4Var = (x4) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        x4Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        b5 b5Var = this.f19373e;
        b5.d(b5Var, true);
        b5Var.f18972q.syncNonActiveAutoRotation(this.f19374h);
        return mm.n.f17980a;
    }
}

package fd;

import com.honeyspace.sdk.source.entity.BaseItem;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class i0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f11069e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ v0 f11070h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i0(v0 v0Var, Continuation continuation) {
        super(2, continuation);
        this.f11070h = v0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        i0 i0Var = new i0(this.f11070h, continuation);
        i0Var.f11069e = obj;
        return i0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        i0 i0Var = (i0) create((BaseItem) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        i0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        BaseItem baseItem = (BaseItem) this.f11069e;
        v0 v0Var = this.f11070h;
        v0Var.e().b(baseItem, v0Var.e().f7150x.size());
        v0.b(v0Var);
        v0Var.j();
        return mm.n.f17980a;
    }
}

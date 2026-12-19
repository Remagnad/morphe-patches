package hc;

import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.ui.common.NoScrollRecyclerView;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class e3 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f13264e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ k3 f13265h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e3(k3 k3Var, Continuation continuation) {
        super(2, continuation);
        this.f13265h = k3Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        e3 e3Var = new e3(this.f13265h, continuation);
        e3Var.f13264e = obj;
        return e3Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        e3 e3Var = (e3) create((mm.f) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        e3Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        CoroutineScope viewScope;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        mm.f fVar = (mm.f) this.f13264e;
        k3 k3Var = this.f13265h;
        NoScrollRecyclerView noScrollRecyclerView = k3Var.f13381x;
        if (noScrollRecyclerView != null && (viewScope = ViewExtensionKt.getViewScope(noScrollRecyclerView)) != null) {
            BuildersKt__Builders_commonKt.launch$default(viewScope, null, null, new d3(k3Var, fVar, null), 3, null);
        }
        return mm.n.f17980a;
    }
}

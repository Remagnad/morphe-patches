package ra;

import com.honeyspace.ui.honeypots.appscreen.presentation.AppsSearchBar;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class b0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ g0 f21453e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b0(g0 g0Var, Continuation continuation) {
        super(2, continuation);
        this.f21453e = g0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new b0(this.f21453e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        b0 b0Var = (b0) create((mm.n) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        b0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        oa.u uVar;
        oa.u uVar2;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        g0 g0Var = this.f21453e;
        oa.e eVar = g0Var.E;
        AppsSearchBar appsSearchBar = null;
        AppsSearchBar appsSearchBar2 = (eVar == null || (uVar2 = eVar.f18783h) == null) ? null : uVar2.f18841e;
        if (appsSearchBar2 != null) {
            appsSearchBar2.setImportantForAccessibility(4);
        }
        oa.e eVar2 = g0Var.E;
        if (eVar2 != null && (uVar = eVar2.f18783h) != null) {
            appsSearchBar = uVar.f18841e;
        }
        if (appsSearchBar != null) {
            appsSearchBar.setDescendantFocusability(393216);
        }
        return mm.n.f17980a;
    }
}

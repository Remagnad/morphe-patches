package xd;

import com.honeyspace.ui.honeypots.taskbar.presentation.NavigationBarGesturesLayout;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class b0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ r0 f25437e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b0(r0 r0Var, Continuation continuation) {
        super(2, continuation);
        this.f25437e = r0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new b0(this.f25437e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        b0 b0Var = (b0) create(Integer.valueOf(((Number) obj).intValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        b0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        r0 r0Var = this.f25437e;
        boolean z2 = ((Number) r0Var.l().K.getValue()).intValue() == 1;
        boolean z3 = ((Number) r0Var.l().I.getValue()).intValue() == 1;
        boolean zBooleanValue = ((Boolean) r0Var.l().Z.getValue()).booleanValue();
        vd.d dVar = r0Var.l().f7260q;
        if (dVar != null) {
            dVar.W(z2, z3, zBooleanValue, r0Var.f25579z.getSearcleAvailable().getValue().booleanValue());
        }
        r0Var.l().l();
        NavigationBarGesturesLayout navigationBarGesturesLayout = r0Var.J;
        if (navigationBarGesturesLayout != null) {
            navigationBarGesturesLayout.n();
            return mm.n.f17980a;
        }
        gi.k.Z("navigationBarGesturesLayout");
        throw null;
    }
}

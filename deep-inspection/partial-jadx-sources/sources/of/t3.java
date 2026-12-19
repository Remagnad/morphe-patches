package of;

import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceFastRecyclerView;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class t3 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ b5 f19277e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public t3(b5 b5Var, Continuation continuation) {
        super(2, continuation);
        this.f19277e = b5Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new t3(this.f19277e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        t3 t3Var = (t3) create((mm.n) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        t3Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        b5 b5Var = this.f19277e;
        HoneyState honeyState = b5Var.I;
        if (gi.k.d(honeyState, HomeScreen.Drag.INSTANCE)) {
            WorkspaceFastRecyclerView workspaceFastRecyclerView = b5Var.H;
            if (workspaceFastRecyclerView == null) {
                gi.k.Z("workspaceFastRecyclerView");
                throw null;
            }
            workspaceFastRecyclerView.cancelDragAndDrop();
        } else if (gi.k.d(honeyState, HomeScreen.Edit.INSTANCE)) {
            b5Var.f().notifyStateChange(b5Var.I, true);
        }
        return mm.n.f17980a;
    }
}

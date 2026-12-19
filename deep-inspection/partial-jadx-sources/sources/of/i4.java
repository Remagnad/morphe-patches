package of;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.quickoption.QuickOptionUtil;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceFastRecyclerView;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class i4 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ b5 f19111e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i4(b5 b5Var, Continuation continuation) {
        super(2, continuation);
        this.f19111e = b5Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new i4(this.f19111e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        i4 i4Var = (i4) create((mm.n) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        i4Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        b5 b5Var = this.f19111e;
        LogTagBuildersKt.info(b5Var, "moveHomePage");
        if (QuickOptionUtil.Companion.isShowQuickOption()) {
            b5Var.f18969n.close();
        } else {
            WorkspaceFastRecyclerView workspaceFastRecyclerView = b5Var.H;
            if (workspaceFastRecyclerView == null) {
                gi.k.Z("workspaceFastRecyclerView");
                throw null;
            }
            workspaceFastRecyclerView.k();
        }
        return mm.n.f17980a;
    }
}

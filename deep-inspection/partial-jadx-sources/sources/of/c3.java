package of;

import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceFastRecyclerViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class c3 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ int f18995e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ WorkspaceFastRecyclerViewModel f18996h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ b5 f18997i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ kf.m f18998j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c3(WorkspaceFastRecyclerViewModel workspaceFastRecyclerViewModel, b5 b5Var, kf.m mVar, Continuation continuation) {
        super(2, continuation);
        this.f18996h = workspaceFastRecyclerViewModel;
        this.f18997i = b5Var;
        this.f18998j = mVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        c3 c3Var = new c3(this.f18996h, this.f18997i, this.f18998j, continuation);
        c3Var.f18995e = ((Number) obj).intValue();
        return c3Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        c3 c3Var = (c3) create(Integer.valueOf(((Number) obj).intValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        c3Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        int i6 = this.f18995e;
        this.f18996h.a();
        if (this.f18997i.getAccessibilityUtils().isAccessibilityEnabled()) {
            this.f18998j.f16525j.checkPlusCelllayoutHolderAndSendEvent(i6);
        }
        return mm.n.f17980a;
    }
}

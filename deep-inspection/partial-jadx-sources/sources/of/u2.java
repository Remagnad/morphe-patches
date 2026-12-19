package of;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class u2 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ int f19289e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f19290h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ kf.m f19291i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public u2(WorkspaceViewModel workspaceViewModel, kf.m mVar, Continuation continuation) {
        super(2, continuation);
        this.f19290h = workspaceViewModel;
        this.f19291i = mVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        u2 u2Var = new u2(this.f19290h, this.f19291i, continuation);
        u2Var.f19289e = ((Number) obj).intValue();
        return u2Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        u2 u2Var = (u2) create(Integer.valueOf(((Number) obj).intValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        u2Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        int i6 = this.f19289e;
        LogTagBuildersKt.info(this.f19290h, "removePageWithRank, " + i6);
        this.f19291i.f16525j.q(i6);
        return mm.n.f17980a;
    }
}

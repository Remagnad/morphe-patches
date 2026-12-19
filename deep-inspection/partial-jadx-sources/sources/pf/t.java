package pf;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class t extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f20257e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ int f20258h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ lf.b0 f20259i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public t(WorkspaceViewModel workspaceViewModel, int i6, lf.b0 b0Var, Continuation continuation) {
        super(2, continuation);
        this.f20257e = workspaceViewModel;
        this.f20258h = i6;
        this.f20259i = b0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new t(this.f20257e, this.f20258h, this.f20259i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        t tVar = (t) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        tVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        WorkspaceViewModel workspaceViewModel = this.f20257e;
        ItemData honeyData = workspaceViewModel.f7618t.getHoneyData(this.f20258h);
        if (honeyData != null) {
            int containerId = honeyData.getContainerId();
            lf.b0 b0Var = this.f20259i;
            b0Var.f16897n = containerId;
            WorkspaceViewModel.m(workspaceViewModel, honeyData, b0Var);
            LogTagBuildersKt.info(workspaceViewModel, "ADD_APP_ITEM : " + b0Var);
        }
        return mm.n.f17980a;
    }
}

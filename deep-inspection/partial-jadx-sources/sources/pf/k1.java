package pf;

import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.sdk.source.entity.ChangeDialerEventData;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class k1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f20152e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f20153h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f20154i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k1(WorkspaceViewModel workspaceViewModel, Continuation continuation) {
        super(2, continuation);
        this.f20154i = workspaceViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        k1 k1Var = new k1(this.f20154i, continuation);
        k1Var.f20153h = obj;
        return k1Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((k1) create((ChangeDialerEventData) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f20152e;
        if (i6 == 0) {
            uh.a.l0(obj);
            ChangeDialerEventData changeDialerEventData = (ChangeDialerEventData) this.f20153h;
            int value = changeDialerEventData.getValue();
            WorkspaceViewModel workspaceViewModel = this.f20154i;
            if ((!workspaceViewModel.f0.isEmpty()) && !((Boolean) workspaceViewModel.f7581g0.getValue()).booleanValue() && changeDialerEventData.getChangeWorkspaceNeeded() && changeDialerEventData.getDisplayType() == CoverSyncHelper.getCurrentDisplay$default(workspaceViewModel.E, false, 1, null)) {
                this.f20152e = 1;
                if (workspaceViewModel.A(value, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return mm.n.f17980a;
    }
}

package of;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.entity.AddFolderItemEventData;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class u3 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f19292e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f19293h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ b5 f19294i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public u3(b5 b5Var, Continuation continuation) {
        super(2, continuation);
        this.f19294i = b5Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        u3 u3Var = new u3(this.f19294i, continuation);
        u3Var.f19293h = obj;
        return u3Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((u3) create((AddFolderItemEventData) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object objQ;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f19292e;
        mm.n nVar = mm.n.f17980a;
        if (i6 == 0) {
            uh.a.l0(obj);
            AddFolderItemEventData addFolderItemEventData = (AddFolderItemEventData) this.f19293h;
            b5 b5Var = this.f19294i;
            LogTagBuildersKt.info(b5Var, "setAddFolderItemEventHandler");
            WorkspaceViewModel workspaceViewModelK = b5Var.k();
            this.f19292e = 1;
            if (!workspaceViewModelK.U1 ? (objQ = workspaceViewModelK.q(addFolderItemEventData, this)) != IntrinsicsKt.getCOROUTINE_SUSPENDED() : (objQ = workspaceViewModelK.r(addFolderItemEventData, this)) != IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                objQ = nVar;
            }
            if (objQ == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return nVar;
    }
}

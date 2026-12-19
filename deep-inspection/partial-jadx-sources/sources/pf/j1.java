package pf;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.entity.AddLockedAppFromFolderEventData;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class j1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f20130e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f20131h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j1(WorkspaceViewModel workspaceViewModel, Continuation continuation) {
        super(2, continuation);
        this.f20131h = workspaceViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        j1 j1Var = new j1(this.f20131h, continuation);
        j1Var.f20130e = obj;
        return j1Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        j1 j1Var = (j1) create((AddLockedAppFromFolderEventData) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        j1Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        AddLockedAppFromFolderEventData addLockedAppFromFolderEventData = (AddLockedAppFromFolderEventData) this.f20130e;
        String str = "AddLockedAppFromFolder : " + addLockedAppFromFolderEventData.getAddItem() + " " + addLockedAppFromFolderEventData.getFolderItemId();
        WorkspaceViewModel workspaceViewModel = this.f20131h;
        LogTagBuildersKt.info(workspaceViewModel, str);
        lf.i0 i0VarH0 = workspaceViewModel.h0(addLockedAppFromFolderEventData.getFolderItemId());
        if (i0VarH0 != null) {
            WorkspaceViewModel.w(workspaceViewModel, uh.a.c(addLockedAppFromFolderEventData.getAddItem()), workspaceViewModel.Z(i0VarH0.c()) - 1, true, false, null, null, 96);
        }
        return mm.n.f17980a;
    }
}

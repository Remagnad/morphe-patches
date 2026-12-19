package pf;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceFastRecyclerViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ int f20027e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ WorkspaceFastRecyclerViewModel f20028h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(WorkspaceFastRecyclerViewModel workspaceFastRecyclerViewModel, Continuation continuation) {
        super(2, continuation);
        this.f20028h = workspaceFastRecyclerViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        c cVar = new c(this.f20028h, continuation);
        cVar.f20027e = ((Number) obj).intValue();
        return cVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        c cVar = (c) create(Integer.valueOf(((Number) obj).intValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        cVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        int i6 = this.f20027e;
        WorkspaceFastRecyclerViewModel workspaceFastRecyclerViewModel = this.f20028h;
        workspaceFastRecyclerViewModel.f7553v = (workspaceFastRecyclerViewModel.f7541j.isCoverSyncedDisplay(workspaceFastRecyclerViewModel.isPreview().getValue().booleanValue()) ? 1 : 0) + i6;
        LogTagBuildersKt.info(workspaceFastRecyclerViewModel, "updateCurrentRank: " + i6 + ", forSync = " + workspaceFastRecyclerViewModel.f7553v);
        return mm.n.f17980a;
    }
}

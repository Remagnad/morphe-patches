package pf;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.SPayHandler;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceFastRecyclerViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ int f20020e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ WorkspaceFastRecyclerViewModel f20021h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(WorkspaceFastRecyclerViewModel workspaceFastRecyclerViewModel, Continuation continuation) {
        super(2, continuation);
        this.f20021h = workspaceFastRecyclerViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        b bVar = new b(this.f20021h, continuation);
        bVar.f20020e = ((Number) obj).intValue();
        return bVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        b bVar = (b) create(Integer.valueOf(((Number) obj).intValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        bVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        int i6 = this.f20020e;
        WorkspaceFastRecyclerViewModel workspaceFastRecyclerViewModel = this.f20021h;
        SPayHandler sPayHandler = workspaceFastRecyclerViewModel.payHandler;
        if (sPayHandler == null) {
            gi.k.Z("payHandler");
            throw null;
        }
        sPayHandler.setDefaultIndex(i6);
        int iS = ((jf.q) workspaceFastRecyclerViewModel.f7539h).s(i6, false);
        workspaceFastRecyclerViewModel.f7543l = iS;
        LogTagBuildersKt.info(workspaceFastRecyclerViewModel, "defaultPageID = " + iS);
        return mm.n.f17980a;
    }
}

package pf;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceFastRecyclerViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ int f20038e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ WorkspaceFastRecyclerViewModel f20039h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(WorkspaceFastRecyclerViewModel workspaceFastRecyclerViewModel, Continuation continuation) {
        super(2, continuation);
        this.f20039h = workspaceFastRecyclerViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        d dVar = new d(this.f20039h, continuation);
        dVar.f20038e = ((Number) obj).intValue();
        return dVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        d dVar = (d) create(Integer.valueOf(((Number) obj).intValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        dVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        int i6 = this.f20038e;
        String strL = android.support.v4.media.e.l("cellLayoutCount = ", i6);
        WorkspaceFastRecyclerViewModel workspaceFastRecyclerViewModel = this.f20039h;
        LogTagBuildersKt.info(workspaceFastRecyclerViewModel, strL);
        k kVar = workspaceFastRecyclerViewModel.saLoggingHelper;
        if (kVar != null) {
            k.f(kVar, SALogging.Constants.Status.HOME_PAGE_COUNT, i6, null, 4);
            return mm.n.f17980a;
        }
        gi.k.Z("saLoggingHelper");
        throw null;
    }
}

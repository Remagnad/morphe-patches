package of;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.source.HomeUpDataSource;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceFastRecyclerView;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class q3 extends SuspendLambda implements um.f {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ HomeUpDataSource.PageLoopingData f19235e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ boolean f19236h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ b5 f19237i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public q3(b5 b5Var, Continuation continuation) {
        super(3, continuation);
        this.f19237i = b5Var;
    }

    @Override // um.f
    public final Object invoke(Object obj, Object obj2, Object obj3) {
        boolean zBooleanValue = ((Boolean) obj2).booleanValue();
        q3 q3Var = new q3(this.f19237i, (Continuation) obj3);
        q3Var.f19235e = (HomeUpDataSource.PageLoopingData) obj;
        q3Var.f19236h = zBooleanValue;
        return q3Var.invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        HomeUpDataSource.PageLoopingData pageLoopingData = this.f19235e;
        boolean z2 = this.f19236h;
        b5 b5Var = this.f19237i;
        WorkspaceFastRecyclerView workspaceFastRecyclerView = b5Var.H;
        if (workspaceFastRecyclerView == null) {
            gi.k.Z("workspaceFastRecyclerView");
            throw null;
        }
        workspaceFastRecyclerView.setEnableLoopPage(pageLoopingData.getEnabled() && !z2);
        boolean enabled = pageLoopingData.getEnabled();
        StringBuilder sb2 = new StringBuilder("resetFRVScroll for looping? ");
        sb2.append(enabled);
        sb2.append(", ");
        sb2.append(!z2);
        LogTagBuildersKt.info(workspaceFastRecyclerView, sb2.toString());
        if (gi.k.d(b5Var.I, HomeScreen.Normal.INSTANCE) && !workspaceFastRecyclerView.getEnableLoopPage()) {
            WorkspaceFastRecyclerView workspaceFastRecyclerView2 = b5Var.H;
            if (workspaceFastRecyclerView2 == null) {
                gi.k.Z("workspaceFastRecyclerView");
                throw null;
            }
            workspaceFastRecyclerView2.resetScroll();
        }
        return workspaceFastRecyclerView;
    }
}

package ka;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.HomeUpDataSource;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class l1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f16297e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ y1 f16298h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l1(y1 y1Var, Continuation continuation) {
        super(2, continuation);
        this.f16298h = y1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        l1 l1Var = new l1(this.f16298h, continuation);
        l1Var.f16297e = obj;
        return l1Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        l1 l1Var = (l1) create((HomeUpDataSource.ApplistGrid) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        l1Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        HomeUpDataSource.ApplistGrid applistGrid = (HomeUpDataSource.ApplistGrid) this.f16297e;
        y1 y1Var = this.f16298h;
        LogTagBuildersKt.info(y1Var, "setUpdateGridEventHandler() change applistGrid: " + applistGrid);
        y1Var.h().F0();
        y1.e(y1Var, applistGrid.getGrid().x + "x" + applistGrid.getGrid().y);
        y1Var.h().w0();
        ga.c cVar = y1Var.f16424v;
        if (cVar != null) {
            cVar.f12092h.updateSyncOnGuideAfterPagedAdded();
            return mm.n.f17980a;
        }
        gi.k.Z("applistContainerBinding");
        throw null;
    }
}

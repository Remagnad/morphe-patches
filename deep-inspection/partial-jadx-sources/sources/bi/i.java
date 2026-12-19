package bi;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.samsung.app.honeyspace.edge.appsedge.app.AppsEdgeSettings;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class i extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ boolean f3832e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ AppsEdgeSettings f3833h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i(AppsEdgeSettings appsEdgeSettings, Continuation continuation) {
        super(2, continuation);
        this.f3833h = appsEdgeSettings;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        i iVar = new i(this.f3833h, continuation);
        iVar.f3832e = ((Boolean) obj).booleanValue();
        return iVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        i iVar = (i) create(Boolean.valueOf(((Boolean) obj).booleanValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        iVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        boolean z2 = this.f3832e;
        AppsEdgeSettings appsEdgeSettings = this.f3833h;
        LogTagBuildersKt.info(appsEdgeSettings, "isSearchMode " + z2);
        appsEdgeSettings.f7704t = z2;
        return mm.n.f17980a;
    }
}

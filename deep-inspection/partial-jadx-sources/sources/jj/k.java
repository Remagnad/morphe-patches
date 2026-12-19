package jj;

import android.app.PendingIntent;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.entity.AppItem;
import com.samsung.app.honeyspace.edge.appsedge.ui.panel.viewmodel.AppsEdgeViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class k extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f15675e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ AppsEdgeViewModel f15676h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k(AppsEdgeViewModel appsEdgeViewModel, Continuation continuation) {
        super(2, continuation);
        this.f15676h = appsEdgeViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        k kVar = new k(this.f15676h, continuation);
        kVar.f15675e = obj;
        return kVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        k kVar = (k) create((mm.f) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        kVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        mm.f fVar = (mm.f) this.f15675e;
        String str = "ExecuteAppViaEdge " + ((AppItem) fVar.f17967h).getComponent();
        AppsEdgeViewModel appsEdgeViewModel = this.f15676h;
        LogTagBuildersKt.info(appsEdgeViewModel, str);
        hj.w wVar = appsEdgeViewModel.f7782v;
        if (wVar == null) {
            gi.k.Z("panelClient");
            throw null;
        }
        AppItem appItem = (AppItem) fVar.f17967h;
        gi.a aVar = appsEdgeViewModel.f7773m;
        aVar.getClass();
        gi.k.m(appItem, ParserConstants.TAG_ITEM);
        PendingIntent service = PendingIntent.getService(aVar.f12227e, 0, aVar.b(appItem), 167772160);
        gi.k.l(service, "getService(\n        cont…Intent.FLAG_MUTABLE\n    )");
        wVar.f13812a.invoke(fVar.f17966e, service);
        return mm.n.f17980a;
    }
}

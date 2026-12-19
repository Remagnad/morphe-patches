package hj;

import com.honeyspace.sdk.source.entity.PackageOperation;
import com.honeyspace.ui.common.model.PackageEventOperator;
import com.samsung.app.honeyspace.edge.appsedge.ui.panel.viewmodel.AppsEdgeViewModel;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class o extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f13779e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ z f13780h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public o(z zVar, Continuation continuation) {
        super(2, continuation);
        this.f13780h = zVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        o oVar = new o(this.f13780h, continuation);
        oVar.f13779e = obj;
        return oVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        o oVar = (o) create((PackageOperation) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        oVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        PackageOperation packageOperation = (PackageOperation) this.f13779e;
        if (packageOperation instanceof PackageOperation.Suspended) {
            z zVar = this.f13780h;
            AppsEdgeViewModel appsEdgeViewModel = zVar.f13824h;
            List listG = zVar.g();
            PackageOperation.Suspended suspended = (PackageOperation.Suspended) packageOperation;
            appsEdgeViewModel.getClass();
            gi.k.m(suspended, "operation");
            PackageEventOperator.handlePackageSuspended$default(appsEdgeViewModel.f7777q, listG, suspended, null, 4, null);
        }
        return mm.n.f17980a;
    }
}

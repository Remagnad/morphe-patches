package pj;

import com.honeyspace.sdk.source.entity.ComponentKey;
import com.samsung.app.honeyspace.edge.appsedge.ui.setting.viewmodel.AvailableListViewModel;
import gi.k;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.FlowKt;
import lj.m;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f20392e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ AvailableListViewModel f20393h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(AvailableListViewModel availableListViewModel, Continuation continuation) {
        super(2, continuation);
        this.f20393h = availableListViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        b bVar = new b(this.f20393h, continuation);
        bVar.f20392e = obj;
        return bVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        b bVar = (b) create((ComponentKey) obj, (Continuation) obj2);
        n nVar = n.f17980a;
        bVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        ComponentKey componentKey = (ComponentKey) this.f20392e;
        AvailableListViewModel availableListViewModel = this.f20393h;
        m mVar = (m) availableListViewModel.f7788h;
        mVar.getClass();
        k.m(componentKey, "component");
        availableListViewModel.h(FlowKt.flow(new lj.d(mVar, componentKey, null)));
        return n.f17980a;
    }
}

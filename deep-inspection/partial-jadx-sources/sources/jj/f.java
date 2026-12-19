package jj;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.Outcome;
import com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem;
import com.samsung.app.honeyspace.edge.appsedge.ui.panel.viewmodel.AppsEdgeViewModel;
import java.util.ArrayList;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f15662e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ AppsEdgeViewModel f15663h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(AppsEdgeViewModel appsEdgeViewModel, Continuation continuation) {
        super(2, continuation);
        this.f15663h = appsEdgeViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        f fVar = new f(this.f15663h, continuation);
        fVar.f15662e = obj;
        return fVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        f fVar = (f) create((Outcome) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        fVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Outcome outcome = (Outcome) this.f15662e;
        if (!(outcome instanceof Outcome.Start)) {
            boolean z2 = outcome instanceof Outcome.Success;
            AppsEdgeViewModel appsEdgeViewModel = this.f15663h;
            if (z2) {
                ArrayList arrayList = new ArrayList();
                Object data = ((Outcome.Success) outcome).getData();
                gi.k.k(data, "null cannot be cast to non-null type kotlin.collections.List<com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem>");
                int i6 = 0;
                for (Object obj2 : (List) data) {
                    int i10 = i6 + 1;
                    if (i6 < 0) {
                        uh.a.k0();
                        throw null;
                    }
                    AppsEdgeItem appsEdgeItem = (AppsEdgeItem) obj2;
                    if (!((Boolean) appsEdgeViewModel.f7781u.getValue()).booleanValue() || i6 == 0 || !appsEdgeItem.isEmpty()) {
                        appsEdgeItem.setPosition(i6);
                        appsEdgeItem.getItem().getShowMinusButton().setValue(Boxing.boxBoolean(!((Boolean) appsEdgeViewModel.f7781u.getValue()).booleanValue()));
                        arrayList.add(appsEdgeItem);
                    }
                    i6 = i10;
                }
                if (!gi.k.d(appsEdgeViewModel.I.getValue(), arrayList)) {
                    appsEdgeViewModel.I.setValue(arrayList);
                    if (((Boolean) appsEdgeViewModel.f7781u.getValue()).booleanValue() || ((List) appsEdgeViewModel.K.getValue()).isEmpty()) {
                        appsEdgeViewModel.s();
                    }
                    appsEdgeViewModel.z();
                }
            } else if (outcome instanceof Outcome.Failure) {
                LogTagBuildersKt.errorInfo(appsEdgeViewModel, "load favorite items failed: " + ((Outcome.Failure) outcome).getE());
            } else if (!(outcome instanceof Outcome.Progress)) {
                boolean z3 = outcome instanceof Outcome.PartialComplete;
            }
        }
        return mm.n.f17980a;
    }
}

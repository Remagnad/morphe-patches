package jj;

import androidx.lifecycle.MutableLiveData;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.samsung.app.honeyspace.edge.appsedge.ui.panel.viewmodel.AppsEdgeViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class n extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f15682e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ AppsEdgeViewModel f15683h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n(AppsEdgeViewModel appsEdgeViewModel, Continuation continuation) {
        super(2, continuation);
        this.f15683h = appsEdgeViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        n nVar = new n(this.f15683h, continuation);
        nVar.f15682e = obj;
        return nVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        n nVar = (n) create((Integer) obj, (Continuation) obj2);
        mm.n nVar2 = mm.n.f17980a;
        nVar.invokeSuspend(nVar2);
        return nVar2;
    }

    /* JADX WARN: Code duplicated, block: B:8:0x002a  */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        boolean z2;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Integer num = (Integer) this.f15682e;
        AppsEdgeViewModel appsEdgeViewModel = this.f15683h;
        LogTagBuildersKt.info(appsEdgeViewModel, "change show recent : " + num);
        MutableLiveData mutableLiveData = appsEdgeViewModel.F;
        if (num != null) {
            z2 = num.intValue() == 1;
        }
        mutableLiveData.setValue(Boxing.boxBoolean(z2));
        appsEdgeViewModel.z();
        return mm.n.f17980a;
    }
}

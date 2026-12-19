package jj;

import androidx.lifecycle.ViewModelKt;
import com.samsung.app.honeyspace.edge.appsedge.ui.panel.viewmodel.AppsEdgeViewModel;
import dj.y;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;

/* JADX INFO: loaded from: classes2.dex */
public final class p extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f15687e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ AppsEdgeViewModel f15688h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public p(AppsEdgeViewModel appsEdgeViewModel, Continuation continuation) {
        super(2, continuation);
        this.f15688h = appsEdgeViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new p(this.f15688h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((p) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f15687e;
        mm.n nVar = mm.n.f17980a;
        AppsEdgeViewModel appsEdgeViewModel = this.f15688h;
        if (i6 != 0) {
            if (i6 == 1) {
                uh.a.l0(obj);
            } else {
                if (i6 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
        }
        uh.a.l0(obj);
        fj.a aVar = appsEdgeViewModel.f7768h;
        this.f15687e = 1;
        y yVar = (y) aVar;
        Object objF = yVar.f9077m.f(yVar.f9074j, this);
        if (objF != IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
            objF = nVar;
        }
        if (objF == coroutine_suspended) {
            return coroutine_suspended;
        }
        appsEdgeViewModel.getClass();
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(appsEdgeViewModel), appsEdgeViewModel.f7779s, null, new v(appsEdgeViewModel, null), 2, null);
        Flow flowOnEach = FlowKt.onEach(appsEdgeViewModel.O, new f(appsEdgeViewModel, null));
        this.f15687e = 2;
        return FlowKt.collect(flowOnEach, this) == coroutine_suspended ? coroutine_suspended : nVar;
    }
}

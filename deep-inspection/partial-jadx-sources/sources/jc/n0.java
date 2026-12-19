package jc;

import androidx.lifecycle.ViewModelKt;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.flow.FlowKt;

/* JADX INFO: loaded from: classes2.dex */
public final class n0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f15340e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ HotseatViewModel f15341h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n0(HotseatViewModel hotseatViewModel, Continuation continuation) {
        super(2, continuation);
        this.f15341h = hotseatViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new n0(this.f15341h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((n0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f15340e;
        mm.n nVar = mm.n.f17980a;
        HotseatViewModel hotseatViewModel = this.f15341h;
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
        dc.r rVar = (dc.r) hotseatViewModel.f7002p;
        rVar.getClass();
        Job jobLaunchIn = FlowKt.launchIn(FlowKt.onEach(FlowKt.flow(new dc.n(rVar, null)), new q0(hotseatViewModel, null)), ViewModelKt.getViewModelScope(hotseatViewModel));
        this.f15340e = 1;
        if (jobLaunchIn.join(this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        this.f15340e = 2;
        Object objCollect = ((dc.r) hotseatViewModel.f7002p).f8748l.collect(new ba.f(3, hotseatViewModel), this);
        if (objCollect != IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
            objCollect = nVar;
        }
        return objCollect == coroutine_suspended ? coroutine_suspended : nVar;
    }
}

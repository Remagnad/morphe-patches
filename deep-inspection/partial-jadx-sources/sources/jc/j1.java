package jc;

import androidx.lifecycle.ViewModelKt;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.RunningTaskViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.flow.FlowKt;

/* JADX INFO: loaded from: classes2.dex */
public final class j1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f15302e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ RunningTaskViewModel f15303h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j1(RunningTaskViewModel runningTaskViewModel, Continuation continuation) {
        super(2, continuation);
        this.f15303h = runningTaskViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new j1(this.f15303h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((j1) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f15302e;
        mm.n nVar = mm.n.f17980a;
        RunningTaskViewModel runningTaskViewModel = this.f15303h;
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
        runningTaskViewModel.f7038v.clear();
        dc.r rVar = (dc.r) runningTaskViewModel.f7024h;
        rVar.getClass();
        Job jobLaunchIn = FlowKt.launchIn(FlowKt.onEach(FlowKt.flow(new dc.n(rVar, null)), new o1(runningTaskViewModel, null)), ViewModelKt.getViewModelScope(runningTaskViewModel));
        this.f15302e = 1;
        if (jobLaunchIn.join(this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        this.f15302e = 2;
        Object objCollect = ((dc.r) runningTaskViewModel.f7024h).f8748l.collect(new q4.e(15, runningTaskViewModel), this);
        if (objCollect != IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
            objCollect = nVar;
        }
        return objCollect == coroutine_suspended ? coroutine_suspended : nVar;
    }
}

package ma;

import androidx.lifecycle.ViewModelKt;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HoneySystemController;
import com.honeyspace.ui.common.Outcome;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import java.util.concurrent.CancellationException;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;

/* JADX INFO: loaded from: classes2.dex */
public final class q0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f17663e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f17664h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ ApplistViewModel f17665i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ ha.r f17666j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public q0(ApplistViewModel applistViewModel, ha.r rVar, Continuation continuation) {
        super(2, continuation);
        this.f17665i = applistViewModel;
        this.f17666j = rVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        q0 q0Var = new q0(this.f17665i, this.f17666j, continuation);
        q0Var.f17664h = obj;
        return q0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((q0) create((Outcome) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f17663e;
        if (i6 == 0) {
            uh.a.l0(obj);
            Outcome outcome = (Outcome) this.f17664h;
            ApplistViewModel applistViewModel = this.f17665i;
            if (applistViewModel.f6682q1) {
                return mm.n.f17980a;
            }
            synchronized (applistViewModel.S1) {
                boolean zIsRunning = applistViewModel.f6694v.isRunning(HoneySystemController.RunningTransition.CONTENT);
                if (zIsRunning || (!applistViewModel.S1.isEmpty())) {
                    LogTagBuildersKt.info(applistViewModel, "add in the pendedLoadTasks: animation = " + zIsRunning);
                    applistViewModel.S1.add(outcome);
                    Job job = applistViewModel.U1;
                    if (job != null) {
                        Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
                    }
                    applistViewModel.U1 = BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(applistViewModel), Dispatchers.getDefault(), null, new s(applistViewModel, null), 2, null);
                    return mm.n.f17980a;
                }
                ApplistViewModel applistViewModel2 = this.f17665i;
                ha.r rVar = this.f17666j;
                this.f17663e = 1;
                if (ApplistViewModel.g(applistViewModel2, outcome, rVar, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return mm.n.f17980a;
    }
}

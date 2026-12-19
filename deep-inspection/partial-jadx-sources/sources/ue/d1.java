package ue;

import android.app.ActivityOptions;
import android.content.ComponentName;
import com.android.systemui.shared.recents.model.Task;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneySystemController;
import com.honeyspace.sdk.transition.ShellTransition;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class d1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f23832e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ TaskViewModel f23833h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Task f23834i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ ActivityOptions f23835j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ Runnable f23836k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ ShellTransition.TaskInfo f23837l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d1(TaskViewModel taskViewModel, Task task, ActivityOptions activityOptions, Runnable runnable, ShellTransition.TaskInfo taskInfo, Continuation continuation) {
        super(2, continuation);
        this.f23833h = taskViewModel;
        this.f23834i = task;
        this.f23835j = activityOptions;
        this.f23836k = runnable;
        this.f23837l = taskInfo;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new d1(this.f23833h, this.f23834i, this.f23835j, this.f23836k, this.f23837l, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((d1) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f23832e;
        Task task = this.f23834i;
        TaskViewModel taskViewModel = this.f23833h;
        if (i6 != 0) {
            if (i6 == 1) {
                uh.a.l0(obj);
            } else {
                if (i6 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return mm.n.f17980a;
        }
        uh.a.l0(obj);
        HoneySystemController honeySystemController = taskViewModel.f7359j;
        Task.TaskKey taskKey = task.key;
        gi.k.l(taskKey, "task.key");
        boolean zStartActivityFromRecents = honeySystemController.startActivityFromRecents(taskKey, this.f23835j);
        CoroutineDispatcher coroutineDispatcher = taskViewModel.f7360k;
        c1 c1Var = new c1(zStartActivityFromRecents, this.f23836k, this.f23834i, this.f23837l, null);
        this.f23832e = 1;
        if (BuildersKt.withContext(coroutineDispatcher, c1Var, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        MutableSharedFlow event = HoneySharedDataKt.getEvent(taskViewModel.f7365p, "PredictionSuggestedAppsLaunch");
        if (event != null) {
            ComponentName component = task.key.getComponent();
            gi.k.l(component, "task.key.component");
            this.f23832e = 2;
            if (event.emit(component, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        return mm.n.f17980a;
    }
}

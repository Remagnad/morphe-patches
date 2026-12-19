package ue;

import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class q0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f23946e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ TaskListViewModel f23947h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f23948i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ boolean f23949j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public q0(TaskListViewModel taskListViewModel, int i6, boolean z2, Continuation continuation) {
        super(2, continuation);
        this.f23947h = taskListViewModel;
        this.f23948i = i6;
        this.f23949j = z2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new q0(this.f23947h, this.f23948i, this.f23949j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((q0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f23946e;
        TaskListViewModel taskListViewModel = this.f23947h;
        if (i6 == 0) {
            uh.a.l0(obj);
            MutableSharedFlow event = HoneySharedDataKt.getEvent(taskListViewModel.f7325k, "CloseRecents");
            if (event != null) {
                Integer numBoxInt = Boxing.boxInt(this.f23948i);
                this.f23946e = 1;
                if (event.emit(numBoxInt, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        if (this.f23949j) {
            taskListViewModel.f7327l.gotoScreen(HomeScreen.Normal.INSTANCE);
        }
        return mm.n.f17980a;
    }
}

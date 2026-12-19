package ie;

import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class j extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f14383e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ n f14384h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ TaskListViewModel f14385i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ TaskViewModel f14386j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ o f14387k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j(n nVar, TaskListViewModel taskListViewModel, TaskViewModel taskViewModel, o oVar, Continuation continuation) {
        super(2, continuation);
        this.f14384h = nVar;
        this.f14385i = taskListViewModel;
        this.f14386j = taskViewModel;
        this.f14387k = oVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new j(this.f14384h, this.f14385i, this.f14386j, this.f14387k, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((j) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f14383e;
        if (i6 == 0) {
            uh.a.l0(obj);
            n nVar = this.f14384h;
            MutableSharedFlow event = HoneySharedDataKt.getEvent(nVar.a().getHoneySharedData(), "GestureMoveEvent");
            if (event == null) {
                return mm.n.f17980a;
            }
            i iVar = new i(nVar, this.f14385i, this.f14386j, this.f14387k);
            this.f14383e = 1;
            if (event.collect(iVar, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        throw new androidx.fragment.app.y();
    }
}

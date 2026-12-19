package ie;

import com.honeyspace.recents.OverviewEventHandler;
import com.honeyspace.sdk.source.entity.OverviewEvent;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import java.lang.ref.WeakReference;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class a0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f14308e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ OverviewEventHandler f14309h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ b0 f14310i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ WeakReference f14311j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ TaskListViewModel f14312k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ sf.b f14313l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a0(OverviewEventHandler overviewEventHandler, b0 b0Var, WeakReference weakReference, TaskListViewModel taskListViewModel, sf.b bVar, Continuation continuation) {
        super(2, continuation);
        this.f14309h = overviewEventHandler;
        this.f14310i = b0Var;
        this.f14311j = weakReference;
        this.f14312k = taskListViewModel;
        this.f14313l = bVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new a0(this.f14309h, this.f14310i, this.f14311j, this.f14312k, this.f14313l, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((a0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f14308e;
        if (i6 == 0) {
            uh.a.l0(obj);
            MutableSharedFlow<OverviewEvent> overviewCommand = this.f14309h.getOverviewCommand();
            z zVar = new z(this.f14310i, this.f14311j, this.f14312k, this.f14313l);
            this.f14308e = 1;
            if (overviewCommand.collect(zVar, this) == coroutine_suspended) {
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

package ue;

import com.honeyspace.sdk.source.HomeUpDataSource;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class v extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f23967e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ TaskListViewModel f23968h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public v(TaskListViewModel taskListViewModel, Continuation continuation) {
        super(2, continuation);
        this.f23968h = taskListViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        v vVar = new v(this.f23968h, continuation);
        vVar.f23967e = obj;
        return vVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        v vVar = (v) create((HomeUpDataSource.HomeUpFeature) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        vVar.invokeSuspend(nVar);
        return nVar;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0028  */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        boolean z2;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        boolean enabled = ((HomeUpDataSource.HomeUpFeature) this.f23967e).getEnabled();
        TaskListViewModel taskListViewModel = this.f23968h;
        taskListViewModel.f7320h0 = enabled;
        if (taskListViewModel.f7320h0) {
            z2 = gi.k.d(taskListViewModel.f7322i0.getValue(), Boxing.boxBoolean(true));
        }
        TaskListViewModel.b(taskListViewModel, z2);
        return mm.n.f17980a;
    }
}

package bf;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.Outcome;
import com.honeyspace.ui.honeypots.taskswitcher.viewmodel.TaskSwitcherViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends SuspendLambda implements e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f3804e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ TaskSwitcherViewModel f3805h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(TaskSwitcherViewModel taskSwitcherViewModel, Continuation continuation) {
        super(2, continuation);
        this.f3805h = taskSwitcherViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        b bVar = new b(this.f3805h, continuation);
        bVar.f3804e = obj;
        return bVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        b bVar = (b) create((Outcome) obj, (Continuation) obj2);
        n nVar = n.f17980a;
        bVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Outcome outcome = (Outcome) this.f3804e;
        boolean z2 = outcome instanceof Outcome.Progress;
        TaskSwitcherViewModel taskSwitcherViewModel = this.f3805h;
        if (z2) {
            ye.a aVar = (ye.a) ((Outcome.Progress) outcome).getData();
            if (aVar != null) {
                taskSwitcherViewModel.a(aVar, -1);
            }
        } else if (outcome instanceof Outcome.Success) {
            taskSwitcherViewModel.f7378k.setValue(taskSwitcherViewModel.f7376i);
        } else if (outcome instanceof Outcome.Failure) {
            LogTagBuildersKt.info(taskSwitcherViewModel, "loading running task list failed");
            taskSwitcherViewModel.f7376i.clear();
            taskSwitcherViewModel.f7378k.setValue(taskSwitcherViewModel.f7376i);
        }
        return n.f17980a;
    }
}

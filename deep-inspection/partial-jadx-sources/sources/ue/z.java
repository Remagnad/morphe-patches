package ue;

import com.honeyspace.sdk.source.entity.SettingsKey;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class z extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f23989e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ TaskListViewModel f23990h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public z(TaskListViewModel taskListViewModel, Continuation continuation) {
        super(2, continuation);
        this.f23990h = taskListViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        z zVar = new z(this.f23990h, continuation);
        zVar.f23989e = obj;
        return zVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        z zVar = (z) create((Integer) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        zVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Integer num = (Integer) this.f23989e;
        if (num != null) {
            num.intValue();
        }
        SettingsKey settingsKey = TaskListViewModel.A0;
        TaskListViewModel taskListViewModel = this.f23990h;
        taskListViewModel.getClass();
        taskListViewModel.t();
        return mm.n.f17980a;
    }
}

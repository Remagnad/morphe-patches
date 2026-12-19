package ue;

import com.android.systemui.shared.recents.model.Task;
import com.android.systemui.shared.system.PackageManagerWrapper;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import java.util.function.Consumer;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class e0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f23841e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Task.TaskKey f23842h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ TaskListViewModel f23843i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ Consumer f23844j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e0(Task.TaskKey taskKey, TaskListViewModel taskListViewModel, Consumer consumer, Continuation continuation) {
        super(2, continuation);
        this.f23842h = taskKey;
        this.f23843i = taskListViewModel;
        this.f23844j = consumer;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        e0 e0Var = new e0(this.f23842h, this.f23843i, this.f23844j, continuation);
        e0Var.f23841e = obj;
        return e0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        e0 e0Var = (e0) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        e0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        CoroutineScope coroutineScope = (CoroutineScope) this.f23841e;
        PackageManagerWrapper packageManagerWrapper = PackageManagerWrapper.getInstance();
        Task.TaskKey taskKey = this.f23842h;
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, this.f23843i.f7333o, null, new d0(this.f23844j, packageManagerWrapper.getActivityInfo(taskKey.getComponent(), taskKey.userId) == null, null), 2, null);
        return mm.n.f17980a;
    }
}

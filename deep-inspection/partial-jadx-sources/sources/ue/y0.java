package ue;

import com.android.systemui.shared.recents.model.Task;
import com.honeyspace.ui.common.taskScene.domain.repository.AppLockRepository;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskViewModel;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.FlowCollector;

/* JADX INFO: loaded from: classes2.dex */
public final class y0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public TaskViewModel f23981e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Iterator f23982h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f23983i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f23984j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public /* synthetic */ Object f23985k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ List f23986l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ boolean f23987m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ TaskViewModel f23988n;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public y0(List list, boolean z2, TaskViewModel taskViewModel, Continuation continuation) {
        super(2, continuation);
        this.f23986l = list;
        this.f23987m = z2;
        this.f23988n = taskViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        y0 y0Var = new y0(this.f23986l, this.f23987m, this.f23988n, continuation);
        y0Var.f23985k = obj;
        return y0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((y0) create((FlowCollector) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        FlowCollector flowCollector;
        Iterator it;
        boolean z2;
        TaskViewModel taskViewModel;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f23984j;
        if (i6 == 0) {
            uh.a.l0(obj);
            flowCollector = (FlowCollector) this.f23985k;
            it = this.f23986l.iterator();
            z2 = this.f23987m;
            taskViewModel = this.f23988n;
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            z2 = this.f23983i;
            it = this.f23982h;
            taskViewModel = this.f23981e;
            flowCollector = (FlowCollector) this.f23985k;
            uh.a.l0(obj);
        }
        while (it.hasNext()) {
            Boolean boolBoxBoolean = Boxing.boxBoolean(z2 && ((AppLockRepository) taskViewModel.f7369t.getValue()).isAppLocked((Task) it.next()));
            this.f23985k = flowCollector;
            this.f23981e = taskViewModel;
            this.f23982h = it;
            this.f23983i = z2;
            this.f23984j = 1;
            if (flowCollector.emit(boolBoxBoolean, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        return mm.n.f17980a;
    }
}

package pf;

import com.honeyspace.ui.common.Outcome;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class i2 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public WorkspaceViewModel f20116e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Iterator f20117h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f20118i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f20119j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i2(WorkspaceViewModel workspaceViewModel, Continuation continuation) {
        super(2, continuation);
        this.f20119j = workspaceViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new i2(this.f20119j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((i2) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Iterator it;
        WorkspaceViewModel workspaceViewModel;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f20118i;
        WorkspaceViewModel workspaceViewModel2 = this.f20119j;
        if (i6 == 0) {
            uh.a.l0(obj);
            it = workspaceViewModel2.Y1.iterator();
            workspaceViewModel = workspaceViewModel2;
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            it = this.f20117h;
            workspaceViewModel = this.f20116e;
            uh.a.l0(obj);
        }
        while (it.hasNext()) {
            Outcome outcome = (Outcome) it.next();
            this.f20116e = workspaceViewModel;
            this.f20117h = it;
            this.f20118i = 1;
            if (WorkspaceViewModel.j(workspaceViewModel, outcome, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        workspaceViewModel2.Y1.clear();
        return mm.n.f17980a;
    }
}

package pf;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class b2 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f20025e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f20026h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b2(WorkspaceViewModel workspaceViewModel, Continuation continuation) {
        super(2, continuation);
        this.f20026h = workspaceViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new b2(this.f20026h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((b2) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f20025e;
        if (i6 == 0) {
            uh.a.l0(obj);
            WorkspaceViewModel workspaceViewModel = this.f20026h;
            lf.s sVar = workspaceViewModel.X;
            gi.k.j(sVar);
            int iconSize = sVar.f17052p.getIconSize();
            LogTagBuildersKt.info(workspaceViewModel, "notifyChangedIconSize " + iconSize);
            MutableSharedFlow event = HoneySharedDataKt.getEvent(workspaceViewModel.f7600n, "UpdateWorkspaceIconSize");
            if (event != null) {
                Integer numBoxInt = Boxing.boxInt(iconSize);
                this.f20025e = 1;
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
        return mm.n.f17980a;
    }
}

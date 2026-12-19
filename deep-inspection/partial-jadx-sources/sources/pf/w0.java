package pf;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.entity.PackageOperation;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import java.util.ArrayList;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;

/* JADX INFO: loaded from: classes2.dex */
public final class w0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f20304e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f20305h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public w0(WorkspaceViewModel workspaceViewModel, Continuation continuation) {
        super(2, continuation);
        this.f20305h = workspaceViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new w0(this.f20305h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((w0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f20304e;
        if (i6 == 0) {
            uh.a.l0(obj);
            this.f20304e = 1;
            if (DelayKt.delay(450L, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        WorkspaceViewModel workspaceViewModel = this.f20305h;
        workspaceViewModel.S = null;
        if (!workspaceViewModel.Q) {
            ArrayList arrayList = workspaceViewModel.R;
            if (!arrayList.isEmpty()) {
                LogTagBuildersKt.info(workspaceViewModel, "start pending operations. size = " + arrayList.size());
                Iterator it = nm.m.Q0(arrayList).iterator();
                while (it.hasNext()) {
                    workspaceViewModel.f7591k.pendingPackageOperation((PackageOperation) it.next());
                }
                arrayList.clear();
                workspaceViewModel.G0();
            }
        }
        return mm.n.f17980a;
    }
}

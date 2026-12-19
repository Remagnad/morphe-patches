package pf;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class r0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f20247e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ lf.i0 f20248h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ boolean f20249i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public r0(WorkspaceViewModel workspaceViewModel, lf.i0 i0Var, boolean z2, Continuation continuation) {
        super(2, continuation);
        this.f20247e = workspaceViewModel;
        this.f20248h = i0Var;
        this.f20249i = z2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new r0(this.f20247e, this.f20248h, this.f20249i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        r0 r0Var = (r0) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        r0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        StringBuilder sb2 = new StringBuilder("createShortcutTypeItem, ");
        lf.i0 i0Var = this.f20248h;
        sb2.append(i0Var);
        String string = sb2.toString();
        WorkspaceViewModel workspaceViewModel = this.f20247e;
        LogTagBuildersKt.info(workspaceViewModel, string);
        if (this.f20249i) {
            ((jf.q) workspaceViewModel.f7588j).v(i0Var);
        } else {
            ((jf.q) workspaceViewModel.f7588j).D(i0Var);
        }
        return mm.n.f17980a;
    }
}

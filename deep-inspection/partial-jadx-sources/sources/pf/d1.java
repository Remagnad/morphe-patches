package pf;

import com.honeyspace.sdk.source.entity.PackageOperation;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class d1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f20046e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ PackageOperation f20047h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d1(PackageOperation packageOperation, WorkspaceViewModel workspaceViewModel, Continuation continuation) {
        super(2, continuation);
        this.f20046e = workspaceViewModel;
        this.f20047h = packageOperation;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new d1(this.f20047h, this.f20046e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        d1 d1Var = (d1) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        d1Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        this.f20046e.p(((PackageOperation.ShortcutChanged) this.f20047h).getPackageName());
        return mm.n.f17980a;
    }
}

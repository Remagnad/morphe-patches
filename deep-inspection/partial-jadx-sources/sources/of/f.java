package of;

import com.honeyspace.ui.honeypots.workspace.presentation.DeletePageLayout;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ int f19028e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ DeletePageLayout f19029h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f19030i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(DeletePageLayout deletePageLayout, WorkspaceViewModel workspaceViewModel, Continuation continuation) {
        super(2, continuation);
        this.f19029h = deletePageLayout;
        this.f19030i = workspaceViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        f fVar = new f(this.f19029h, this.f19030i, continuation);
        fVar.f19028e = ((Number) obj).intValue();
        return fVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        f fVar = (f) create(Integer.valueOf(((Number) obj).intValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        fVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        int iY = this.f19030i.Y(this.f19028e);
        DeletePageLayout deletePageLayout = this.f19029h;
        deletePageLayout.f7453n = iY;
        DeletePageLayout.h(deletePageLayout, 3);
        return mm.n.f17980a;
    }
}

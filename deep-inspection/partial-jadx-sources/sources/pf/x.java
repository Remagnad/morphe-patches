package pf;

import androidx.lifecycle.ViewModelKt;
import com.honeyspace.sdk.source.entity.PendingItem;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class x extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ PendingItem f20311e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f20312h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ lf.i0 f20313i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public x(PendingItem pendingItem, WorkspaceViewModel workspaceViewModel, lf.i0 i0Var, Continuation continuation) {
        super(2, continuation);
        this.f20311e = pendingItem;
        this.f20312h = workspaceViewModel;
        this.f20313i = i0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new x(this.f20311e, this.f20312h, this.f20313i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        x xVar = (x) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        xVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        PendingItem pendingItem = this.f20311e;
        int widgetId = pendingItem.getWidgetId();
        WorkspaceViewModel workspaceViewModel = this.f20312h;
        int widgetId2 = widgetId != -1 ? pendingItem.getWidgetId() : workspaceViewModel.y(pendingItem.getComponentName(), pendingItem.getUser());
        int iQ = ((jf.q) workspaceViewModel.f7588j).q();
        String strFlattenToShortString = pendingItem.getComponentName().flattenToShortString();
        gi.k.l(strFlattenToShortString, "pendingItem.componentName.flattenToShortString()");
        int spanX = pendingItem.getSpanX();
        int spanY = pendingItem.getSpanY();
        lf.i0 i0Var = this.f20313i;
        lf.h0 h0Var = new lf.h0(iQ, widgetId2, strFlattenToShortString, spanX, spanY, i0Var.c(), i0Var.d(), i0Var.e(), pendingItem.getUser());
        ((jf.q) workspaceViewModel.f7588j).v(h0Var);
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(workspaceViewModel), null, null, new a0(workspaceViewModel, i0Var.c(), i0Var.d(), i0Var.e(), h0Var, null), 3, null);
        return mm.n.f17980a;
    }
}

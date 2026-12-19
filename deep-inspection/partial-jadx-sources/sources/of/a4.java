package of;

import androidx.lifecycle.ViewModelKt;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.PendingItem;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes2.dex */
public final class a4 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f18941e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ b5 f18942h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a4(b5 b5Var, Continuation continuation) {
        super(2, continuation);
        this.f18942h = b5Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        a4 a4Var = new a4(this.f18942h, continuation);
        a4Var.f18941e = obj;
        return a4Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        a4 a4Var = (a4) create((mm.f) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        a4Var.invokeSuspend(nVar);
        return nVar;
    }

    /* JADX WARN: Code duplicated, block: B:11:0x006d  */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        mm.f fVar = (mm.f) this.f18941e;
        WorkspaceViewModel workspaceViewModelK = this.f18942h.k();
        Object obj2 = (BaseItem) fVar.f17966e;
        BaseItem baseItem = (BaseItem) fVar.f17967h;
        workspaceViewModelK.getClass();
        gi.k.m(obj2, "targetItem");
        gi.k.m(baseItem, "addItem");
        LogTagBuildersKt.info(workspaceViewModelK, "create StackedWidget with button");
        workspaceViewModelK.e0().d(true);
        PendingItem pendingItem = (PendingItem) baseItem;
        int iY = workspaceViewModelK.y(pendingItem.getComponentName(), pendingItem.getUser());
        pendingItem.setWidgetId(iY);
        if (pendingItem.getWidgetFromAddItemActivity()) {
            lf.i0 i0Var = (lf.i0) obj2;
            workspaceViewModelK.F(i0Var);
            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(workspaceViewModelK), null, null, new pf.x(pendingItem, workspaceViewModelK, i0Var, null), 3, null);
        } else {
            um.e eVar = workspaceViewModelK.f7614r1;
            if (eVar == null) {
                gi.k.Z("widgetConfigurationRunnable");
                throw null;
            }
            if (((Boolean) eVar.invoke(Integer.valueOf(iY), Boolean.TRUE)).booleanValue()) {
                workspaceViewModelK.f7605o1 = pendingItem;
                workspaceViewModelK.f7608p1 = (lf.i0) obj2;
            } else {
                lf.i0 i0Var2 = (lf.i0) obj2;
                workspaceViewModelK.F(i0Var2);
                BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(workspaceViewModelK), null, null, new pf.x(pendingItem, workspaceViewModelK, i0Var2, null), 3, null);
            }
        }
        return mm.n.f17980a;
    }
}

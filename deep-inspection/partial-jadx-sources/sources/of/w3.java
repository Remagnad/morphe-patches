package of;

import android.content.Intent;
import com.honeyspace.sdk.source.entity.AddWidgetAndShortcutData;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.PendingItem;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class w3 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f19338e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ b5 f19339h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public w3(b5 b5Var, Continuation continuation) {
        super(2, continuation);
        this.f19339h = b5Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        w3 w3Var = new w3(this.f19339h, continuation);
        w3Var.f19338e = obj;
        return w3Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        w3 w3Var = (w3) create((AddWidgetAndShortcutData) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        w3Var.invokeSuspend(nVar);
        return nVar;
    }

    /* JADX WARN: Code duplicated, block: B:20:0x007f  */
    /* JADX WARN: Code duplicated, block: B:22:0x0085  */
    /* JADX WARN: Code duplicated, block: B:23:0x0089  */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        AddWidgetAndShortcutData addWidgetAndShortcutData = (AddWidgetAndShortcutData) this.f19338e;
        if (addWidgetAndShortcutData.getStackedWidgetId() == -1 && (addWidgetAndShortcutData.getWidgetItem() instanceof PendingItem)) {
            b5 b5Var = this.f19339h;
            int iIntValue = b5Var.h().getDefaultRank().getValue().intValue();
            WorkspaceViewModel workspaceViewModelK = b5Var.k();
            BaseItem widgetItem = addWidgetAndShortcutData.getWidgetItem();
            gi.k.k(widgetItem, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.PendingItem");
            PendingItem pendingItem = (PendingItem) widgetItem;
            workspaceViewModelK.getClass();
            if (!pendingItem.isShortcut()) {
                if (!(pendingItem.getWidgetId() != -1)) {
                    int iY = workspaceViewModelK.y(pendingItem.getComponentName(), pendingItem.getUser());
                    pendingItem.setWidgetId(iY);
                    um.e eVar = workspaceViewModelK.f7614r1;
                    if (eVar == null) {
                        gi.k.Z("widgetConfigurationRunnable");
                        throw null;
                    }
                    if (((Boolean) eVar.invoke(Integer.valueOf(iY), Boolean.FALSE)).booleanValue()) {
                        workspaceViewModelK.f7605o1 = pendingItem;
                    } else {
                        workspaceViewModelK.t(pendingItem, iIntValue, new Intent());
                    }
                } else if (pendingItem.isShortcut()) {
                    workspaceViewModelK.P0(pendingItem);
                } else {
                    workspaceViewModelK.t(pendingItem, iIntValue, new Intent());
                }
            } else if (pendingItem.isShortcut()) {
                workspaceViewModelK.P0(pendingItem);
            } else {
                workspaceViewModelK.t(pendingItem, iIntValue, new Intent());
            }
        }
        return mm.n.f17980a;
    }
}

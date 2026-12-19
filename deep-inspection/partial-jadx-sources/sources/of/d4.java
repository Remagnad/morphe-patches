package of;

import androidx.lifecycle.ViewModelKt;
import com.honeyspace.sdk.database.field.HiddenType;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.HideAppsSharedEventData;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes2.dex */
public final class d4 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f19013e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ b5 f19014h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d4(b5 b5Var, Continuation continuation) {
        super(2, continuation);
        this.f19014h = b5Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        d4 d4Var = new d4(this.f19014h, continuation);
        d4Var.f19013e = obj;
        return d4Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        d4 d4Var = (d4) create((HideAppsSharedEventData) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        d4Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        HideAppsSharedEventData hideAppsSharedEventData = (HideAppsSharedEventData) this.f19013e;
        b5 b5Var = this.f19014h;
        b5Var.k().k0(hideAppsSharedEventData.getHiddenType(), hideAppsSharedEventData.getHideItems());
        WorkspaceViewModel workspaceViewModelK = b5Var.k();
        HiddenType hiddenType = hideAppsSharedEventData.getHiddenType();
        List<ComponentKey> showItems = hideAppsSharedEventData.getShowItems();
        workspaceViewModelK.getClass();
        gi.k.m(hiddenType, "hiddenType");
        gi.k.m(showItems, "showItems");
        if (workspaceViewModelK.U1) {
            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(workspaceViewModelK), null, null, new pf.j2(workspaceViewModelK, hiddenType, showItems, null), 3, null);
        }
        return mm.n.f17980a;
    }
}

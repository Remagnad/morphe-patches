package of;

import androidx.lifecycle.ViewModelKt;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.CreateFolderData;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import com.samsung.android.gtscell.data.FieldName;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes2.dex */
public final class z3 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f19402e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ b5 f19403h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public z3(b5 b5Var, Continuation continuation) {
        super(2, continuation);
        this.f19403h = b5Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        z3 z3Var = new z3(this.f19403h, continuation);
        z3Var.f19402e = obj;
        return z3Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        z3 z3Var = (z3) create((CreateFolderData) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        z3Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        CreateFolderData createFolderData = (CreateFolderData) this.f19402e;
        boolean z2 = createFolderData.getOpenFolderId() != -1;
        StringBuilder sb2 = new StringBuilder("setCreateFolderEventHandler: ");
        sb2.append(z2);
        sb2.append(" ");
        b5 b5Var = this.f19403h;
        sb2.append(b5Var);
        LogTagBuildersKt.info(b5Var, sb2.toString());
        if (z2) {
            int iIntValue = b5Var.h().getDefaultRank().getValue().intValue();
            WorkspaceViewModel workspaceViewModelK = b5Var.k();
            List<BaseItem> selectedItems = createFolderData.getSelectedItems();
            int openFolderId = createFolderData.getOpenFolderId();
            workspaceViewModelK.getClass();
            gi.k.m(selectedItems, FieldName.ITEMS);
            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(workspaceViewModelK), null, null, new pf.n0(workspaceViewModelK, iIntValue, openFolderId, selectedItems, null), 3, null);
        } else {
            b5Var.k().C(createFolderData.getSelectedItems());
        }
        return mm.n.f17980a;
    }
}

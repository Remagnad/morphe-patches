package pf;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.ui.common.model.AppItemCreator;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class r extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f20242e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f20243h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f20244i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ ItemData f20245j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ int f20246k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public r(WorkspaceViewModel workspaceViewModel, int i6, ItemData itemData, int i10, Continuation continuation) {
        super(2, continuation);
        this.f20243h = workspaceViewModel;
        this.f20244i = i6;
        this.f20245j = itemData;
        this.f20246k = i10;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new r(this.f20243h, this.f20244i, this.f20245j, this.f20246k, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((r) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object objCreate;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f20242e;
        mm.n nVar = mm.n.f17980a;
        WorkspaceViewModel workspaceViewModel = this.f20243h;
        if (i6 != 0) {
            if (i6 == 1) {
                uh.a.l0(obj);
                objCreate = obj;
            } else {
                if (i6 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return nVar;
        }
        uh.a.l0(obj);
        AppItemCreator appItemCreator = workspaceViewModel.A;
        int i10 = this.f20244i;
        ItemData itemData = this.f20245j;
        String component = itemData.getComponent();
        gi.k.j(component);
        ComponentKey componentKey = new ComponentKey(component, itemData.getProfileId());
        this.f20242e = 1;
        objCreate = appItemCreator.create(i10, itemData, componentKey, (24 & 8) != 0 ? false : false, (24 & 16) != 0 ? false : false, this);
        if (objCreate == coroutine_suspended) {
            return coroutine_suspended;
        }
        lf.b0 b0Var = new lf.b0((AppItem) objCreate, -1, -1, -1);
        lf.i0 i0VarH0 = workspaceViewModel.h0(this.f20246k);
        if (i0VarH0 != null) {
            if (!i0VarH0.isFolderItem()) {
                LogTagBuildersKt.info(workspaceViewModel, "targetFolderData type is wrong : " + i0VarH0);
                return nVar;
            }
            BaseItem item = i0VarH0.getItem();
            gi.k.k(item, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.FolderItem");
            MutableSharedFlow<FolderItem.AddItemToLastRank> addItemToLastRank = ((FolderItem) item).getFolderEvent().getAddItemToLastRank();
            FolderItem.AddItemToLastRank addItemToLastRank2 = new FolderItem.AddItemToLastRank(b0Var.f16896m, true, false, false, false, 28, null);
            this.f20242e = 2;
            if (addItemToLastRank.emit(addItemToLastRank2, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        return nVar;
    }
}

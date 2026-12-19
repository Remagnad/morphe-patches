package hb;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.ChangeDialerEventData;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.ui.common.model.ChangeDialer;
import com.honeyspace.ui.honeypots.folder.viewmodel.FolderViewModel;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class n0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public cb.n f13125e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public AppItem f13126h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f13127i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public /* synthetic */ Object f13128j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ FolderViewModel f13129k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n0(FolderViewModel folderViewModel, Continuation continuation) {
        super(2, continuation);
        this.f13129k = folderViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        n0 n0Var = new n0(this.f13129k, continuation);
        n0Var.f13128j = obj;
        return n0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((n0) create((ChangeDialerEventData) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object next;
        cb.n nVar;
        AppItem appItem;
        FolderViewModel folderViewModel;
        cb.n nVar2;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f13127i;
        mm.n nVar3 = mm.n.f17980a;
        if (i6 == 0) {
            uh.a.l0(obj);
            ChangeDialerEventData changeDialerEventData = (ChangeDialerEventData) this.f13128j;
            int folderItemId = changeDialerEventData.getFolderItemId();
            String toBeSet = changeDialerEventData.getToBeSet();
            if (folderItemId != -1) {
                FolderViewModel folderViewModel2 = this.f13129k;
                if (folderItemId == folderViewModel2.f13069i && toBeSet != null) {
                    Iterator<T> it = folderViewModel2.f13073k.iterator();
                    do {
                        if (!it.hasNext()) {
                            next = null;
                            break;
                        }
                        next = it.next();
                        nVar2 = (cb.n) next;
                    } while (!(nVar2.d().getId() == changeDialerEventData.getChildItemId() && (nVar2.d() instanceof AppItem)));
                    nVar = (cb.n) next;
                    if (nVar != null) {
                        boolean changeWorkspaceNeeded = changeDialerEventData.getChangeWorkspaceNeeded();
                        ChangeDialer changeDialer = folderViewModel2.P0;
                        if (changeWorkspaceNeeded) {
                            changeDialer.saveNeedToChangeWorkspacePref(changeDialerEventData.getValue(), changeDialerEventData.getDisplayType());
                        } else {
                            changeDialer.clearNeedToChangeWorkspacePref(changeDialerEventData.getDisplayType());
                        }
                        IconItem iconItemD = nVar.d();
                        gi.k.k(iconItemD, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
                        AppItem appItem2 = (AppItem) iconItemD;
                        appItem2.setComponent(new ComponentKey(toBeSet, appItem2.getComponent().getUser()));
                        folderViewModel2.f6844x0.b(nVar, folderViewModel2.f13069i);
                        this.f13128j = folderViewModel2;
                        this.f13125e = nVar;
                        this.f13126h = appItem2;
                        this.f13127i = 1;
                        if (FolderViewModel.y1(folderViewModel2, appItem2, this) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        appItem = appItem2;
                        folderViewModel = folderViewModel2;
                    }
                }
            }
            return nVar3;
        }
        if (i6 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        appItem = this.f13126h;
        nVar = this.f13125e;
        folderViewModel = (FolderViewModel) this.f13128j;
        uh.a.l0(obj);
        folderViewModel.E0.updateBadgeDirectly(nVar);
        i0.v1(folderViewModel, 0L, false, 3);
        LogTagBuildersKt.info(folderViewModel, "ChangeDialer: " + appItem + " " + folderViewModel.d0());
        return nVar3;
    }
}

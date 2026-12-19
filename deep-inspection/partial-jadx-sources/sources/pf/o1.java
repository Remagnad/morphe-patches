package pf;

import android.graphics.drawable.BitmapDrawable;
import androidx.databinding.ObservableArrayList;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.IconState;
import com.honeyspace.sdk.source.entity.OMCRefreshEventData;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import java.util.ArrayList;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class o1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f20209e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f20210h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public o1(WorkspaceViewModel workspaceViewModel, Continuation continuation) {
        super(2, continuation);
        this.f20210h = workspaceViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        o1 o1Var = new o1(this.f20210h, continuation);
        o1Var.f20209e = obj;
        return o1Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        o1 o1Var = (o1) create((OMCRefreshEventData) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        o1Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        WorkspaceViewModel workspaceViewModel;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        OMCRefreshEventData oMCRefreshEventData = (OMCRefreshEventData) this.f20209e;
        Iterator<T> it = oMCRefreshEventData.getUpdated().iterator();
        while (true) {
            boolean zHasNext = it.hasNext();
            workspaceViewModel = this.f20210h;
            if (!zHasNext) {
                break;
            }
            ItemData itemData = (ItemData) it.next();
            workspaceViewModel.f7618t.updateItem(itemData);
            ObservableArrayList observableArrayListT = workspaceViewModel.T();
            ArrayList arrayList = new ArrayList();
            for (Object obj2 : observableArrayListT) {
                if (((lf.i0) obj2).getItem() instanceof AppItem) {
                    arrayList.add(obj2);
                }
            }
            ArrayList<lf.i0> arrayList2 = new ArrayList();
            for (Object obj3 : arrayList) {
                if (((lf.i0) obj3).getItem().getId() == itemData.getId()) {
                    arrayList2.add(obj3);
                }
            }
            for (lf.i0 i0Var : arrayList2) {
                BaseItem item = i0Var.getItem();
                gi.k.k(item, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
                AppItem appItem = (AppItem) item;
                appItem.getIcon().postValue(workspaceViewModel.f7577e.getPackageManager().semGetDrawableForIconTray(new BitmapDrawable(workspaceViewModel.f7577e.getResources(), itemData.getIcon()), 16));
                appItem.getIconState().postValue(IconState.OMC_RESTORED);
                appItem.getLabel().postValue(itemData.getTitle());
                LogTagBuildersKt.info(workspaceViewModel, "updateChangedItem : " + i0Var.getItem());
            }
        }
        for (ItemData itemData2 : oMCRefreshEventData.getRemoved()) {
            workspaceViewModel.f7618t.deleteItem(itemData2, "omc Item removed");
            ObservableArrayList observableArrayListT2 = workspaceViewModel.T();
            ArrayList arrayList3 = new ArrayList();
            for (Object obj4 : observableArrayListT2) {
                if (((lf.i0) obj4).getItem() instanceof AppItem) {
                    arrayList3.add(obj4);
                }
            }
            ArrayList<lf.i0> arrayList4 = new ArrayList();
            for (Object obj5 : arrayList3) {
                if (((lf.i0) obj5).getItem().getId() == itemData2.getId()) {
                    arrayList4.add(obj5);
                }
            }
            for (lf.i0 i0Var2 : arrayList4) {
                workspaceViewModel.T().remove(i0Var2);
                LogTagBuildersKt.info(workspaceViewModel, "removeChangedItem : " + i0Var2.getItem());
            }
        }
        return mm.n.f17980a;
    }
}

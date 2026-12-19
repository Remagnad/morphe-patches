package ma;

import android.graphics.drawable.BitmapDrawable;
import androidx.databinding.ObservableArrayList;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.IconState;
import com.honeyspace.sdk.source.entity.OMCRefreshEventData;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import java.util.ArrayList;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class n0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f17644e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ApplistViewModel f17645h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n0(ApplistViewModel applistViewModel, Continuation continuation) {
        super(2, continuation);
        this.f17645h = applistViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        n0 n0Var = new n0(this.f17645h, continuation);
        n0Var.f17644e = obj;
        return n0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        n0 n0Var = (n0) create((OMCRefreshEventData) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        n0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        ApplistViewModel applistViewModel;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        OMCRefreshEventData oMCRefreshEventData = (OMCRefreshEventData) this.f17644e;
        Iterator<T> it = oMCRefreshEventData.getUpdated().iterator();
        while (true) {
            boolean zHasNext = it.hasNext();
            applistViewModel = this.f17645h;
            if (!zHasNext) {
                break;
            }
            ItemData itemData = (ItemData) it.next();
            applistViewModel.f6665l.updateItem(itemData);
            ObservableArrayList observableArrayListI = applistViewModel.I();
            ArrayList arrayList = new ArrayList();
            for (Object obj2 : observableArrayListI) {
                if (((ha.e) obj2).c() instanceof AppItem) {
                    arrayList.add(obj2);
                }
            }
            ArrayList<ha.e> arrayList2 = new ArrayList();
            for (Object obj3 : arrayList) {
                if (((ha.e) obj3).c().getId() == itemData.getId()) {
                    arrayList2.add(obj3);
                }
            }
            for (ha.e eVar : arrayList2) {
                eVar.c().getIcon().postValue(applistViewModel.f6648e.getPackageManager().semGetDrawableForIconTray(new BitmapDrawable(applistViewModel.f6648e.getResources(), itemData.getIcon()), 16));
                eVar.c().getIconState().postValue(IconState.OMC_RESTORED);
                eVar.c().getLabel().postValue(itemData.getTitle());
                LogTagBuildersKt.info(applistViewModel, "updateChangedItem : " + eVar.c());
            }
        }
        for (ItemData itemData2 : oMCRefreshEventData.getRemoved()) {
            applistViewModel.f6665l.deleteItem(itemData2, "omc Item removed");
            ObservableArrayList observableArrayListI2 = applistViewModel.I();
            ArrayList arrayList3 = new ArrayList();
            for (Object obj4 : observableArrayListI2) {
                if (((ha.e) obj4).c() instanceof AppItem) {
                    arrayList3.add(obj4);
                }
            }
            ArrayList<ha.e> arrayList4 = new ArrayList();
            for (Object obj5 : arrayList3) {
                if (((ha.e) obj5).c().getId() == itemData2.getId()) {
                    arrayList4.add(obj5);
                }
            }
            for (ha.e eVar2 : arrayList4) {
                applistViewModel.I().remove(eVar2);
                ApplistViewModel.d0(applistViewModel, uh.a.c(eVar2), new ArrayList(), true, false, false, 112);
                applistViewModel.l0(false, true);
                LogTagBuildersKt.info(applistViewModel, "removeChangedItem : " + eVar2.c());
            }
        }
        return mm.n.f17980a;
    }
}

package jc;

import android.graphics.drawable.BitmapDrawable;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.IconState;
import com.honeyspace.sdk.source.entity.OMCRefreshEventData;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import java.util.ArrayList;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class k0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f15306e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ HotseatViewModel f15307h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k0(HotseatViewModel hotseatViewModel, Continuation continuation) {
        super(2, continuation);
        this.f15307h = hotseatViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        k0 k0Var = new k0(this.f15307h, continuation);
        k0Var.f15306e = obj;
        return k0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        k0 k0Var = (k0) create((OMCRefreshEventData) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        k0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        HotseatViewModel hotseatViewModel;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        OMCRefreshEventData oMCRefreshEventData = (OMCRefreshEventData) this.f15306e;
        Iterator<T> it = oMCRefreshEventData.getUpdated().iterator();
        while (true) {
            boolean zHasNext = it.hasNext();
            hotseatViewModel = this.f15307h;
            if (!zHasNext) {
                break;
            }
            ItemData itemData = (ItemData) it.next();
            hotseatViewModel.f6994l.updateItem(itemData);
            ArrayList arrayListJ = hotseatViewModel.J();
            ArrayList arrayList = new ArrayList();
            for (Object obj2 : arrayListJ) {
                if (((fc.i) obj2).b() instanceof AppItem) {
                    arrayList.add(obj2);
                }
            }
            ArrayList<fc.i> arrayList2 = new ArrayList();
            for (Object obj3 : arrayList) {
                if (((fc.i) obj3).b().getId() == itemData.getId()) {
                    arrayList2.add(obj3);
                }
            }
            for (fc.i iVar : arrayList2) {
                IconItem iconItemB = iVar.b();
                gi.k.k(iconItemB, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
                AppItem appItem = (AppItem) iconItemB;
                appItem.getIcon().postValue(hotseatViewModel.f6983e.getPackageManager().semGetDrawableForIconTray(new BitmapDrawable(hotseatViewModel.f6983e.getResources(), itemData.getIcon()), 16));
                appItem.getIconState().postValue(IconState.OMC_RESTORED);
                appItem.getLabel().postValue(itemData.getTitle());
                LogTagBuildersKt.info(hotseatViewModel, "updateChangedItem : " + iVar.b());
            }
        }
        for (ItemData itemData2 : oMCRefreshEventData.getRemoved()) {
            hotseatViewModel.f6994l.deleteItem(itemData2, "omc Item removed");
            ArrayList arrayListJ2 = hotseatViewModel.J();
            ArrayList arrayList3 = new ArrayList();
            for (Object obj4 : arrayListJ2) {
                if (((fc.i) obj4).b() instanceof AppItem) {
                    arrayList3.add(obj4);
                }
            }
            ArrayList<fc.i> arrayList4 = new ArrayList();
            for (Object obj5 : arrayList3) {
                if (((fc.i) obj5).b().getId() == itemData2.getId()) {
                    arrayList4.add(obj5);
                }
            }
            for (fc.i iVar2 : arrayList4) {
                hotseatViewModel.J().remove(iVar2);
                LogTagBuildersKt.info(hotseatViewModel, "removeChangedItem : " + iVar2.b());
            }
        }
        return mm.n.f17980a;
    }
}

package hb;

import android.graphics.drawable.BitmapDrawable;
import androidx.databinding.ObservableArrayList;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.IconState;
import com.honeyspace.sdk.source.entity.OMCRefreshEventData;
import com.honeyspace.ui.honeypots.folder.viewmodel.FolderViewModel;
import java.util.ArrayList;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class s0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f13151e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ FolderViewModel f13152h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public s0(FolderViewModel folderViewModel, Continuation continuation) {
        super(2, continuation);
        this.f13152h = folderViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        s0 s0Var = new s0(this.f13152h, continuation);
        s0Var.f13151e = obj;
        return s0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        s0 s0Var = (s0) create((OMCRefreshEventData) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        s0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        FolderViewModel folderViewModel;
        s0 s0Var = this;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        OMCRefreshEventData oMCRefreshEventData = (OMCRefreshEventData) s0Var.f13151e;
        kotlin.jvm.internal.v vVar = new kotlin.jvm.internal.v();
        ArrayList arrayList = new ArrayList();
        Iterator<T> it = oMCRefreshEventData.getUpdated().iterator();
        while (true) {
            boolean zHasNext = it.hasNext();
            folderViewModel = s0Var.f13152h;
            String str = "";
            if (!zHasNext) {
                break;
            }
            ItemData itemData = (ItemData) it.next();
            folderViewModel.V().updateItem(itemData);
            ObservableArrayList observableArrayListA0 = folderViewModel.a0();
            ArrayList arrayList2 = new ArrayList();
            for (Object obj2 : observableArrayListA0) {
                if (((cb.n) obj2).d() instanceof AppItem) {
                    arrayList2.add(obj2);
                }
            }
            ArrayList<cb.n> arrayList3 = new ArrayList();
            for (Object obj3 : arrayList2) {
                if (((cb.n) obj3).d().getId() == itemData.getId()) {
                    arrayList3.add(obj3);
                }
            }
            for (cb.n nVar : arrayList3) {
                IconItem iconItemD = nVar.d();
                gi.k.k(iconItemD, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
                AppItem appItem = (AppItem) iconItemD;
                appItem.getIcon().setValue(folderViewModel.L().getPackageManager().semGetDrawableForIconTray(new BitmapDrawable(folderViewModel.L().getResources(), itemData.getIcon()), 16));
                appItem.getIconState().setValue(IconState.OMC_RESTORED);
                appItem.getLabel().setValue(itemData.getTitle());
                vVar.f16615e = true;
                LogTagBuildersKt.info(folderViewModel, "UpdateOMCItems updated: " + nVar.d() + " " + folderViewModel.d0());
            }
            String iconPackage = itemData.getIconPackage();
            if (iconPackage != null) {
                str = iconPackage;
            }
            arrayList.add(str);
            s0Var = this;
        }
        ArrayList arrayList4 = new ArrayList();
        for (ItemData itemData2 : oMCRefreshEventData.getRemoved()) {
            folderViewModel.V().deleteItem(itemData2, "omc Item removed");
            ObservableArrayList observableArrayListA1 = folderViewModel.a0();
            ArrayList arrayList5 = new ArrayList();
            for (Object obj4 : observableArrayListA1) {
                if (((cb.n) obj4).d() instanceof AppItem) {
                    arrayList5.add(obj4);
                }
            }
            ArrayList<cb.n> arrayList6 = new ArrayList();
            for (Object obj5 : arrayList5) {
                if (((cb.n) obj5).d().getId() == itemData2.getId()) {
                    arrayList6.add(obj5);
                }
            }
            for (cb.n nVar2 : arrayList6) {
                folderViewModel.a0().remove(nVar2);
                arrayList4.add(nVar2);
                vVar.f16615e = true;
                String packageName = nVar2.c().getPackageName();
                gi.k.l(packageName, "it.getComponentName().packageName");
                arrayList.add(packageName);
                LogTagBuildersKt.info(folderViewModel, "UpdateOMCItems removed: " + nVar2.d() + " " + folderViewModel.d0());
            }
            String iconPackage2 = itemData2.getIconPackage();
            if (iconPackage2 == null) {
                iconPackage2 = "";
            }
            arrayList.add(iconPackage2);
        }
        i0.Z0(folderViewModel, arrayList4);
        if (vVar.f16615e) {
            LogTagBuildersKt.info(folderViewModel, "initOmcRefresh notifyItemChangeObserver " + folderViewModel.d0());
            i0.v1(folderViewModel, 0L, false, 3);
        }
        folderViewModel.H().invoke(arrayList);
        return mm.n.f17980a;
    }
}

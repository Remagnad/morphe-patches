package ka;

import androidx.databinding.ObservableArrayList;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class e1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f16247e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ y1 f16248h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e1(y1 y1Var, Continuation continuation) {
        super(2, continuation);
        this.f16248h = y1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        e1 e1Var = new e1(this.f16248h, continuation);
        e1Var.f16247e = obj;
        return e1Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((e1) create((BaseItem) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        BaseItem baseItem = (BaseItem) this.f16247e;
        boolean z2 = baseItem instanceof FolderItem;
        mm.n nVar = mm.n.f17980a;
        if (!z2) {
            return nVar;
        }
        y1 y1Var = this.f16248h;
        ApplistViewModel applistViewModelH = y1Var.h();
        FolderItem folderItem = (FolderItem) baseItem;
        d1 d1Var = new d1(y1Var, 0);
        applistViewModelH.getClass();
        gi.k.m(folderItem, "folderItem");
        boolean zB = applistViewModelH.B();
        Object obj2 = null;
        ObservableArrayList observableArrayList = applistViewModelH.C;
        if (zB) {
            for (Object obj3 : observableArrayList) {
                if (((ha.e) obj3).c().getId() == folderItem.getId()) {
                    obj2 = obj3;
                    break;
                }
            }
            ha.e eVar = (ha.e) obj2;
            if (eVar != null) {
                ApplistViewModel.s0(applistViewModelH, uh.a.O(eVar), new a2.c(17, applistViewModelH, folderItem), 2);
            }
            Map<IconItem, Integer> children = folderItem.getChildren();
            ArrayList arrayList = new ArrayList(children.size());
            Iterator<Map.Entry<IconItem, Integer>> it = children.entrySet().iterator();
            while (it.hasNext()) {
                IconItem key = it.next().getKey();
                gi.k.k(key, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
                arrayList.add(new ha.c((AppItem) key, -1, -1));
            }
            Iterator it2 = arrayList.iterator();
            while (it2.hasNext()) {
                applistViewModelH.m(observableArrayList, (ha.c) it2.next());
            }
            applistViewModelH.D0(true);
            d1Var.mo181invoke();
        } else {
            for (Object obj4 : observableArrayList) {
                if (((ha.e) obj4).c().getId() == folderItem.getId()) {
                    obj2 = obj4;
                    break;
                }
            }
            ha.e eVar2 = (ha.e) obj2;
            if (eVar2 != null) {
                observableArrayList.remove(eVar2);
                fa.q qVar = (fa.q) applistViewModelH.f6654h;
                qVar.e(eVar2, "removed from quick option");
                applistViewModelH.f6674o.writeRemoveFolderIdToPostPositionPref(folderItem);
                int iD = eVar2.d();
                int iE = eVar2.e();
                ArrayList arrayList2 = new ArrayList();
                for (Object obj5 : observableArrayList) {
                    if (((ha.e) obj5).d() == iD) {
                        arrayList2.add(obj5);
                    }
                }
                ArrayList<ha.e> arrayList3 = new ArrayList();
                for (Object obj6 : arrayList2) {
                    if (((ha.e) obj6).e() > iE) {
                        arrayList3.add(obj6);
                    }
                }
                for (ha.e eVar3 : arrayList3) {
                    eVar3.h(eVar3.e() - 1);
                    qVar.t(eVar3);
                }
                List listO = uh.a.O(eVar2);
                ArrayList arrayList4 = new ArrayList();
                for (Object obj7 : observableArrayList) {
                    if (((ha.e) obj7).d() == eVar2.d()) {
                        arrayList4.add(obj7);
                    }
                }
                applistViewModelH.f6655h0.j(listO, arrayList4, true, true, true, false, new r9.p(applistViewModelH, folderItem, eVar2, d1Var, 5), g1.r.f11524j);
            }
        }
        return nVar;
    }
}

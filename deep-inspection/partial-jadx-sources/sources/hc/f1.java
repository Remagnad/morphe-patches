package hc;

import com.honeyspace.common.Rune;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.database.field.HiddenType;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.HideAppsSharedEventData;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class f1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f13271e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ q1 f13272h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f1(q1 q1Var, Continuation continuation) {
        super(2, continuation);
        this.f13272h = q1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        f1 f1Var = new f1(this.f13272h, continuation);
        f1Var.f13271e = obj;
        return f1Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        f1 f1Var = (f1) create((HideAppsSharedEventData) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        f1Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        HideAppsSharedEventData hideAppsSharedEventData = (HideAppsSharedEventData) this.f13271e;
        HotseatViewModel hotseatViewModelK = this.f13272h.k();
        HiddenType hiddenType = hideAppsSharedEventData.getHiddenType();
        List<ComponentKey> hideItems = hideAppsSharedEventData.getHideItems();
        hotseatViewModelK.getClass();
        gi.k.m(hiddenType, "hiddenType");
        gi.k.m(hideItems, "hideList");
        Iterator<T> it = hideItems.iterator();
        loop0: while (true) {
            boolean zHasNext = it.hasNext();
            gc.a aVar = hotseatViewModelK.f6992k;
            if (!zHasNext) {
                if (hiddenType != HiddenType.GAME || !Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME() || hotseatViewModelK.D()) {
                    break;
                    break;
                    break;
                }
                ItemGroupData itemGroupData = (ItemGroupData) nm.m.I0(hotseatViewModelK.f6994l.getHoneyGroupData(HoneyType.HOTSEAT.getType(), hotseatViewModelK.P() ? DisplayType.MAIN : DisplayType.COVER));
                if (itemGroupData == null) {
                    break;
                }
                List<Integer> listO = uh.a.O(Integer.valueOf(itemGroupData.getId()));
                Iterator<T> it2 = hideItems.iterator();
                while (it2.hasNext()) {
                    String strFlattenToShortString = ((ComponentKey) it2.next()).getComponentName().flattenToShortString();
                    gi.k.l(strFlattenToShortString, "hiddenItem.componentName.flattenToShortString()");
                    dc.m mVar = (dc.m) aVar;
                    mVar.getClass();
                    mVar.f8717p.handleHiddenByContainer(strFlattenToShortString, listO, hiddenType, !mVar.f8715n.isHomeOnlySpace());
                }
                break;
            }
            ComponentKey componentKey = (ComponentKey) it.next();
            ArrayList arrayList = hotseatViewModelK.P;
            ArrayList<fc.i> arrayList2 = new ArrayList();
            for (Object obj2 : arrayList) {
                IconItem iconItemB = ((fc.i) obj2).b();
                if (iconItemB instanceof AppItem ? gi.k.d(((AppItem) iconItemB).getComponent(), componentKey) : false) {
                    arrayList2.add(obj2);
                }
            }
            for (fc.i iVar : arrayList2) {
                IconItem iconItemB2 = iVar.b();
                gi.k.k(iconItemB2, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.BaseItem");
                hotseatViewModelK.c0(iconItemB2);
                arrayList.remove(iVar);
                if (!(iVar instanceof fc.c)) {
                    break loop0;
                }
                dc.m mVar2 = (dc.m) aVar;
                mVar2.getClass();
                mVar2.f8717p.handleHidden(iVar.b().getId(), hiddenType, !mVar2.f8715n.isHomeOnlySpace());
                hotseatViewModelK.V();
                HotseatViewModel.j0(hotseatViewModelK, true, false, null, true, null, false, 54);
            }
        }
        return mm.n.f17980a;
    }
}

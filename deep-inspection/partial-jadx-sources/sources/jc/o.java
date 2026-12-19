package jc;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class o extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f15347e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ HotseatViewModel f15348h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ List f15349i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public o(HotseatViewModel hotseatViewModel, List list, Continuation continuation) {
        super(2, continuation);
        this.f15348h = hotseatViewModel;
        this.f15349i = list;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        o oVar = new o(this.f15348h, this.f15349i, continuation);
        oVar.f15347e = obj;
        return oVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        o oVar = (o) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        oVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        mm.n nVar;
        int i6;
        int i10;
        mm.n nVar2;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        List<BaseItem> list = this.f15349i;
        int id2 = ((BaseItem) nm.m.N0(list)).getId();
        HotseatViewModel hotseatViewModel = this.f15348h;
        fc.i iVarG = hotseatViewModel.G(id2);
        mm.n nVar3 = mm.n.f17980a;
        ArrayList arrayList = hotseatViewModel.P;
        if (iVarG != null) {
            int newHoneyId = hotseatViewModel.f6994l.getNewHoneyId();
            fc.f fVarN = hotseatViewModel.N(newHoneyId, iVarG.c());
            int iC = iVarG.c();
            LogTagBuildersKt.info(hotseatViewModel, "createFolder " + fVarN);
            int i11 = 0;
            for (BaseItem baseItem : list) {
                fc.i iVarG2 = hotseatViewModel.G(baseItem.getId());
                gc.a aVar = hotseatViewModel.f6992k;
                if (iVarG2 != null) {
                    if (iVarG2.c() < iVarG.c() && iC > 0) {
                        iC--;
                    }
                    i10 = i11 + 1;
                    ((dc.m) aVar).p(iVarG2, newHoneyId, i11, ContainerType.FOLDER);
                    arrayList.remove(iVarG2);
                    LogTagBuildersKt.info(hotseatViewModel, "createFolder update source in hotseat: " + iVarG2);
                    i6 = iC;
                    nVar2 = nVar3;
                } else {
                    i6 = iC;
                    i10 = i11;
                    nVar2 = null;
                }
                if (nVar2 == null) {
                    int id3 = baseItem.getId();
                    int i12 = i10 + 1;
                    ContainerType containerType = ContainerType.FOLDER;
                    dc.m mVar = (dc.m) aVar;
                    mVar.getClass();
                    gi.k.m(containerType, "containerType");
                    HoneyDataSource honeyDataSource = mVar.f8710i;
                    ItemData honeyData = honeyDataSource.getHoneyData(id3);
                    if (honeyData != null) {
                        mVar.q(honeyData, null, newHoneyId, i10, containerType);
                        honeyDataSource.updateItem(honeyData);
                    }
                    LogTagBuildersKt.info(hotseatViewModel, "createFolder update source in other: " + baseItem);
                    i11 = i12;
                } else {
                    iVarG = iVarG;
                    i11 = i10;
                }
                iVarG = iVarG;
                iC = i6;
            }
            if (arrayList.size() > iC) {
                hotseatViewModel.t(iC, fVarN);
            } else {
                hotseatViewModel.t(-1, fVarN);
            }
            HotseatViewModel.j0(hotseatViewModel, true, false, null, true, null, false, 54);
            hotseatViewModel.V();
            hotseatViewModel.f6982d0 = new mm.f(fVarN, 350L);
            nVar = nVar3;
        } else {
            nVar = null;
        }
        if (nVar == null) {
            int size = arrayList.size();
            Iterator it = list.iterator();
            while (it.hasNext()) {
                fc.i iVarG3 = hotseatViewModel.G(((BaseItem) it.next()).getId());
                if (iVarG3 != null) {
                    arrayList.remove(iVarG3);
                }
            }
            if (size != arrayList.size()) {
                HotseatViewModel.j0(hotseatViewModel, true, false, null, true, null, false, 54);
            }
        }
        return nVar3;
    }
}

package ma;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ItemData f17598e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ha.e f17599h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public ha.e f17600i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f17601j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ ItemData f17602k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ ApplistViewModel f17603l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ ArrayList f17604m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ List f17605n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final /* synthetic */ int f17606o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final /* synthetic */ ItemData f17607p;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(ItemData itemData, ApplistViewModel applistViewModel, ArrayList arrayList, List list, int i6, ItemData itemData2, Continuation continuation) {
        super(2, continuation);
        this.f17602k = itemData;
        this.f17603l = applistViewModel;
        this.f17604m = arrayList;
        this.f17605n = list;
        this.f17606o = i6;
        this.f17607p = itemData2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new f(this.f17602k, this.f17603l, this.f17604m, this.f17605n, this.f17606o, this.f17607p, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((f) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object obj2;
        Object next;
        ha.e eVar;
        ha.e eVar2;
        ItemData itemData;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f17601j;
        mm.n nVar = mm.n.f17980a;
        ApplistViewModel applistViewModel = this.f17603l;
        if (i6 == 0) {
            uh.a.l0(obj);
            ItemData itemData2 = this.f17602k;
            if (itemData2 != null) {
                if (itemData2.getType() != ItemType.FOLDER) {
                    LogTagBuildersKt.info(applistViewModel, "targetFolderData type is wrong : " + itemData2);
                    return nVar;
                }
                List list = this.f17605n;
                Iterator it = list.iterator();
                do {
                    obj2 = null;
                    if (!it.hasNext()) {
                        next = null;
                        break;
                    }
                    next = it.next();
                } while (!(((ha.e) next).c().getId() == itemData2.getId()));
                eVar = (ha.e) next;
                if (eVar != null) {
                    for (Object obj3 : list) {
                        if (((ha.e) obj3).c().getId() == this.f17606o) {
                            obj2 = obj3;
                            break;
                        }
                    }
                    ha.e eVar3 = (ha.e) obj2;
                    if (eVar3 != null) {
                        applistViewModel.C.remove(eVar3);
                        this.f17604m.add(eVar3);
                        IconItem iconItemC = eVar.c();
                        gi.k.k(iconItemC, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.FolderItem");
                        MutableSharedFlow<FolderItem.AddItemToLastRank> addItemToLastRank = ((FolderItem) iconItemC).getFolderEvent().getAddItemToLastRank();
                        FolderItem.AddItemToLastRank addItemToLastRank2 = new FolderItem.AddItemToLastRank(eVar3.c(), true, false, false, false, 28, null);
                        ItemData itemData3 = this.f17607p;
                        this.f17598e = itemData3;
                        this.f17599h = eVar;
                        this.f17600i = eVar3;
                        this.f17601j = 1;
                        if (addItemToLastRank.emit(addItemToLastRank2, this) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        eVar2 = eVar3;
                        itemData = itemData3;
                    }
                }
            }
            ApplistViewModel.d0(this.f17603l, this.f17604m, new ArrayList(), true, false, false, 112);
            applistViewModel.l0(false, true);
            return nVar;
        }
        if (i6 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        eVar2 = this.f17600i;
        eVar = this.f17599h;
        itemData = this.f17598e;
        uh.a.l0(obj);
        if (itemData != null) {
            IconItem iconItemC2 = eVar.c();
            gi.k.k(iconItemC2, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.FolderItem");
            ((FolderItem) iconItemC2).getChildren().put(eVar2.c(), Boxing.boxInt(itemData.getRank()));
        }
        ApplistViewModel.d0(this.f17603l, this.f17604m, new ArrayList(), true, false, false, 112);
        applistViewModel.l0(false, true);
        return nVar;
    }
}

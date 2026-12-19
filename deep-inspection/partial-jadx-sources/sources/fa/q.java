package fa;

import android.content.Context;
import android.os.Trace;
import com.honeyspace.common.Rune;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.postposition.ApplistPostPositionOperator;
import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.sdk.database.entity.MultiDisplayPosition;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.source.AppTimerDataSource;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.HoneySpacePackageSource;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.IconState;
import com.honeyspace.ui.common.model.AppItemCreator;
import com.honeyspace.ui.common.model.ChangeMessage;
import com.honeyspace.ui.common.model.HiddenEventOperator;
import com.honeyspace.ui.common.model.IconItemDataCreator;
import com.honeyspace.ui.common.model.ItemDataExtensionKt;
import dagger.hilt.android.qualifiers.ApplicationContext;
import ha.r;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.flow.Flow;

/* JADX INFO: loaded from: classes2.dex */
public final class q implements ia.a, LogTag {
    public final CopyOnWriteArrayList A;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f10924e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final HoneySystemSource f10925h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final HoneyDataSource f10926i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final IconItemDataCreator f10927j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final HoneySpacePackageSource f10928k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final AppItemCreator f10929l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final CoroutineDispatcher f10930m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final CoroutineDispatcher f10931n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final HiddenEventOperator f10932o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final CoverSyncHelper f10933p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final ApplistPostPositionOperator f10934q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final ChangeMessage f10935r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final HoneySpaceInfo f10936s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final AppTimerDataSource f10937t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final String f10938u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final Flow f10939v;
    public List w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public List f10940x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public int f10941y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public List f10942z;

    @Inject
    public q(@ApplicationContext Context context, HoneySystemSource honeySystemSource, HoneyDataSource honeyDataSource, IconItemDataCreator iconItemDataCreator, HoneySpacePackageSource honeySpacePackageSource, AppItemCreator appItemCreator, CoroutineDispatcher coroutineDispatcher, CoroutineDispatcher coroutineDispatcher2, HiddenEventOperator<ha.c> hiddenEventOperator, CoverSyncHelper coverSyncHelper, ApplistPostPositionOperator applistPostPositionOperator, ChangeMessage changeMessage, HoneySpaceInfo honeySpaceInfo, AppTimerDataSource appTimerDataSource) {
        gi.k.m(context, "context");
        gi.k.m(honeySystemSource, "honeySystemSource");
        gi.k.m(honeyDataSource, "honeyDataSource");
        gi.k.m(iconItemDataCreator, "iconItemDataCreator");
        gi.k.m(honeySpacePackageSource, "honeySpacePackageSource");
        gi.k.m(appItemCreator, "appItemCreator");
        gi.k.m(coroutineDispatcher, "defaultDispatcher");
        gi.k.m(coroutineDispatcher2, "mainImmediateDispatcher");
        gi.k.m(hiddenEventOperator, "hiddenEventOperator");
        gi.k.m(coverSyncHelper, "coverSyncHelper");
        gi.k.m(applistPostPositionOperator, "postPositionOperator");
        gi.k.m(changeMessage, "changeMessage");
        gi.k.m(honeySpaceInfo, "spaceInfo");
        gi.k.m(appTimerDataSource, "appTimerDataSource");
        this.f10924e = context;
        this.f10925h = honeySystemSource;
        this.f10926i = honeyDataSource;
        this.f10927j = iconItemDataCreator;
        this.f10928k = honeySpacePackageSource;
        this.f10929l = appItemCreator;
        this.f10930m = coroutineDispatcher;
        this.f10931n = coroutineDispatcher2;
        this.f10932o = hiddenEventOperator;
        this.f10933p = coverSyncHelper;
        this.f10934q = applistPostPositionOperator;
        this.f10935r = changeMessage;
        this.f10936s = honeySpaceInfo;
        this.f10937t = appTimerDataSource;
        this.f10938u = "ApplistRepositoryImpl";
        this.f10939v = honeySystemSource.getPackageSource().getPackageUpdateEvent();
        nm.o oVar = nm.o.f18313e;
        this.w = oVar;
        this.f10940x = oVar;
        this.f10941y = -1;
        this.f10942z = new ArrayList();
        this.A = new CopyOnWriteArrayList();
    }

    public static final int a(q qVar, ItemData itemData, DisplayType displayType) {
        MultiDisplayPosition multiDisplayPosition;
        qVar.getClass();
        return (displayType != DisplayType.COVER || itemData.getContainerType() == ContainerType.FOLDER || (multiDisplayPosition = itemData.getMultiDisplayPosition()) == null) ? itemData.getContainerId() : multiDisplayPosition.getContainerId();
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v1, types: [java.util.List] */
    /* JADX WARN: Type inference failed for: r0v2, types: [java.lang.Iterable, java.util.List] */
    /* JADX WARN: Type inference failed for: r0v3, types: [nm.o] */
    /* JADX WARN: Type inference failed for: r0v4, types: [java.util.ArrayList] */
    public static final List b(q qVar, r rVar, DisplayType displayType, int i6, int i10) {
        ?? I;
        boolean zO = qVar.o();
        r rVar2 = r.ALL_AT_HOME;
        int i11 = 0;
        HoneyDataSource honeyDataSource = qVar.f10926i;
        if (zO && rVar == rVar2) {
            List<ItemGroupData> honeyGroupData = honeyDataSource.getHoneyGroupData(HoneyType.HOME_SCREEN.getType(), DisplayType.MAIN);
            boolean zIsEmpty = honeyGroupData.isEmpty();
            I = nm.o.f18313e;
            if (!zIsEmpty) {
                List<ItemGroupData> honeyGroupData2 = honeyDataSource.getHoneyGroupData(honeyGroupData.get(0).getId(), displayType);
                if (!honeyGroupData2.isEmpty()) {
                    I = new ArrayList();
                    for (ItemGroupData itemGroupData : honeyGroupData2) {
                        String type = itemGroupData.getType();
                        if (gi.k.d(type, HoneyType.WORKSPACE.getType())) {
                            I.addAll(honeyDataSource.getHoneyGroupData(itemGroupData.getId(), displayType));
                        } else if (gi.k.d(type, HoneyType.HOTSEAT.getType())) {
                            I.add(itemGroupData);
                        }
                    }
                }
            }
        } else {
            I = qVar.i(i6, displayType, i10);
        }
        if (!qVar.o() || rVar != rVar2) {
            for (Object obj : nm.m.R0(I, new k0.i(16))) {
                int i12 = i11 + 1;
                if (i11 < 0) {
                    uh.a.k0();
                    throw null;
                }
                ItemGroupData itemGroupData2 = (ItemGroupData) obj;
                if (itemGroupData2.getRank() != i11) {
                    itemGroupData2.setRank(i11);
                    honeyDataSource.updateItemGroup(itemGroupData2);
                }
                i11 = i12;
            }
        }
        return I;
    }

    public static final void c(q qVar, ha.c cVar, List list, int i6, boolean z2) {
        qVar.getClass();
        LogTagBuildersKt.warn(qVar, "loadRemainedItems : " + i6 + " " + cVar);
        list.add(cVar);
        if (z2) {
            return;
        }
        qVar.m(cVar, i6);
    }

    public final void d(ItemData itemData, String str) {
        if (!o()) {
            this.f10926i.deleteItem(itemData, str);
            return;
        }
        LogTagBuildersKt.info(this, "skip delete without app list data - " + itemData + " " + str);
    }

    public final void e(ha.e eVar, String str) {
        gi.k.m(eVar, ParserConstants.TAG_ITEM);
        ItemData honeyData = this.f10926i.getHoneyData(eVar.c().getId());
        if (honeyData == null) {
            return;
        }
        d(honeyData, "(appList) ".concat(str));
    }

    public final void f() {
        if (this.f10941y == -1) {
            LogTagBuildersKt.info(this, "skip deleteEmptyPage : container id is invalid");
            return;
        }
        if (this.f10936s.isHomeOnlySpace()) {
            LogTagBuildersKt.info(this, "skip deleteEmptyPage : home only space");
            return;
        }
        DisplayType displayTypeJ = j();
        int i6 = this.f10941y;
        HoneyDataSource honeyDataSource = this.f10926i;
        int i10 = 0;
        boolean z2 = false;
        for (ItemGroupData itemGroupData : honeyDataSource.getHoneyGroupData(i6, displayTypeJ)) {
            if (honeyDataSource.getHoneyData(ContainerType.ITEM_GROUP, itemGroupData.getId()).isEmpty()) {
                int id2 = itemGroupData.getId();
                int rank = itemGroupData.getRank();
                DisplayType displayType = itemGroupData.getDisplayType();
                StringBuilder sbS = android.support.v4.media.e.s("delete empty page : ", id2, " ", rank, " ");
                sbS.append(displayType);
                LogTagBuildersKt.info(this, sbS.toString());
                honeyDataSource.deleteItemGroup(itemGroupData, "deleteEmptyPage");
                z2 = true;
            }
        }
        if (z2) {
            for (Object obj : nm.m.R0(honeyDataSource.getHoneyGroupData(this.f10941y, displayTypeJ), new k0.i(14))) {
                int i11 = i10 + 1;
                if (i10 < 0) {
                    uh.a.k0();
                    throw null;
                }
                ItemGroupData itemGroupData2 = (ItemGroupData) obj;
                if (itemGroupData2.getRank() != i10) {
                    StringBuilder sbS2 = android.support.v4.media.e.s("update page rank ", itemGroupData2.getId(), " ", itemGroupData2.getRank(), " -> ");
                    sbS2.append(i10);
                    LogTagBuildersKt.info(this, sbS2.toString());
                    itemGroupData2.setRank(i10);
                    honeyDataSource.updateItemGroup(itemGroupData2);
                }
                i10 = i11;
            }
        }
    }

    public final List g() {
        if (!Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
            return nm.o.f18313e;
        }
        DisplayType display_main = j() == DisplayType.COVER ? DeviceStatusSource.Companion.getDISPLAY_MAIN() : DeviceStatusSource.Companion.getDISPLAY_COVER();
        String type = HoneyType.APPLIST.getType();
        HoneyDataSource honeyDataSource = this.f10926i;
        List<ItemGroupData> honeyGroupData = honeyDataSource.getHoneyGroupData(type, display_main);
        if (!honeyGroupData.isEmpty()) {
            return honeyDataSource.getHoneyGroupData(((ItemGroupData) nm.m.H0(honeyGroupData)).getId(), display_main);
        }
        throw new IllegalArgumentException("Failed requirement.".toString());
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f10938u;
    }

    public final ArrayList h(List list, boolean z2, boolean z3) {
        HoneyDataSource honeyDataSource;
        ArrayList<ItemData> arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        Iterator it = list.iterator();
        while (true) {
            boolean zHasNext = it.hasNext();
            honeyDataSource = this.f10926i;
            if (!zHasNext) {
                break;
            }
            ItemGroupData itemGroupData = (ItemGroupData) it.next();
            ArrayList<ItemData> arrayListX0 = nm.m.X0(honeyDataSource.getHoneyData(ContainerType.ITEM_GROUP, itemGroupData.getId()));
            if (z3) {
                arrayListX0.removeIf(new com.honeyspace.ui.common.widget.d(2, new c(this, 0)));
            }
            if (o() || !arrayListX0.isEmpty()) {
                for (ItemData itemData : arrayListX0) {
                    if (!z3 || !n(itemData, arrayList2)) {
                        arrayList.add(itemData);
                        if (z2 && itemData.getType() == ItemType.FOLDER) {
                            for (ItemData itemData2 : honeyDataSource.getHoneyData(ContainerType.FOLDER, itemData.getId())) {
                                if (!z3 || !n(itemData2, arrayList2)) {
                                    arrayList.add(itemData2);
                                }
                            }
                        }
                    }
                }
            } else {
                honeyDataSource.deleteItemGroup(itemGroupData, "delete page");
            }
        }
        ArrayList arrayList3 = new ArrayList();
        for (ItemData itemData3 : arrayList) {
            String component = itemData3.getComponent();
            if (component != null) {
                if (this.f10940x.contains(new ComponentKey(component, itemData3.getProfileId()))) {
                    arrayList3.add(itemData3);
                    honeyDataSource.deleteItem(itemData3, "Duplicated hidden item in applist");
                }
            }
        }
        arrayList.removeAll(arrayList3);
        return arrayList;
    }

    public final List i(int i6, DisplayType displayType, int i10) {
        return nm.m.R0(this.f10926i.getHoneyGroupData(i6, displayType), gi.k.p(new f3.c(i10, 3), new f3.c(i10, 4), d.f10836h));
    }

    public final DisplayType j() {
        DisplayType displayType;
        ItemGroupData honeyGroupData = this.f10926i.getHoneyGroupData(this.f10941y);
        return (honeyGroupData == null || (displayType = honeyGroupData.getDisplayType()) == null) ? this.f10933p.getCurrentDisplay(true) : displayType;
    }

    public final ItemGroupData k(ha.e eVar, int i6) {
        DisplayType displayTypeJ = j();
        HoneyType honeyType = HoneyType.PAGE;
        String type = honeyType.getType();
        int iD = eVar.d();
        HoneyDataSource honeyDataSource = this.f10926i;
        ItemGroupData honeyGroupData = honeyDataSource.getHoneyGroupData(type, i6, iD, displayTypeJ);
        if (honeyGroupData != null) {
            return honeyGroupData;
        }
        ItemGroupData itemGroupData = new ItemGroupData(honeyDataSource.getNewHoneyGroupId(), honeyType.getType(), i6, null, 0, 0, eVar.d(), displayTypeJ, null, 0, 0.0f, 0.0f, 0.0f, null, 0, 32568, null);
        if (o()) {
            return itemGroupData;
        }
        honeyDataSource.insertItemGroup(itemGroupData);
        return itemGroupData;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object l(ComponentKey componentKey, Continuation continuation) {
        g gVar;
        if (continuation instanceof g) {
            gVar = (g) continuation;
            int i6 = gVar.f10867j;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                gVar.f10867j = i6 - Integer.MIN_VALUE;
            } else {
                gVar = new g(this, continuation);
            }
        } else {
            gVar = new g(this, continuation);
        }
        g gVar2 = gVar;
        Object objCreate = gVar2.f10865h;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = gVar2.f10867j;
        if (i10 == 0) {
            uh.a.l0(objCreate);
            AppItemCreator appItemCreator = this.f10929l;
            int newHoneyId = this.f10926i.getNewHoneyId();
            gVar2.f10864e = this;
            gVar2.f10867j = 1;
            objCreate = appItemCreator.create(newHoneyId, null, componentKey, (24 & 8) != 0 ? false : false, (24 & 16) != 0 ? false : false, gVar2);
            if (objCreate == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            this = gVar2.f10864e;
            uh.a.l0(objCreate);
        }
        ha.c cVar = new ha.c((AppItem) objCreate, -1, -1);
        this.m(cVar, -1);
        return cVar;
    }

    public final void m(ha.e eVar, int i6) {
        ItemData itemData;
        if (o()) {
            LogTagBuildersKt.info(this, "skip insert without app list data - " + eVar);
            return;
        }
        int id2 = i6;
        if (id2 != -1 && eVar.d() != -1) {
            id2 = k(eVar, i6).getId();
        }
        int i10 = id2;
        IconItem iconItemC = eVar.c();
        if (iconItemC instanceof AppItem) {
            IconItem iconItemC2 = eVar.c();
            gi.k.k(iconItemC2, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
            AppItem appItem = (AppItem) iconItemC2;
            itemData = new ItemData(appItem.getId(), ItemType.APP, String.valueOf(appItem.getLabel().getValue()), null, appItem.getComponent().toStringWithoutUserInfo(), 0, null, null, null, 0, 0, appItem.getComponent().getUserId(), 0, null, 0, 0, eVar.e(), null, 0, 0, null, i10, 0.0f, 0.0f, 0.0f, null, 0, 132052968, null);
        } else {
            if (!(iconItemC instanceof FolderItem)) {
                LogTagBuildersKt.info(this, "The type doesn't match.");
                return;
            }
            IconItem iconItemC3 = eVar.c();
            gi.k.k(iconItemC3, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.FolderItem");
            FolderItem folderItem = (FolderItem) iconItemC3;
            int id3 = folderItem.getId();
            ItemType itemType = ItemType.FOLDER;
            String strValueOf = String.valueOf(folderItem.getLabel().getValue());
            int iE = eVar.e();
            Integer value = folderItem.getColor().getValue();
            if (value == null) {
                value = -1;
            }
            itemData = new ItemData(id3, itemType, strValueOf, null, null, 0, null, null, null, folderItem.getOptions(), value.intValue(), folderItem.getProfileId(), 0, null, 0, 0, iE, null, 0, 0, null, i10, 0.0f, 0.0f, 0.0f, null, 0, 132051448, null);
        }
        r(itemData);
        HoneyDataSource honeyDataSource = this.f10926i;
        honeyDataSource.insertItem(itemData);
        MultiDisplayPosition multiDisplayPosition = itemData.getMultiDisplayPosition();
        if (multiDisplayPosition != null) {
            honeyDataSource.insertMultiDisplayPosition(multiDisplayPosition);
        }
    }

    public final boolean n(ItemData itemData, ArrayList arrayList) {
        try {
            if (itemData.getType() != ItemType.APP) {
                return false;
            }
            Trace.beginSection("isDuplicatedApp");
            ComponentKey validComponentKey = this.f10929l.getValidComponentKey(itemData, "[applist] duplication check, ", this.w, this.f10940x, true, !o());
            if (validComponentKey == null) {
                return false;
            }
            if (!arrayList.contains(validComponentKey)) {
                arrayList.add(validComponentKey);
                return false;
            }
            d(itemData, "duplicated item " + validComponentKey);
            return true;
        } finally {
            Trace.endSection();
        }
    }

    public final boolean o() {
        return this.f10941y == -1 && this.f10936s.isHomeOnlySpace();
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0017  */
    public final Object p(ItemData itemData, List list, int i6, DisplayType displayType, boolean z2, Continuation continuation) {
        j jVar;
        ItemData itemData2;
        List list2;
        DisplayType displayType2;
        Object obj;
        int i10;
        MultiDisplayPosition multiDisplayPosition;
        q qVar = this;
        if (continuation instanceof j) {
            jVar = (j) continuation;
            int i11 = jVar.f10885n;
            if ((i11 & Integer.MIN_VALUE) != 0) {
                jVar.f10885n = i11 - Integer.MIN_VALUE;
            } else {
                jVar = new j(qVar, continuation);
            }
        } else {
            jVar = new j(qVar, continuation);
        }
        j jVar2 = jVar;
        Object obj2 = jVar2.f10883l;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i12 = jVar2.f10885n;
        if (i12 == 0) {
            uh.a.l0(obj2);
            AppItemCreator appItemCreator = qVar.f10929l;
            List list3 = qVar.w;
            List list4 = qVar.f10940x;
            boolean z3 = !o();
            jVar2.f10878e = qVar;
            jVar2.f10879h = itemData;
            jVar2.f10880i = list;
            jVar2.f10881j = displayType;
            jVar2.f10882k = i6;
            jVar2.f10885n = 1;
            Object app = ItemDataExtensionKt.toApp(itemData, appItemCreator, "apps", list3, list4, (240 & 16) != 0 ? null : null, (240 & 32) != 0 ? false : true, (240 & 64) != 0 ? true : z3, (240 & 128) != 0 ? false : false, (240 & 256) != 0 ? false : z2, jVar2);
            if (app == coroutine_suspended) {
                return coroutine_suspended;
            }
            itemData2 = itemData;
            list2 = list;
            displayType2 = displayType;
            obj = app;
            i10 = i6;
        } else {
            if (i12 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            int i13 = jVar2.f10882k;
            displayType2 = jVar2.f10881j;
            list2 = jVar2.f10880i;
            itemData2 = jVar2.f10879h;
            q qVar2 = jVar2.f10878e;
            uh.a.l0(obj2);
            i10 = i13;
            qVar = qVar2;
            obj = obj2;
        }
        AppItem appItem = (AppItem) obj;
        mm.n nVar = mm.n.f17980a;
        if (appItem == null) {
            return nVar;
        }
        if (IconState.Companion.isPromisedState(itemData2.getRestored()) && qVar.w.contains(appItem.getComponent())) {
            IconState iconState = IconState.NONE;
            itemData2.setRestored(iconState.getState());
            appItem.getIconState().postValue(iconState);
            qVar.s(itemData2);
        }
        qVar.getClass();
        list2.add(new ha.c(appItem, i10, (displayType2 != DisplayType.COVER || itemData2.getContainerType() == ContainerType.FOLDER || (multiDisplayPosition = itemData2.getMultiDisplayPosition()) == null) ? itemData2.getRank() : multiDisplayPosition.getRank()));
        return nVar;
    }

    /* JADX WARN: Code duplicated, block: B:36:0x0112  */
    /* JADX WARN: Code duplicated, block: B:38:0x011a  */
    /* JADX WARN: Code duplicated, block: B:40:0x0122  */
    /* JADX WARN: Code duplicated, block: B:43:0x012e  */
    /* JADX WARN: Code duplicated, block: B:45:0x016d A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:46:0x016e  */
    /* JADX WARN: Code duplicated, block: B:48:0x01b3  */
    /* JADX WARN: Code duplicated, block: B:7:0x0019  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:46:0x016e -> B:47:0x017c). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:48:0x01b3 -> B:49:0x01b4). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    public final java.lang.Object q(com.honeyspace.sdk.database.entity.ItemData r25, java.util.List r26, int r27, com.honeyspace.sdk.database.field.DisplayType r28, boolean r29, kotlin.coroutines.Continuation r30) {
        /*
            Method dump skipped, instruction units count: 663
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: fa.q.q(com.honeyspace.sdk.database.entity.ItemData, java.util.List, int, com.honeyspace.sdk.database.field.DisplayType, boolean, kotlin.coroutines.Continuation):java.lang.Object");
    }

    public final void r(ItemData itemData) {
        if (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
            List listG = g();
            LogTagBuildersKt.info(this, "makeNewMultiDisplayPosition : " + listG);
            DisplayType displayTypeJ = j();
            DisplayType displayType = DisplayType.COVER;
            Object next = null;
            HoneyDataSource honeyDataSource = this.f10926i;
            if (displayTypeJ == displayType) {
                itemData.setMultiDisplayPosition(new MultiDisplayPosition(honeyDataSource.getNewMultiDisplayPositionId(), itemData.getId(), DeviceStatusSource.Companion.getDISPLAY_COVER(), itemData.getContainerType(), itemData.getContainerId(), 0, 0, itemData.getRank(), 96, null));
                Iterator it = listG.iterator();
                if (it.hasNext()) {
                    next = it.next();
                    if (it.hasNext()) {
                        int rank = ((ItemGroupData) next).getRank();
                        do {
                            Object next2 = it.next();
                            int rank2 = ((ItemGroupData) next2).getRank();
                            if (rank < rank2) {
                                next = next2;
                                rank = rank2;
                            }
                        } while (it.hasNext());
                    }
                }
                ItemGroupData itemGroupData = (ItemGroupData) next;
                itemData.setContainerId(itemGroupData != null ? itemGroupData.getId() : -1);
                itemData.setRank(Integer.MAX_VALUE);
                return;
            }
            int newMultiDisplayPositionId = honeyDataSource.getNewMultiDisplayPositionId();
            int id2 = itemData.getId();
            DisplayType display_cover = DeviceStatusSource.Companion.getDISPLAY_COVER();
            ContainerType containerType = itemData.getContainerType();
            Iterator it2 = listG.iterator();
            if (it2.hasNext()) {
                next = it2.next();
                if (it2.hasNext()) {
                    int rank3 = ((ItemGroupData) next).getRank();
                    do {
                        Object next3 = it2.next();
                        int rank4 = ((ItemGroupData) next3).getRank();
                        if (rank3 < rank4) {
                            next = next3;
                            rank3 = rank4;
                        }
                    } while (it2.hasNext());
                }
            }
            ItemGroupData itemGroupData2 = (ItemGroupData) next;
            itemData.setMultiDisplayPosition(new MultiDisplayPosition(newMultiDisplayPositionId, id2, display_cover, containerType, itemGroupData2 != null ? itemGroupData2.getId() : -1, 0, 0, Integer.MAX_VALUE, 96, null));
        }
    }

    public final void s(ItemData itemData) {
        if (!o()) {
            this.f10926i.updateItem(itemData);
            return;
        }
        LogTagBuildersKt.info(this, "skip update without app list data - " + itemData);
    }

    public final void t(ha.e eVar) {
        gi.k.m(eVar, ParserConstants.TAG_ITEM);
        if (o()) {
            LogTagBuildersKt.info(this, "skip update without app list data - " + eVar);
            return;
        }
        ItemData honeyData = this.f10926i.getHoneyData(eVar.c().getId());
        if (honeyData != null) {
            v(honeyData, eVar, k(eVar, this.f10941y).getId(), ContainerType.ITEM_GROUP);
            s(honeyData);
        } else {
            LogTagBuildersKt.info(this, "skip update itemData is null - " + eVar);
        }
    }

    public final void u(ha.e eVar, int i6, ContainerType containerType) {
        gi.k.m(containerType, "containerType");
        ItemData honeyData = this.f10926i.getHoneyData(eVar.c().getId());
        if (honeyData != null) {
            v(honeyData, eVar, i6, containerType);
            s(honeyData);
        } else {
            LogTagBuildersKt.info(this, "skip update itemData is null - " + eVar);
        }
    }

    public final void v(ItemData itemData, ha.e eVar, int i6, ContainerType containerType) {
        if (o()) {
            LogTagBuildersKt.info(this, "skip updateData without app list data");
            return;
        }
        Rune.Companion companion = Rune.Companion;
        if (companion.getSUPPORT_FOLDABLE_COVER_HOME() && itemData.getMultiDisplayPosition() == null) {
            r(itemData);
            MultiDisplayPosition multiDisplayPosition = itemData.getMultiDisplayPosition();
            if (multiDisplayPosition != null) {
                this.f10926i.insertMultiDisplayPosition(multiDisplayPosition);
            }
        }
        if (companion.getSUPPORT_FOLDABLE_COVER_HOME() && itemData.getContainerType() == ContainerType.FOLDER && containerType == ContainerType.ITEM_GROUP) {
            List listG = g();
            Object next = null;
            if (j() == DisplayType.COVER) {
                Iterator it = listG.iterator();
                if (it.hasNext()) {
                    next = it.next();
                    if (it.hasNext()) {
                        int rank = ((ItemGroupData) next).getRank();
                        do {
                            Object next2 = it.next();
                            int rank2 = ((ItemGroupData) next2).getRank();
                            if (rank < rank2) {
                                next = next2;
                                rank = rank2;
                            }
                        } while (it.hasNext());
                    }
                }
                ItemGroupData itemGroupData = (ItemGroupData) next;
                itemData.setContainerId(itemGroupData != null ? itemGroupData.getId() : -1);
                itemData.setRank(Integer.MAX_VALUE);
            } else {
                MultiDisplayPosition multiDisplayPosition2 = itemData.getMultiDisplayPosition();
                if (multiDisplayPosition2 != null) {
                    Iterator it2 = listG.iterator();
                    if (it2.hasNext()) {
                        next = it2.next();
                        if (it2.hasNext()) {
                            int rank3 = ((ItemGroupData) next).getRank();
                            do {
                                Object next3 = it2.next();
                                int rank4 = ((ItemGroupData) next3).getRank();
                                if (rank3 < rank4) {
                                    next = next3;
                                    rank3 = rank4;
                                }
                            } while (it2.hasNext());
                        }
                    }
                    ItemGroupData itemGroupData2 = (ItemGroupData) next;
                    multiDisplayPosition2.setContainerId(itemGroupData2 != null ? itemGroupData2.getId() : -1);
                    multiDisplayPosition2.setRank(Integer.MAX_VALUE);
                }
            }
        }
        itemData.setContainerType(containerType);
        MultiDisplayPosition multiDisplayPosition3 = itemData.getMultiDisplayPosition();
        if (multiDisplayPosition3 != null) {
            multiDisplayPosition3.setContainerType(containerType);
        }
        if (j() == DisplayType.COVER && itemData.getContainerType() == ContainerType.ITEM_GROUP) {
            MultiDisplayPosition multiDisplayPosition4 = itemData.getMultiDisplayPosition();
            if (multiDisplayPosition4 != null) {
                multiDisplayPosition4.setContainerId(i6);
            }
            MultiDisplayPosition multiDisplayPosition5 = itemData.getMultiDisplayPosition();
            if (multiDisplayPosition5 != null) {
                multiDisplayPosition5.setRank(eVar.e());
            }
        } else {
            itemData.setContainerId(i6);
            itemData.setRank(eVar.e());
        }
        if (eVar instanceof ha.c) {
            ha.c cVar = (ha.c) eVar;
            itemData.setTitle(String.valueOf(cVar.f12930e.getLabel().getValue()));
            itemData.setComponent(cVar.f12930e.getComponent().toStringWithoutUserInfo());
        }
    }
}

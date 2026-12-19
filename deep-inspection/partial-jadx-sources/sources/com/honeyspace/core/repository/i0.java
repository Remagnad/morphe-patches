package com.honeyspace.core.repository;

import com.honeyspace.common.Rune;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.sdk.database.entity.MultiDisplayPosition;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.database.field.HiddenType;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.samsung.android.gtscell.data.FieldName;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Optional;
import javax.inject.Inject;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes.dex */
public final class i0 implements HoneyDataSource, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final v8.i f5969e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f5970h;

    @Inject
    public i0(v8.i iVar) {
        gi.k.m(iVar, "dataCache");
        this.f5969e = iVar;
        this.f5970h = "HoneyDataSourceImpl";
    }

    @Override // com.honeyspace.sdk.database.HoneyDataSource
    public final void clearAll(String str) {
        gi.k.m(str, "reason");
        v8.i iVar = this.f5969e;
        iVar.getClass();
        iVar.g();
        List list = iVar.f24293l;
        if (list == null) {
            gi.k.Z(FieldName.ITEMS);
            throw null;
        }
        synchronized (list) {
            iVar.f24296o.f24240a = 0;
            List list2 = iVar.f24293l;
            if (list2 == null) {
                gi.k.Z(FieldName.ITEMS);
                throw null;
            }
            list2.clear();
            iVar.f24297p.f24240a = 0;
            List list3 = iVar.f24294m;
            if (list3 == null) {
                gi.k.Z("itemGroups");
                throw null;
            }
            list3.clear();
            iVar.f24298q.f24240a = 0;
            List list4 = iVar.f24295n;
            if (list4 == null) {
                gi.k.Z("multiPositions");
                throw null;
            }
            list4.clear();
        }
        BuildersKt__Builders_commonKt.launch$default(iVar.f24289h, iVar.f24290i, null, new v8.b(iVar, str, null), 2, null);
    }

    @Override // com.honeyspace.sdk.database.HoneyDataSource
    public final void close() {
        this.f5969e.f24288e.d();
    }

    @Override // com.honeyspace.sdk.database.HoneyDataSource
    public final void deleteItem(ItemData itemData, String str) {
        MultiDisplayPosition multiDisplayPosition;
        gi.k.m(itemData, "itemData");
        gi.k.m(str, "reason");
        v8.i iVar = this.f5969e;
        iVar.getClass();
        iVar.g();
        List list = iVar.f24293l;
        if (list == null) {
            gi.k.Z(FieldName.ITEMS);
            throw null;
        }
        synchronized (list) {
            LogTagBuildersKt.info(iVar, "deleteItem : " + itemData + " " + str);
            List list2 = iVar.f24293l;
            if (list2 == null) {
                gi.k.Z(FieldName.ITEMS);
                throw null;
            }
            list2.remove(itemData);
            if (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME() && (multiDisplayPosition = itemData.getMultiDisplayPosition()) != null) {
                List list3 = iVar.f24295n;
                if (list3 == null) {
                    gi.k.Z("multiPositions");
                    throw null;
                }
                list3.remove(multiDisplayPosition);
            }
        }
        iVar.e(3, ParserConstants.TAG_ITEM, itemData.getId(), new p8.t(iVar, str, 2, itemData));
    }

    @Override // com.honeyspace.sdk.database.HoneyDataSource
    public final void deleteItemGroup(ItemGroupData itemGroupData, String str) {
        gi.k.m(itemGroupData, "itemGroupData");
        gi.k.m(str, "reason");
        v8.i iVar = this.f5969e;
        iVar.getClass();
        iVar.g();
        List list = iVar.f24294m;
        if (list == null) {
            gi.k.Z("itemGroups");
            throw null;
        }
        synchronized (list) {
            LogTagBuildersKt.info(iVar, "deleteItemGroup : " + itemGroupData + " " + str);
            List list2 = iVar.f24294m;
            if (list2 == null) {
                gi.k.Z("itemGroups");
                throw null;
            }
            list2.remove(itemGroupData);
        }
        iVar.e(3, "item_group", itemGroupData.getId(), new p8.t(iVar, str, 3, itemGroupData));
    }

    @Override // com.honeyspace.sdk.database.HoneyDataSource
    public final void deleteMultiDisplayPosition(MultiDisplayPosition multiDisplayPosition, String str) {
        gi.k.m(multiDisplayPosition, "multiDisplayPosition");
        gi.k.m(str, "reason");
        v8.i iVar = this.f5969e;
        iVar.getClass();
        if (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
            iVar.g();
            List list = iVar.f24295n;
            if (list == null) {
                gi.k.Z("multiPositions");
                throw null;
            }
            synchronized (list) {
                LogTagBuildersKt.info(iVar, "deleteMultiDisplayPosition : " + multiDisplayPosition);
                List list2 = iVar.f24295n;
                if (list2 == null) {
                    gi.k.Z("multiPositions");
                    throw null;
                }
                list2.remove(multiDisplayPosition);
            }
            iVar.e(3, "multi_display_position", multiDisplayPosition.getId(), new p8.t(iVar, str, 4, multiDisplayPosition));
        }
    }

    @Override // com.honeyspace.sdk.database.HoneyDataSource
    public final List getAllHoneyData() {
        List listW0;
        v8.i iVar = this.f5969e;
        iVar.g();
        List list = iVar.f24293l;
        if (list == null) {
            gi.k.Z(FieldName.ITEMS);
            throw null;
        }
        synchronized (list) {
            List list2 = iVar.f24293l;
            if (list2 == null) {
                gi.k.Z(FieldName.ITEMS);
                throw null;
            }
            listW0 = nm.m.W0(list2);
        }
        return listW0;
    }

    @Override // com.honeyspace.sdk.database.HoneyDataSource
    public final List getAllHoneyGroupData() {
        List listW0;
        v8.i iVar = this.f5969e;
        iVar.g();
        List list = iVar.f24294m;
        if (list == null) {
            gi.k.Z("itemGroups");
            throw null;
        }
        synchronized (list) {
            List list2 = iVar.f24294m;
            if (list2 == null) {
                gi.k.Z("itemGroups");
                throw null;
            }
            listW0 = nm.m.W0(list2);
        }
        return listW0;
    }

    @Override // com.honeyspace.sdk.database.HoneyDataSource
    public final List getAllScreens() {
        return this.f5969e.c(-10, DisplayType.MAIN);
    }

    @Override // com.honeyspace.sdk.database.HoneyDataSource
    public final List getHiddenAppList() {
        List listW0;
        v8.i iVar = this.f5969e;
        iVar.g();
        List list = iVar.f24293l;
        if (list == null) {
            gi.k.Z(FieldName.ITEMS);
            throw null;
        }
        synchronized (list) {
            List list2 = iVar.f24293l;
            if (list2 == null) {
                gi.k.Z(FieldName.ITEMS);
                throw null;
            }
            ArrayList arrayList = new ArrayList();
            for (Object obj : list2) {
                if (((ItemData) obj).getHidden() != HiddenType.UNHIDDEN) {
                    arrayList.add(obj);
                }
            }
            listW0 = nm.m.W0(arrayList);
        }
        return listW0;
    }

    @Override // com.honeyspace.sdk.database.HoneyDataSource
    public final ItemData getHoneyData(int i6) {
        ItemData itemData;
        v8.i iVar = this.f5969e;
        iVar.g();
        List list = iVar.f24293l;
        if (list == null) {
            gi.k.Z(FieldName.ITEMS);
            throw null;
        }
        synchronized (list) {
            List list2 = iVar.f24293l;
            if (list2 == null) {
                gi.k.Z(FieldName.ITEMS);
                throw null;
            }
            Optional optionalFindFirst = list2.stream().filter(new u4.o0(10, new f3.c(i6, 1))).findFirst();
            gi.k.l(optionalFindFirst, "id: Int): ItemData? {\n  …             .findFirst()");
            itemData = (ItemData) optionalFindFirst.orElse(null);
        }
        return itemData;
    }

    @Override // com.honeyspace.sdk.database.HoneyDataSource
    public final List getHoneyDeepShortcutData(String str) {
        List listW0;
        gi.k.m(str, "intent");
        v8.i iVar = this.f5969e;
        iVar.getClass();
        iVar.g();
        List list = iVar.f24293l;
        if (list == null) {
            gi.k.Z(FieldName.ITEMS);
            throw null;
        }
        synchronized (list) {
            List list2 = iVar.f24293l;
            if (list2 == null) {
                gi.k.Z(FieldName.ITEMS);
                throw null;
            }
            ArrayList arrayList = new ArrayList();
            for (Object obj : list2) {
                if (((ItemData) obj).getType() == ItemType.DEEP_SHORTCUT) {
                    arrayList.add(obj);
                }
            }
            ArrayList arrayList2 = new ArrayList();
            for (Object obj2 : arrayList) {
                if (gi.k.d(((ItemData) obj2).getIntent(), str)) {
                    arrayList2.add(obj2);
                }
            }
            listW0 = nm.m.W0(arrayList2);
        }
        return listW0;
    }

    @Override // com.honeyspace.sdk.database.HoneyDataSource
    public final ItemGroupData getHoneyGroupData(int i6) {
        return this.f5969e.b(i6);
    }

    @Override // com.honeyspace.sdk.database.HoneyDataSource
    public final ItemGroupData getHoneyGroupDataById(String str, int i6, int i10, DisplayType displayType) {
        ItemGroupData itemGroupData;
        gi.k.m(str, SALogging.Constants.Detail.KEY_TYPE);
        gi.k.m(displayType, "displayType");
        v8.i iVar = this.f5969e;
        iVar.getClass();
        iVar.g();
        List list = iVar.f24294m;
        Object obj = null;
        if (list == null) {
            gi.k.Z("itemGroups");
            throw null;
        }
        synchronized (list) {
            List list2 = iVar.f24294m;
            if (list2 == null) {
                gi.k.Z("itemGroups");
                throw null;
            }
            for (Object obj2 : list2) {
                ItemGroupData itemGroupData2 = (ItemGroupData) obj2;
                if (gi.k.d(itemGroupData2.getType(), str) && itemGroupData2.getContainerId() == i6 && itemGroupData2.getId() == i10 && itemGroupData2.getDisplayType() == displayType) {
                    obj = obj2;
                    break;
                }
            }
            itemGroupData = (ItemGroupData) obj;
        }
        return itemGroupData;
    }

    @Override // com.honeyspace.sdk.database.HoneyDataSource
    public final MultiDisplayPosition getMultiDisplayPosition(int i6) {
        MultiDisplayPosition multiDisplayPosition;
        v8.i iVar = this.f5969e;
        List list = iVar.f24295n;
        if (list == null) {
            gi.k.Z("multiPositions");
            throw null;
        }
        synchronized (list) {
            List list2 = iVar.f24295n;
            if (list2 == null) {
                gi.k.Z("multiPositions");
                throw null;
            }
            Optional optionalFindFirst = list2.stream().filter(new u4.o0(11, new f3.c(i6, 2))).findFirst();
            gi.k.l(optionalFindFirst, "itemDataId: Int): MultiD…             .findFirst()");
            multiDisplayPosition = (MultiDisplayPosition) optionalFindFirst.orElse(null);
        }
        return multiDisplayPosition;
    }

    @Override // com.honeyspace.sdk.database.HoneyDataSource
    public final int getNewHoneyGroupId() {
        v8.i iVar = this.f5969e;
        iVar.g();
        v8.a aVar = iVar.f24297p;
        int i6 = aVar.f24240a + 1;
        aVar.f24240a = i6;
        return i6;
    }

    @Override // com.honeyspace.sdk.database.HoneyDataSource
    public final int getNewHoneyId() {
        v8.i iVar = this.f5969e;
        iVar.g();
        v8.a aVar = iVar.f24296o;
        int i6 = aVar.f24240a + 1;
        aVar.f24240a = i6;
        return i6;
    }

    @Override // com.honeyspace.sdk.database.HoneyDataSource
    public final int getNewMultiDisplayPositionId() {
        v8.i iVar = this.f5969e;
        iVar.g();
        v8.a aVar = iVar.f24298q;
        int i6 = aVar.f24240a + 1;
        aVar.f24240a = i6;
        return i6;
    }

    @Override // com.honeyspace.sdk.database.HoneyDataSource
    public final ItemGroupData getScreen(int i6) {
        return this.f5969e.b(i6);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f5970h;
    }

    @Override // com.honeyspace.sdk.database.HoneyDataSource
    public final List getUnhiddenAppList() {
        List listW0;
        v8.i iVar = this.f5969e;
        iVar.g();
        List list = iVar.f24293l;
        if (list == null) {
            gi.k.Z(FieldName.ITEMS);
            throw null;
        }
        synchronized (list) {
            List list2 = iVar.f24293l;
            if (list2 == null) {
                gi.k.Z(FieldName.ITEMS);
                throw null;
            }
            ArrayList arrayList = new ArrayList();
            for (Object obj : list2) {
                ItemData itemData = (ItemData) obj;
                if (itemData.getType() == ItemType.APP && itemData.getHidden() == HiddenType.UNHIDDEN) {
                    arrayList.add(obj);
                }
            }
            listW0 = nm.m.W0(arrayList);
        }
        return listW0;
    }

    @Override // com.honeyspace.sdk.database.HoneyDataSource
    public final void insertItem(ItemData itemData) {
        gi.k.m(itemData, "itemData");
        v8.i iVar = this.f5969e;
        iVar.getClass();
        iVar.g();
        List list = iVar.f24293l;
        if (list == null) {
            gi.k.Z(FieldName.ITEMS);
            throw null;
        }
        synchronized (list) {
            LogTagBuildersKt.info(iVar, "insertItem : " + itemData);
            List list2 = iVar.f24293l;
            if (list2 == null) {
                gi.k.Z(FieldName.ITEMS);
                throw null;
            }
            list2.add(itemData);
            iVar.f24296o.a(itemData.getId());
        }
        iVar.e(1, ParserConstants.TAG_ITEM, itemData.getId(), new v8.c(iVar, itemData, 0));
    }

    @Override // com.honeyspace.sdk.database.HoneyDataSource
    public final void insertItemGroup(ItemGroupData itemGroupData) {
        gi.k.m(itemGroupData, "itemGroupData");
        v8.i iVar = this.f5969e;
        iVar.getClass();
        iVar.g();
        List list = iVar.f24294m;
        if (list == null) {
            gi.k.Z("itemGroups");
            throw null;
        }
        synchronized (list) {
            LogTagBuildersKt.info(iVar, "insertItemGroup : " + itemGroupData);
            List list2 = iVar.f24294m;
            if (list2 == null) {
                gi.k.Z("itemGroups");
                throw null;
            }
            list2.add(itemGroupData);
            iVar.f24297p.a(itemGroupData.getId());
        }
        iVar.e(1, "item_group", itemGroupData.getId(), new v8.d(iVar, itemGroupData, 0));
    }

    @Override // com.honeyspace.sdk.database.HoneyDataSource
    public final void insertMultiDisplayPosition(MultiDisplayPosition multiDisplayPosition) {
        Object next;
        gi.k.m(multiDisplayPosition, "multiDisplayPosition");
        v8.i iVar = this.f5969e;
        iVar.getClass();
        if (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
            iVar.g();
            List list = iVar.f24295n;
            if (list == null) {
                gi.k.Z("multiPositions");
                throw null;
            }
            synchronized (list) {
                List list2 = iVar.f24293l;
                if (list2 == null) {
                    gi.k.Z(FieldName.ITEMS);
                    throw null;
                }
                Iterator it = list2.iterator();
                do {
                    if (!it.hasNext()) {
                        next = null;
                        break;
                    }
                    next = it.next();
                } while (!(((ItemData) next).getId() == multiDisplayPosition.getItemId()));
                ItemData itemData = (ItemData) next;
                if (itemData != null && itemData.getMultiDisplayPosition() == null) {
                    itemData.setMultiDisplayPosition(multiDisplayPosition);
                }
                LogTagBuildersKt.info(iVar, "insertMultiDisplayPosition : " + multiDisplayPosition);
                List list3 = iVar.f24295n;
                if (list3 == null) {
                    gi.k.Z("multiPositions");
                    throw null;
                }
                list3.add(multiDisplayPosition);
                iVar.f24298q.a(multiDisplayPosition.getId());
            }
            iVar.e(1, "multi_display_position", multiDisplayPosition.getId(), new v8.e(iVar, multiDisplayPosition, 0));
        }
    }

    @Override // com.honeyspace.sdk.database.HoneyDataSource
    public final void updateItem(ItemData itemData) {
        gi.k.m(itemData, "itemData");
        v8.i iVar = this.f5969e;
        iVar.getClass();
        iVar.g();
        List list = iVar.f24293l;
        if (list == null) {
            gi.k.Z(FieldName.ITEMS);
            throw null;
        }
        synchronized (list) {
            LogTagBuildersKt.info(iVar, "updateItem : " + itemData);
            List list2 = iVar.f24293l;
            if (list2 == null) {
                gi.k.Z(FieldName.ITEMS);
                throw null;
            }
            list2.removeIf(new u4.o0(13, new androidx.compose.ui.platform.e(19, itemData)));
            List list3 = iVar.f24293l;
            if (list3 == null) {
                gi.k.Z(FieldName.ITEMS);
                throw null;
            }
            list3.add(itemData);
            iVar.f24296o.a(itemData.getId());
        }
        iVar.e(2, ParserConstants.TAG_ITEM, itemData.getId(), new v8.c(iVar, itemData, 1));
        MultiDisplayPosition multiDisplayPosition = itemData.getMultiDisplayPosition();
        if (multiDisplayPosition != null) {
            this.f5969e.f(multiDisplayPosition);
        }
    }

    @Override // com.honeyspace.sdk.database.HoneyDataSource
    public final void updateItemGroup(ItemGroupData itemGroupData) {
        gi.k.m(itemGroupData, "itemGroupData");
        v8.i iVar = this.f5969e;
        iVar.getClass();
        iVar.g();
        List list = iVar.f24294m;
        if (list == null) {
            gi.k.Z("itemGroups");
            throw null;
        }
        synchronized (list) {
            LogTagBuildersKt.info(iVar, "updateItemGroup : " + itemGroupData);
            List list2 = iVar.f24294m;
            if (list2 == null) {
                gi.k.Z("itemGroups");
                throw null;
            }
            Optional optionalFindFirst = list2.stream().filter(new u4.o0(12, new androidx.compose.ui.platform.e(20, itemGroupData))).findFirst();
            gi.k.l(optionalFindFirst, "itemGroupData: ItemGroup…             .findFirst()");
            Object objOrElse = optionalFindFirst.orElse(null);
            uh.a.d(list2);
            list2.remove(objOrElse);
            List list3 = iVar.f24294m;
            if (list3 == null) {
                gi.k.Z("itemGroups");
                throw null;
            }
            list3.add(itemGroupData);
            iVar.f24297p.a(itemGroupData.getId());
        }
        iVar.e(2, "item_group", itemGroupData.getId(), new v8.d(iVar, itemGroupData, 1));
    }

    @Override // com.honeyspace.sdk.database.HoneyDataSource
    public final void updateMultiDisplayPosition(MultiDisplayPosition multiDisplayPosition) {
        gi.k.m(multiDisplayPosition, "multiDisplayPosition");
        this.f5969e.f(multiDisplayPosition);
    }

    @Override // com.honeyspace.sdk.database.HoneyDataSource
    public final List getHoneyGroupData(String str, DisplayType displayType) {
        gi.k.m(str, SALogging.Constants.Detail.KEY_TYPE);
        gi.k.m(displayType, "displayType");
        return this.f5969e.d(str, displayType);
    }

    @Override // com.honeyspace.sdk.database.HoneyDataSource
    public final List getScreen(String str) {
        gi.k.m(str, SALogging.Constants.Detail.KEY_TYPE);
        return this.f5969e.d(str, DeviceStatusSource.Companion.getDISPLAY_MAIN());
    }

    @Override // com.honeyspace.sdk.database.HoneyDataSource
    public final ItemGroupData getHoneyGroupData(String str, int i6, int i10, DisplayType displayType) {
        ItemGroupData itemGroupData;
        gi.k.m(str, SALogging.Constants.Detail.KEY_TYPE);
        gi.k.m(displayType, "displayType");
        v8.i iVar = this.f5969e;
        iVar.getClass();
        iVar.g();
        List list = iVar.f24294m;
        Object obj = null;
        if (list != null) {
            synchronized (list) {
                List list2 = iVar.f24294m;
                if (list2 == null) {
                    gi.k.Z("itemGroups");
                    throw null;
                }
                for (Object obj2 : list2) {
                    ItemGroupData itemGroupData2 = (ItemGroupData) obj2;
                    if (gi.k.d(itemGroupData2.getType(), str) && itemGroupData2.getContainerId() == i6 && itemGroupData2.getRank() == i10 && itemGroupData2.getDisplayType() == displayType) {
                        obj = obj2;
                        break;
                    }
                }
                itemGroupData = (ItemGroupData) obj;
            }
            return itemGroupData;
        }
        gi.k.Z("itemGroups");
        throw null;
    }

    @Override // com.honeyspace.sdk.database.HoneyDataSource
    public final List getHoneyData(ItemType itemType) {
        List listW0;
        gi.k.m(itemType, SALogging.Constants.Detail.KEY_TYPE);
        v8.i iVar = this.f5969e;
        iVar.getClass();
        iVar.g();
        List list = iVar.f24293l;
        if (list != null) {
            synchronized (list) {
                List list2 = iVar.f24293l;
                if (list2 == null) {
                    gi.k.Z(FieldName.ITEMS);
                    throw null;
                }
                ArrayList arrayList = new ArrayList();
                for (Object obj : list2) {
                    if (((ItemData) obj).getType() == itemType) {
                        arrayList.add(obj);
                    }
                }
                listW0 = nm.m.W0(arrayList);
            }
            return listW0;
        }
        gi.k.Z(FieldName.ITEMS);
        throw null;
    }

    @Override // com.honeyspace.sdk.database.HoneyDataSource
    public final List getHoneyGroupData(int i6, DisplayType displayType) {
        gi.k.m(displayType, "displayType");
        return this.f5969e.c(i6, displayType);
    }

    /* JADX WARN: Code duplicated, block: B:32:0x006b  */
    @Override // com.honeyspace.sdk.database.HoneyDataSource
    public final List getHoneyData(ContainerType containerType, int i6) {
        List listW0;
        boolean z2;
        gi.k.m(containerType, "containerType");
        v8.i iVar = this.f5969e;
        iVar.getClass();
        iVar.g();
        List list = iVar.f24293l;
        if (list != null) {
            synchronized (list) {
                List list2 = iVar.f24293l;
                if (list2 == null) {
                    gi.k.Z(FieldName.ITEMS);
                    throw null;
                }
                ArrayList arrayList = new ArrayList();
                for (Object obj : list2) {
                    ItemData itemData = (ItemData) obj;
                    boolean z3 = true;
                    if (itemData.getContainerId() != i6 || itemData.getContainerType() != containerType) {
                        if (itemData.getContainerType() == ContainerType.FOLDER || itemData.getMultiDisplayPosition() == null) {
                            z2 = false;
                        } else {
                            MultiDisplayPosition multiDisplayPosition = itemData.getMultiDisplayPosition();
                            if (multiDisplayPosition != null && multiDisplayPosition.getContainerId() == i6) {
                                MultiDisplayPosition multiDisplayPosition2 = itemData.getMultiDisplayPosition();
                                if ((multiDisplayPosition2 != null ? multiDisplayPosition2.getContainerType() : null) == containerType) {
                                    z2 = true;
                                } else {
                                    z2 = false;
                                }
                            } else {
                                z2 = false;
                            }
                        }
                        if (!z2) {
                            z3 = false;
                        }
                    }
                    if (z3) {
                        arrayList.add(obj);
                    }
                }
                listW0 = nm.m.W0(arrayList);
            }
            return listW0;
        }
        gi.k.Z(FieldName.ITEMS);
        throw null;
    }

    @Override // com.honeyspace.sdk.database.HoneyDataSource
    public final List getHoneyData(int i6, String str) {
        List listW0;
        boolean z2;
        MultiDisplayPosition multiDisplayPosition;
        gi.k.m(str, "component");
        v8.i iVar = this.f5969e;
        iVar.getClass();
        iVar.g();
        List list = iVar.f24293l;
        if (list != null) {
            synchronized (list) {
                List list2 = iVar.f24293l;
                if (list2 == null) {
                    gi.k.Z(FieldName.ITEMS);
                    throw null;
                }
                ArrayList arrayList = new ArrayList();
                for (Object obj : list2) {
                    ItemData itemData = (ItemData) obj;
                    boolean z3 = false;
                    if (gi.k.d(itemData.getComponent(), str)) {
                        if (itemData.getContainerId() != i6) {
                            z2 = itemData.getContainerType() != ContainerType.FOLDER && itemData.getMultiDisplayPosition() != null && (multiDisplayPosition = itemData.getMultiDisplayPosition()) != null && multiDisplayPosition.getContainerId() == i6;
                        }
                        if (z2) {
                            z3 = true;
                        }
                    }
                    if (z3) {
                        arrayList.add(obj);
                    }
                }
                listW0 = nm.m.W0(arrayList);
            }
            return listW0;
        }
        gi.k.Z(FieldName.ITEMS);
        throw null;
    }
}

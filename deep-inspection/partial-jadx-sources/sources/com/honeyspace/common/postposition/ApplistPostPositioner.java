package com.honeyspace.common.postposition;

import android.os.Process;
import com.honeyspace.common.Rune;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.PostPositionDataSource;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.sdk.database.entity.MultiDisplayPosition;
import com.honeyspace.sdk.database.entity.PostPositionAppsData;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.database.field.HiddenType;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.ComponentKey;
import dn.n;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.jvm.internal.z;
import nm.m;
import nm.o;

/* JADX INFO: loaded from: classes.dex */
public final class ApplistPostPositioner implements LogTag {
    private final CoverSyncHelper coverSyncHelper;
    private final HoneyDataSource honeyDataSource;
    private final PostPositionDataSource postPositionDataSource;
    private final PostPositionSharedPref sharedPref;
    private final String tag;

    public ApplistPostPositioner(HoneyDataSource honeyDataSource, PostPositionDataSource postPositionDataSource, PostPositionSharedPref postPositionSharedPref, CoverSyncHelper coverSyncHelper) {
        k.m(honeyDataSource, "honeyDataSource");
        k.m(postPositionDataSource, "postPositionDataSource");
        k.m(postPositionSharedPref, "sharedPref");
        k.m(coverSyncHelper, "coverSyncHelper");
        this.honeyDataSource = honeyDataSource;
        this.postPositionDataSource = postPositionDataSource;
        this.sharedPref = postPositionSharedPref;
        this.coverSyncHelper = coverSyncHelper;
        this.tag = "ApplistPostPositioner";
    }

    private final int addItemToFolderByPostPosition(ComponentKey componentKey, int i6) {
        ItemData honeyData = this.honeyDataSource.getHoneyData(i6);
        LogTagBuildersKt.info(this, "addItemToFolderByPostPosition(start) - " + honeyData);
        if (honeyData == null) {
            LogTagBuildersKt.info(this, "addItemToFolderByPostPosition()  folderInfo is null");
            return -1;
        }
        LogTagBuildersKt.info(this, "addItemToFolderByPostPosition() - " + honeyData.getTitle());
        HoneyDataSource honeyDataSource = this.honeyDataSource;
        String type = HoneyType.APPLIST.getType();
        DeviceStatusSource.Companion companion = DeviceStatusSource.Companion;
        int id2 = ((ItemGroupData) m.H0(honeyDataSource.getHoneyGroupData(type, companion.getDISPLAY_MAIN()))).getId();
        List<ItemGroupData> honeyGroupData = this.honeyDataSource.getHoneyGroupData(HoneyType.PAGE.getType(), companion.getDISPLAY_MAIN());
        ArrayList<ItemGroupData> arrayList = new ArrayList();
        for (Object obj : honeyGroupData) {
            if (((ItemGroupData) obj).getContainerId() == id2) {
                arrayList.add(obj);
            }
        }
        int size = this.honeyDataSource.getHoneyData(ContainerType.FOLDER, i6).size();
        Object objI0 = null;
        for (ItemGroupData itemGroupData : arrayList) {
            HoneyDataSource honeyDataSource2 = this.honeyDataSource;
            int id3 = itemGroupData.getId();
            String strFlattenToShortString = componentKey.getComponentName().flattenToShortString();
            k.l(strFlattenToShortString, "componentKey.componentName.flattenToShortString()");
            objI0 = m.I0(honeyDataSource2.getHoneyData(id3, strFlattenToShortString));
        }
        if (objI0 == null) {
            LogTagBuildersKt.info(this, "addItemToFolderByPostPosition() newItem is null, " + componentKey.getComponentName());
            return -1;
        }
        ItemData itemData = (ItemData) objI0;
        ContainerType containerType = itemData.getContainerType();
        ContainerType containerType2 = ContainerType.FOLDER;
        if (containerType == containerType2) {
            LogTagBuildersKt.info(this, "addItemToFolderByPostPosition() newItem is already in Folder");
            return -1;
        }
        itemData.setContainerId(i6);
        itemData.setContainerType(containerType2);
        itemData.setRank(size);
        this.honeyDataSource.updateItem(itemData);
        LogTagBuildersKt.info(this, "addItemToFolderByPostPosition() " + i6);
        if (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
            if (itemData.getMultiDisplayPosition() == null) {
                makeNewMultiDisplayPosition(itemData);
                MultiDisplayPosition multiDisplayPosition = itemData.getMultiDisplayPosition();
                if (multiDisplayPosition != null) {
                    this.honeyDataSource.insertMultiDisplayPosition(multiDisplayPosition);
                }
            }
            MultiDisplayPosition multiDisplayPosition2 = itemData.getMultiDisplayPosition();
            if (multiDisplayPosition2 != null) {
                multiDisplayPosition2.setContainerType(containerType2);
                multiDisplayPosition2.setRank(size);
                this.honeyDataSource.updateMultiDisplayPosition(multiDisplayPosition2);
            }
        }
        return i6;
    }

    private final PostPositionActionResult checkFolderExist(ComponentKey componentKey, PostPositionAppsData postPositionAppsData, AppItem appItem) {
        int iCheckIsAppsPreloadFolder = checkIsAppsPreloadFolder(postPositionAppsData);
        LogTagBuildersKt.info(this, "checkFolderExist() folderId : " + iCheckIsAppsPreloadFolder);
        if (iCheckIsAppsPreloadFolder == 99999) {
            LogTagBuildersKt.info(this, postPositionAppsData.getFolderName() + " folder already removed by user.");
            return new PostPositionActionResult(PostPositionActionType.NO_ACTION, -1);
        }
        if (iCheckIsAppsPreloadFolder > 0) {
            int iAddItemToFolderByPostPosition = addItemToFolderByPostPosition(componentKey, iCheckIsAppsPreloadFolder);
            if (iAddItemToFolderByPostPosition == -1) {
                LogTagBuildersKt.info(this, "fail to add item to folder  : " + componentKey.getComponentName().flattenToShortString());
                return new PostPositionActionResult(PostPositionActionType.NO_ACTION, -1);
            }
            LogTagBuildersKt.info(this, "folder exist. folderId is " + iCheckIsAppsPreloadFolder + " add to folder");
            return new PostPositionActionResult(PostPositionActionType.ADDED_INTO_FOLDER, iAddItemToFolderByPostPosition);
        }
        PostPositionSharedPref postPositionSharedPref = this.sharedPref;
        String folderName = postPositionAppsData.getFolderName();
        DeviceStatusSource.Companion companion = DeviceStatusSource.Companion;
        int folderId = postPositionSharedPref.getFolderId(folderName, true, companion.getDISPLAY_MAIN().getValue());
        ItemData honeyData = this.honeyDataSource.getHoneyData(folderId);
        LogTagBuildersKt.info(this, "folder is not created so need to make a folder by folderId : " + folderId + ", " + honeyData);
        if (folderId <= 0 || honeyData == null) {
            LogTagBuildersKt.info(this, "add item and save ready id: " + appItem.getId());
            this.sharedPref.writeFolderId(postPositionAppsData.getFolderName(), appItem.getId(), true, companion.getDISPLAY_MAIN().getValue());
            return new PostPositionActionResult(PostPositionActionType.NO_ACTION, -1);
        }
        int iCreateFolderAndAddItem = createFolderAndAddItem(honeyData, postPositionAppsData, componentKey);
        if (iCreateFolderAndAddItem == -1) {
            return new PostPositionActionResult(PostPositionActionType.NO_ACTION, -1);
        }
        LogTagBuildersKt.info(this, "create folder. folderId is " + iCreateFolderAndAddItem);
        return new PostPositionActionResult(PostPositionActionType.FOLDER_CREATED, iCreateFolderAndAddItem);
    }

    private final int checkIsAppsPreloadFolder(PostPositionAppsData postPositionAppsData) {
        if (!postPositionAppsData.isPreloadedFolder()) {
            int folderId = this.sharedPref.getFolderId(postPositionAppsData.getFolderName(), false, DeviceStatusSource.Companion.getDISPLAY_MAIN().getValue());
            LogTagBuildersKt.warn(this, "folder is not preloaded folder. folderId is " + folderId);
            return folderId;
        }
        PostPositionSharedPref postPositionSharedPref = this.sharedPref;
        String folderName = postPositionAppsData.getFolderName();
        DeviceStatusSource.Companion companion = DeviceStatusSource.Companion;
        int preloadedFolderId = postPositionSharedPref.getPreloadedFolderId(folderName, companion.getDISPLAY_MAIN().getValue());
        LogTagBuildersKt.warn(this, "folder is preloaded folder. folderId is " + preloadedFolderId);
        if (preloadedFolderId >= 0) {
            return preloadedFolderId;
        }
        int folderId2 = this.sharedPref.getFolderId(postPositionAppsData.getFolderName(), false, companion.getDISPLAY_MAIN().getValue());
        LogTagBuildersKt.warn(this, "request preloaded folder. but not created by xml so find other folder type : " + folderId2);
        return folderId2;
    }

    private final int createFolderAndAddItem(ItemData itemData, PostPositionAppsData postPositionAppsData, ComponentKey componentKey) {
        LogTagBuildersKt.info(this, "createFolderAndAddItem() create folder from ready id, appItem : " + itemData + ", itemInfo : " + postPositionAppsData);
        if (isSameWithReadyItem(itemData.getComponent(), componentKey)) {
            LogTagBuildersKt.info(this, "already write as folder ready id");
            return -1;
        }
        int iCreateFolderAndAddItemByPostPosition = createFolderAndAddItemByPostPosition(itemData, postPositionAppsData.getFolderName(), componentKey);
        if (iCreateFolderAndAddItemByPostPosition == -1) {
            LogTagBuildersKt.info(this, "createFolder Child item isn't exist : " + componentKey.getComponentName().flattenToShortString());
        } else {
            PostPositionSharedPref postPositionSharedPref = this.sharedPref;
            String folderName = postPositionAppsData.getFolderName();
            DeviceStatusSource.Companion companion = DeviceStatusSource.Companion;
            postPositionSharedPref.removeFolderId(folderName, true, companion.getDISPLAY_MAIN().getValue());
            this.sharedPref.writeFolderId(postPositionAppsData.getFolderName(), iCreateFolderAndAddItemByPostPosition, false, companion.getDISPLAY_MAIN().getValue());
        }
        return iCreateFolderAndAddItemByPostPosition;
    }

    private final int createFolderAndAddItemByPostPosition(ItemData itemData, String str, ComponentKey componentKey) {
        MultiDisplayPosition multiDisplayPosition;
        Object next;
        if (itemData == null) {
            LogTagBuildersKt.info(this, "createFolderAndAddItemByPostPosition() - appItem is null!");
            return -1;
        }
        ItemData itemData2 = new ItemData(this.honeyDataSource.getNewHoneyId(), ItemType.FOLDER, str, null, null, 0, null, null, null, 0, 0, 0, 0, null, 0, 0, itemData.getRank(), null, 0, 0, ContainerType.ITEM_GROUP, itemData.getContainerId(), 0.0f, 0.0f, 0.0f, null, 0, 131006456, null);
        HoneyDataSource honeyDataSource = this.honeyDataSource;
        String type = HoneyType.APPLIST.getType();
        DeviceStatusSource.Companion companion = DeviceStatusSource.Companion;
        int id2 = ((ItemGroupData) m.H0(honeyDataSource.getHoneyGroupData(type, companion.getDISPLAY_MAIN()))).getId();
        List<ItemGroupData> honeyGroupData = this.honeyDataSource.getHoneyGroupData(HoneyType.PAGE.getType(), companion.getDISPLAY_MAIN());
        ArrayList<ItemGroupData> arrayList = new ArrayList();
        Iterator<T> it = honeyGroupData.iterator();
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            Object next2 = it.next();
            if (((ItemGroupData) next2).getContainerId() == id2) {
                arrayList.add(next2);
            }
        }
        z zVar = new z();
        for (ItemGroupData itemGroupData : arrayList) {
            HoneyDataSource honeyDataSource2 = this.honeyDataSource;
            int id3 = itemGroupData.getId();
            String strFlattenToShortString = componentKey.getComponentName().flattenToShortString();
            k.l(strFlattenToShortString, "componentKey.componentName.flattenToShortString()");
            Iterator<T> it2 = honeyDataSource2.getHoneyData(id3, strFlattenToShortString).iterator();
            do {
                if (!it2.hasNext()) {
                    next = null;
                    break;
                }
                next = it2.next();
            } while (!(((ItemData) next).getProfileId() == Process.myUserHandle().semGetIdentifier()));
            zVar.f16619e = next;
        }
        LogTagBuildersKt.info(this, "createFolderAndAddItemByPostPosition() newItem : " + zVar.f16619e + ", appItem : " + itemData + ", folder : " + itemData2);
        Object obj = zVar.f16619e;
        if (obj == null) {
            LogTagBuildersKt.errorInfo(this, "createFolderAndAddItemByPostPosition() newItem is null, " + componentKey.getComponentName());
            this.honeyDataSource.deleteItem(itemData2, "createFolderAndAddItemByPostPosition failed");
            return -1;
        }
        ItemData itemData3 = (ItemData) obj;
        if (itemData3.getId() == itemData.getId() && n.k0(itemData3.getComponent(), itemData.getComponent(), false) && itemData3.getProfileId() == itemData.getProfileId()) {
            LogTagBuildersKt.errorInfo(this, "createFolderAndAddItemByPostPosition() newItem is same with appItem : " + itemData);
            this.honeyDataSource.deleteItem(itemData2, "createFolderAndAddItemByPostPosition failed");
            return -1;
        }
        HiddenType hidden = itemData3.getHidden();
        HiddenType hiddenType = HiddenType.UNHIDDEN;
        if (hidden != hiddenType || itemData.getHidden() != hiddenType) {
            LogTagBuildersKt.errorInfo(this, "createFolderAndAddItemByPostPosition() one is hidden, newItem.hidden : " + itemData3.getHidden() + " appItem.hidden : " + itemData.getHidden());
            this.honeyDataSource.deleteItem(itemData2, "createFolderAndAddItemByPostPosition failed");
            return -1;
        }
        itemData.setContainerId(itemData2.getId());
        itemData3.setContainerId(itemData2.getId());
        ContainerType containerType = ContainerType.FOLDER;
        itemData.setContainerType(containerType);
        itemData3.setContainerType(containerType);
        itemData.setRank(0);
        itemData3.setRank(1);
        this.honeyDataSource.insertItem(itemData2);
        this.honeyDataSource.updateItem(itemData);
        this.honeyDataSource.updateItem(itemData3);
        LogTagBuildersKt.info(this, "createFolderAndAddItemByPostPosition() folder : " + itemData2 + ", appItem : " + itemData + ", newItem : " + itemData3);
        if (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
            makeNewMultiDisplayPosition(itemData2);
            MultiDisplayPosition multiDisplayPosition2 = itemData2.getMultiDisplayPosition();
            if (multiDisplayPosition2 != null) {
                this.honeyDataSource.insertMultiDisplayPosition(multiDisplayPosition2);
            }
            MultiDisplayPosition multiDisplayPosition3 = itemData2.getMultiDisplayPosition();
            if (multiDisplayPosition3 != null && (multiDisplayPosition = itemData.getMultiDisplayPosition()) != null) {
                multiDisplayPosition3.setContainerId(multiDisplayPosition.getContainerId());
                multiDisplayPosition3.setRank(multiDisplayPosition.getRank());
                this.honeyDataSource.updateMultiDisplayPosition(multiDisplayPosition);
            }
            if (itemData.getMultiDisplayPosition() == null) {
                makeNewMultiDisplayPosition(itemData);
                MultiDisplayPosition multiDisplayPosition4 = itemData.getMultiDisplayPosition();
                if (multiDisplayPosition4 != null) {
                    this.honeyDataSource.insertMultiDisplayPosition(multiDisplayPosition4);
                }
            }
            MultiDisplayPosition multiDisplayPosition5 = itemData.getMultiDisplayPosition();
            if (multiDisplayPosition5 != null) {
                multiDisplayPosition5.setContainerType(containerType);
                multiDisplayPosition5.setRank(0);
                this.honeyDataSource.updateMultiDisplayPosition(multiDisplayPosition5);
            }
            if (itemData3.getMultiDisplayPosition() == null) {
                makeNewMultiDisplayPosition(itemData3);
                MultiDisplayPosition multiDisplayPosition6 = itemData3.getMultiDisplayPosition();
                if (multiDisplayPosition6 != null) {
                    this.honeyDataSource.insertMultiDisplayPosition(multiDisplayPosition6);
                }
            }
            MultiDisplayPosition multiDisplayPosition7 = itemData3.getMultiDisplayPosition();
            if (multiDisplayPosition7 != null) {
                multiDisplayPosition7.setContainerType(containerType);
                multiDisplayPosition7.setRank(1);
                this.honeyDataSource.updateMultiDisplayPosition(multiDisplayPosition7);
            }
        }
        return itemData2.getId();
    }

    private final List<ItemGroupData> getAcrossGroupItem() {
        if (!Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
            return o.f18313e;
        }
        DisplayType displayType = CoverSyncHelper.useCoverData$default(this.coverSyncHelper, false, 1, null) ? DisplayType.MAIN : DisplayType.COVER;
        List<ItemGroupData> honeyGroupData = this.honeyDataSource.getHoneyGroupData(HoneyType.APPLIST.getType(), displayType);
        if (!honeyGroupData.isEmpty()) {
            return this.honeyDataSource.getHoneyGroupData(((ItemGroupData) m.H0(honeyGroupData)).getId(), displayType);
        }
        throw new IllegalArgumentException("Failed requirement.".toString());
    }

    private final boolean isSameWithReadyItem(String str, ComponentKey componentKey) {
        if (str == null) {
            return false;
        }
        return k.d(str, componentKey.getComponentName().toString());
    }

    private final void makeNewMultiDisplayPosition(ItemData itemData) {
        if (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
            List<ItemGroupData> acrossGroupItem = getAcrossGroupItem();
            LogTagBuildersKt.info(this, "makeNewMultiDisplayPosition : " + acrossGroupItem);
            Object next = null;
            if (CoverSyncHelper.useCoverData$default(this.coverSyncHelper, false, 1, null)) {
                itemData.setMultiDisplayPosition(new MultiDisplayPosition(this.honeyDataSource.getNewMultiDisplayPositionId(), itemData.getId(), DeviceStatusSource.Companion.getDISPLAY_COVER(), itemData.getContainerType(), 0, 0, 0, 0, 240, null));
                return;
            }
            int newMultiDisplayPositionId = this.honeyDataSource.getNewMultiDisplayPositionId();
            int id2 = itemData.getId();
            DisplayType display_cover = DeviceStatusSource.Companion.getDISPLAY_COVER();
            ContainerType containerType = itemData.getContainerType();
            Iterator<T> it = acrossGroupItem.iterator();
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
            itemData.setMultiDisplayPosition(new MultiDisplayPosition(newMultiDisplayPositionId, id2, display_cover, containerType, itemGroupData != null ? itemGroupData.getId() : -1, 0, 0, Integer.MAX_VALUE, 96, null));
        }
    }

    public final PostPositionActionResult addAppItem(ComponentKey componentKey, PostPositionAppsData postPositionAppsData, AppItem appItem) {
        k.m(componentKey, "componentKey");
        k.m(postPositionAppsData, "appsData");
        k.m(appItem, "addedItem");
        if (postPositionAppsData.getResultState()) {
            return new PostPositionActionResult(PostPositionActionType.NO_ACTION, -1);
        }
        PostPositionActionResult postPositionActionResultCheckFolderExist = checkFolderExist(componentKey, postPositionAppsData, appItem);
        if (!postPositionAppsData.getResultState()) {
            postPositionAppsData.setResultState(true);
            this.postPositionDataSource.update(postPositionAppsData);
        }
        return postPositionActionResultCheckFolderExist;
    }

    public final PostPositionSharedPref getSharedPref() {
        return this.sharedPref;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final void setUp() {
        this.sharedPref.setContainer(HoneyType.APPLIST.getType());
    }
}

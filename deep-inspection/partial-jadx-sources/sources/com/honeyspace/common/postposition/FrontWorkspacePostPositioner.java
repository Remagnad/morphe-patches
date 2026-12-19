package com.honeyspace.common.postposition;

import android.graphics.Bitmap;
import android.os.UserHandle;
import android.support.v4.media.e;
import android.text.TextUtils;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.PostPositionDataSource;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.sdk.database.entity.PostPositionFrontHomeData;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.database.field.HiddenType;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.ComponentKey;
import dn.n;
import gi.k;
import java.io.ByteArrayOutputStream;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import nm.m;

/* JADX INFO: loaded from: classes.dex */
public final class FrontWorkspacePostPositioner implements LogTag {
    private final HoneyDataSource honeyDataSource;
    private final HoneySystemSource honeySystemSource;
    private final PostPositionDataSource postPositionDataSource;
    private final PreferenceDataSource preferenceDataSource;
    private final PostPositionSharedPref sharedPref;
    private final String tag;

    public FrontWorkspacePostPositioner(HoneyDataSource honeyDataSource, PostPositionDataSource postPositionDataSource, PostPositionSharedPref postPositionSharedPref, HoneySystemSource honeySystemSource, PreferenceDataSource preferenceDataSource) {
        k.m(honeyDataSource, "honeyDataSource");
        k.m(postPositionDataSource, "postPositionDataSource");
        k.m(postPositionSharedPref, "sharedPref");
        k.m(honeySystemSource, "honeySystemSource");
        k.m(preferenceDataSource, "preferenceDataSource");
        this.honeyDataSource = honeyDataSource;
        this.postPositionDataSource = postPositionDataSource;
        this.sharedPref = postPositionSharedPref;
        this.honeySystemSource = honeySystemSource;
        this.preferenceDataSource = preferenceDataSource;
        this.tag = "FrontWorkspacePostPositioner";
    }

    private final PostPositionActionResult addItem(ComponentKey componentKey, UserHandle userHandle, PostPositionFrontHomeData postPositionFrontHomeData, AppItem appItem) {
        if (isAlreadyExistOnHomescreen(componentKey, userHandle, postPositionFrontHomeData, appItem)) {
            return new PostPositionActionResult(PostPositionActionType.NO_ACTION, -1);
        }
        String folderName = postPositionFrontHomeData.getFolderName();
        return !TextUtils.isEmpty(folderName) ? addToFolder(componentKey, postPositionFrontHomeData, folderName, appItem) : addToWorkspace(componentKey, postPositionFrontHomeData, appItem);
    }

    private final int addItemToFolderByPostPosition(ComponentKey componentKey, int i6) {
        ItemData honeyData = this.honeyDataSource.getHoneyData(i6);
        LogTagBuildersKt.info(this, "addItemToFolderByPostPosition(start) - " + honeyData);
        if (honeyData == null) {
            LogTagBuildersKt.info(this, "addItemToFolderByPostPosition() folderInfo is null");
            return -1;
        }
        LogTagBuildersKt.info(this, "addItemToFolderByPostPosition() - " + honeyData.getTitle());
        HoneyDataSource honeyDataSource = this.honeyDataSource;
        String type = HoneyType.WORKSPACE.getType();
        DeviceStatusSource.Companion companion = DeviceStatusSource.Companion;
        int id2 = ((ItemGroupData) m.H0(honeyDataSource.getHoneyGroupData(type, companion.getDISPLAY_COVER()))).getId();
        List<ItemGroupData> honeyGroupData = this.honeyDataSource.getHoneyGroupData(HoneyType.PAGE.getType(), companion.getDISPLAY_COVER());
        ArrayList<ItemGroupData> arrayList = new ArrayList();
        Iterator<T> it = honeyGroupData.iterator();
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            Object next = it.next();
            if (((ItemGroupData) next).getContainerId() == id2) {
                arrayList.add(next);
            }
        }
        int size = this.honeyDataSource.getHoneyData(ContainerType.FOLDER, i6).size();
        Object objH0 = null;
        for (ItemGroupData itemGroupData : arrayList) {
            HoneyDataSource honeyDataSource2 = this.honeyDataSource;
            int id3 = itemGroupData.getId();
            String strFlattenToShortString = componentKey.getComponentName().flattenToShortString();
            k.l(strFlattenToShortString, "componentKey.componentName.flattenToShortString()");
            if (!honeyDataSource2.getHoneyData(id3, strFlattenToShortString).isEmpty()) {
                HoneyDataSource honeyDataSource3 = this.honeyDataSource;
                int id4 = itemGroupData.getId();
                String strFlattenToShortString2 = componentKey.getComponentName().flattenToShortString();
                k.l(strFlattenToShortString2, "componentKey.componentName.flattenToShortString()");
                objH0 = m.H0(honeyDataSource3.getHoneyData(id4, strFlattenToShortString2));
            }
        }
        if (objH0 == null) {
            LogTagBuildersKt.info(this, "addItemToFolderByPostPosition() newItem is null, " + componentKey.getComponentName());
            return -1;
        }
        ItemData itemData = (ItemData) objH0;
        itemData.setContainerId(i6);
        itemData.setContainerType(ContainerType.FOLDER);
        itemData.setRank(size);
        this.honeyDataSource.updateItem(itemData);
        LogTagBuildersKt.info(this, "addItemToFolderByPostPosition() " + i6);
        return i6;
    }

    private final ItemData addShortcut(PostPositionFrontHomeData postPositionFrontHomeData, AppItem appItem) {
        Object next;
        ItemGroupData itemGroupData;
        LogTagBuildersKt.info(this, "addToHomeShortcut()");
        performHomeNewPage(postPositionFrontHomeData, false);
        HoneyDataSource honeyDataSource = this.honeyDataSource;
        String type = HoneyType.WORKSPACE.getType();
        DeviceStatusSource.Companion companion = DeviceStatusSource.Companion;
        int id2 = ((ItemGroupData) m.H0(honeyDataSource.getHoneyGroupData(type, companion.getDISPLAY_COVER()))).getId();
        Iterator<T> it = this.honeyDataSource.getHoneyGroupData(HoneyType.PAGE.getType(), companion.getDISPLAY_COVER()).iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
            itemGroupData = (ItemGroupData) next;
        } while (!(itemGroupData.getContainerId() == id2 && itemGroupData.getRank() == postPositionFrontHomeData.getPageIndex()));
        ItemGroupData itemGroupData2 = (ItemGroupData) next;
        Integer numValueOf = itemGroupData2 != null ? Integer.valueOf(itemGroupData2.getId()) : null;
        if (numValueOf == null) {
            LogTagBuildersKt.info(this, "not exist page : " + postPositionFrontHomeData.getPageIndex());
            return null;
        }
        ItemData honeyData = this.honeyDataSource.getHoneyData(appItem.getId());
        if (honeyData == null) {
            LogTagBuildersKt.info(this, "ItemData is not created!");
            return null;
        }
        honeyData.setContainerId(numValueOf.intValue());
        honeyData.setTitle(postPositionFrontHomeData.getShortcutTitle());
        honeyData.setSpanX(1);
        honeyData.setSpanY(1);
        honeyData.setPositionX(postPositionFrontHomeData.getCellX());
        honeyData.setPositionY(postPositionFrontHomeData.getCellY());
        this.honeyDataSource.updateItem(honeyData);
        LogTagBuildersKt.info(this, "updateItem " + honeyData);
        return honeyData;
    }

    private final PostPositionActionResult addToFolder(ComponentKey componentKey, PostPositionFrontHomeData postPositionFrontHomeData, String str, AppItem appItem) {
        int folderId;
        if (postPositionFrontHomeData.isPreloadedFolder()) {
            PostPositionSharedPref postPositionSharedPref = this.sharedPref;
            DeviceStatusSource.Companion companion = DeviceStatusSource.Companion;
            folderId = postPositionSharedPref.getPreloadedFolderId(str, companion.getDISPLAY_COVER().getValue());
            LogTagBuildersKt.warn(this, "folder is preloaded folder. folderId is " + folderId);
            if (folderId < 0) {
                folderId = this.sharedPref.getFolderId(str, false, companion.getDISPLAY_COVER().getValue());
                LogTagBuildersKt.warn(this, "request preloaded folder. but not created by xml so find other folder type : " + folderId);
            }
        } else {
            folderId = this.sharedPref.getFolderId(str, false, DeviceStatusSource.Companion.getDISPLAY_COVER().getValue());
            LogTagBuildersKt.warn(this, "folder is not preloaded folder. folderId is " + folderId);
        }
        return checkFolderExist(componentKey, postPositionFrontHomeData, folderId, appItem);
    }

    private final PostPositionActionResult addToWorkspace(ComponentKey componentKey, PostPositionFrontHomeData postPositionFrontHomeData, AppItem appItem) {
        if (addShortcut(postPositionFrontHomeData, appItem) != null) {
            return new PostPositionActionResult(PostPositionActionType.ADD_APP_ITEM, -1);
        }
        LogTagBuildersKt.info(this, "Child item isn't exist : " + componentKey.getComponentName().flattenToShortString());
        return new PostPositionActionResult(PostPositionActionType.NO_ACTION, -1);
    }

    private final PostPositionActionResult addToWorkspaceAndUpdateReadyId(ComponentKey componentKey, PostPositionFrontHomeData postPositionFrontHomeData, AppItem appItem) {
        ItemData itemDataAddShortcut = addShortcut(postPositionFrontHomeData, appItem);
        if (itemDataAddShortcut == null) {
            LogTagBuildersKt.info(this, "addShortcut return item is null : " + componentKey.getComponentName().flattenToShortString());
            return new PostPositionActionResult(PostPositionActionType.NO_ACTION, -1);
        }
        LogTagBuildersKt.info(this, "add item and save ready id, shortcutItem: " + itemDataAddShortcut);
        PostPositionSharedPref postPositionSharedPref = this.sharedPref;
        String folderName = postPositionFrontHomeData.getFolderName();
        k.j(folderName);
        postPositionSharedPref.writeFolderId(folderName, itemDataAddShortcut.getId(), true, DeviceStatusSource.Companion.getDISPLAY_COVER().getValue());
        return new PostPositionActionResult(PostPositionActionType.ADD_APP_ITEM, -1);
    }

    private final void checkAndUpdatePositionInfo(PostPositionFrontHomeData postPositionFrontHomeData) {
        boolean z2;
        int pageIndex = postPositionFrontHomeData.getPageIndex();
        int cellX = postPositionFrontHomeData.getCellX();
        int cellY = postPositionFrontHomeData.getCellY();
        int spanX = postPositionFrontHomeData.getSpanX();
        int spanY = postPositionFrontHomeData.getSpanY();
        if (cellX < 0) {
            cellX = 0;
        }
        if (cellY < 0) {
            cellY = 0;
        }
        int iIntValue = this.preferenceDataSource.getWorkspaceCellY().getValue().intValue();
        int[] iArr = {this.preferenceDataSource.getWorkspaceCellX().getValue().intValue(), iIntValue};
        int i6 = iArr[0];
        if (cellX > i6 - 1) {
            cellX = i6 - 1;
        }
        if (cellY > iIntValue - 1) {
            cellY = iIntValue - 1;
        }
        if (postPositionFrontHomeData.getItemType() == 1) {
            setWidgetSpanXY(postPositionFrontHomeData, cellX, cellY, spanX, spanY, iArr);
        }
        if (postPositionFrontHomeData.getItemType() == 2) {
            String shortcutTitle = postPositionFrontHomeData.getShortcutTitle();
            byte[] shortcutIcon = postPositionFrontHomeData.getShortcutIcon();
            if (shortcutTitle == null || shortcutIcon == null) {
                Bitmap defaultIcon = this.honeySystemSource.getIconSource().getDefaultIcon();
                shortcutIcon = defaultIcon != null ? toByteArray(defaultIcon) : null;
                shortcutTitle = "Untitled";
            }
            setShortcutInfo(postPositionFrontHomeData, shortcutTitle, shortcutIcon);
        }
        HoneyDataSource honeyDataSource = this.honeyDataSource;
        String type = HoneyType.WORKSPACE.getType();
        DeviceStatusSource.Companion companion = DeviceStatusSource.Companion;
        List<ItemGroupData> honeyGroupData = this.honeyDataSource.getHoneyGroupData(((ItemGroupData) m.H0(honeyDataSource.getHoneyGroupData(type, companion.getDISPLAY_COVER()))).getId(), companion.getDISPLAY_COVER());
        ArrayList arrayList = new ArrayList();
        for (Object obj : honeyGroupData) {
            if (k.d(((ItemGroupData) obj).getType(), HoneyType.PAGE.getType())) {
                arrayList.add(obj);
            }
        }
        if (pageIndex >= arrayList.size()) {
            pageIndex = arrayList.size();
            LogTagBuildersKt.info(this, "checkAndUpdatePositionInfo, newPage index: " + pageIndex);
            z2 = true;
        } else {
            z2 = false;
            if (pageIndex < 0) {
                pageIndex = 0;
            }
        }
        postPositionFrontHomeData.setNewPageNeeded(postPositionFrontHomeData.isNewPageNeeded() || z2);
        postPositionFrontHomeData.setPageIndex(pageIndex);
        postPositionFrontHomeData.setCellX(cellX);
        postPositionFrontHomeData.setCellY(cellY);
    }

    private final PostPositionActionResult checkFolderExist(ComponentKey componentKey, PostPositionFrontHomeData postPositionFrontHomeData, int i6, AppItem appItem) {
        LogTagBuildersKt.info(this, "checkFolderExist() folderId : " + i6);
        if (i6 == 99999) {
            LogTagBuildersKt.info(this, postPositionFrontHomeData.getFolderName() + " folder already removed by user.");
            return new PostPositionActionResult(PostPositionActionType.NO_ACTION, -1);
        }
        if (i6 > 0) {
            int iAddItemToFolderByPostPosition = addItemToFolderByPostPosition(componentKey, i6);
            if (iAddItemToFolderByPostPosition == -1) {
                LogTagBuildersKt.info(this, "fail to add item to folder  : " + componentKey.getComponentName().flattenToShortString());
                return new PostPositionActionResult(PostPositionActionType.NO_ACTION, -1);
            }
            LogTagBuildersKt.info(this, "folder exist. folderId is " + i6 + " add to folder");
            return new PostPositionActionResult(PostPositionActionType.ADDED_INTO_FOLDER, iAddItemToFolderByPostPosition);
        }
        if (postPositionFrontHomeData.getFolderName() == null) {
            return new PostPositionActionResult(PostPositionActionType.NO_ACTION, -1);
        }
        PostPositionSharedPref postPositionSharedPref = this.sharedPref;
        String folderName = postPositionFrontHomeData.getFolderName();
        DeviceStatusSource.Companion companion = DeviceStatusSource.Companion;
        boolean z2 = true;
        int folderId = postPositionSharedPref.getFolderId(folderName, true, companion.getDISPLAY_COVER().getValue());
        LogTagBuildersKt.info(this, "folder is not created so need to make a folder by folderId : " + folderId + ", screenType: " + companion.getDISPLAY_COVER().getValue());
        ItemData honeyData = this.honeyDataSource.getHoneyData(folderId);
        if (honeyData == null) {
            LogTagBuildersKt.info(this, "can't find item with folder ready id : " + folderId);
        } else if (honeyData.getType() != ItemType.APP) {
            LogTagBuildersKt.info(this, "wrong type for home post position : " + honeyData.getId() + ", " + honeyData.getType());
        } else {
            int id2 = honeyData.getId();
            String title = honeyData.getTitle();
            ItemType type = honeyData.getType();
            String component = honeyData.getComponent();
            StringBuilder sbS = e.s("find item with folder ready id(", folderId, ") : ", id2, ", ");
            sbS.append(title);
            sbS.append(", ");
            sbS.append(type);
            sbS.append(", ");
            sbS.append(component);
            LogTagBuildersKt.info(this, sbS.toString());
        }
        int id3 = ((ItemGroupData) m.H0(this.honeyDataSource.getHoneyGroupData(HoneyType.WORKSPACE.getType(), companion.getDISPLAY_COVER()))).getId();
        List<ItemGroupData> honeyGroupData = this.honeyDataSource.getHoneyGroupData(HoneyType.PAGE.getType(), companion.getDISPLAY_COVER());
        ArrayList arrayList = new ArrayList();
        Iterator<T> it = honeyGroupData.iterator();
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            Object next = it.next();
            if (((ItemGroupData) next).getContainerId() == id3) {
                arrayList.add(next);
            }
        }
        if (folderId > 0 && honeyData != null && honeyData.getType() == ItemType.APP) {
            if (!arrayList.isEmpty()) {
                Iterator it2 = arrayList.iterator();
                do {
                    if (!it2.hasNext()) {
                        z2 = false;
                        break;
                    }
                } while (!(((ItemGroupData) it2.next()).getId() == honeyData.getContainerId()));
            } else {
                z2 = false;
                break;
            }
            if (z2) {
                if (isSameWithReadyItem(honeyData.getComponent(), componentKey)) {
                    LogTagBuildersKt.info(this, "already write as folder ready id");
                    return new PostPositionActionResult(PostPositionActionType.NO_ACTION, -1);
                }
                int iCreateFolderAndAddItem = createFolderAndAddItem(honeyData, postPositionFrontHomeData, componentKey);
                if (iCreateFolderAndAddItem == -1) {
                    return new PostPositionActionResult(PostPositionActionType.NO_ACTION, -1);
                }
                LogTagBuildersKt.info(this, "create folder. folderId is " + iCreateFolderAndAddItem);
                return new PostPositionActionResult(PostPositionActionType.FOLDER_CREATED, iCreateFolderAndAddItem);
            }
        }
        return addToWorkspaceAndUpdateReadyId(componentKey, postPositionFrontHomeData, appItem);
    }

    private final int createFolderAndAddItem(ItemData itemData, PostPositionFrontHomeData postPositionFrontHomeData, ComponentKey componentKey) {
        LogTagBuildersKt.info(this, "createFolderAndAddItem() create folder from ready id, appItem : " + itemData + ", itemInfo : " + postPositionFrontHomeData);
        if (isSameWithReadyItem(itemData.getComponent(), componentKey)) {
            LogTagBuildersKt.info(this, "already write as folder ready id");
            return -1;
        }
        int iCreateFolderAndAddItemByPostPosition = createFolderAndAddItemByPostPosition(itemData, postPositionFrontHomeData, componentKey);
        if (iCreateFolderAndAddItemByPostPosition == -1) {
            LogTagBuildersKt.info(this, "createFolder Child item isn't exist : " + componentKey.getComponentName().flattenToShortString());
        } else {
            PostPositionSharedPref postPositionSharedPref = this.sharedPref;
            String folderName = postPositionFrontHomeData.getFolderName();
            k.j(folderName);
            DeviceStatusSource.Companion companion = DeviceStatusSource.Companion;
            postPositionSharedPref.removeFolderId(folderName, true, companion.getDISPLAY_COVER().getValue());
            PostPositionSharedPref postPositionSharedPref2 = this.sharedPref;
            String folderName2 = postPositionFrontHomeData.getFolderName();
            k.j(folderName2);
            postPositionSharedPref2.writeFolderId(folderName2, iCreateFolderAndAddItemByPostPosition, false, companion.getDISPLAY_COVER().getValue());
        }
        return iCreateFolderAndAddItemByPostPosition;
    }

    private final int createFolderAndAddItemByPostPosition(ItemData itemData, PostPositionFrontHomeData postPositionFrontHomeData, ComponentKey componentKey) {
        if (itemData == null) {
            LogTagBuildersKt.info(this, "createFolderAndAddItemByPostPosition() - appItem is null!");
            return -1;
        }
        ItemData itemData2 = new ItemData(this.honeyDataSource.getNewHoneyId(), ItemType.FOLDER, postPositionFrontHomeData.getFolderName(), null, null, 0, null, null, null, 0, 0, 0, 0, null, 0, 0, itemData.getRank(), null, itemData.getPositionX(), itemData.getPositionY(), ContainerType.ITEM_GROUP, itemData.getContainerId(), 0.0f, 0.0f, 0.0f, null, 0, 130220024, null);
        HoneyDataSource honeyDataSource = this.honeyDataSource;
        String type = HoneyType.WORKSPACE.getType();
        DeviceStatusSource.Companion companion = DeviceStatusSource.Companion;
        int id2 = ((ItemGroupData) m.H0(honeyDataSource.getHoneyGroupData(type, companion.getDISPLAY_COVER()))).getId();
        List<ItemGroupData> honeyGroupData = this.honeyDataSource.getHoneyGroupData(HoneyType.PAGE.getType(), companion.getDISPLAY_COVER());
        ArrayList<ItemGroupData> arrayList = new ArrayList();
        Iterator<T> it = honeyGroupData.iterator();
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            Object next = it.next();
            if (((ItemGroupData) next).getContainerId() == id2) {
                arrayList.add(next);
            }
        }
        Object objH0 = null;
        for (ItemGroupData itemGroupData : arrayList) {
            HoneyDataSource honeyDataSource2 = this.honeyDataSource;
            int id3 = itemGroupData.getId();
            String strFlattenToShortString = componentKey.getComponentName().flattenToShortString();
            k.l(strFlattenToShortString, "componentKey.componentName.flattenToShortString()");
            if (!honeyDataSource2.getHoneyData(id3, strFlattenToShortString).isEmpty()) {
                HoneyDataSource honeyDataSource3 = this.honeyDataSource;
                int id4 = itemGroupData.getId();
                String strFlattenToShortString2 = componentKey.getComponentName().flattenToShortString();
                k.l(strFlattenToShortString2, "componentKey.componentName.flattenToShortString()");
                objH0 = m.H0(honeyDataSource3.getHoneyData(id4, strFlattenToShortString2));
            }
        }
        LogTagBuildersKt.info(this, "createFolderAndAddItemByPostPosition() newItem : " + objH0 + ", appItem : " + itemData + ", folder : " + itemData2);
        if (objH0 == null) {
            LogTagBuildersKt.info(this, "createFolderAndAddItemByPostPosition() newItem is null, " + componentKey.getComponentName());
            this.honeyDataSource.deleteItem(itemData2, "createFolderAndAddItemByPostPosition failed");
            return -1;
        }
        ItemData itemData3 = (ItemData) objH0;
        if (itemData3.getId() == itemData.getId() && n.k0(itemData3.getComponent(), itemData.getComponent(), false) && itemData3.getProfileId() == itemData.getProfileId()) {
            LogTagBuildersKt.info(this, "createFolderAndAddItemByPostPosition() newItem is same with appItem : " + itemData);
            this.honeyDataSource.deleteItem(itemData2, "createFolderAndAddItemByPostPosition failed");
            return -1;
        }
        HiddenType hidden = itemData3.getHidden();
        HiddenType hiddenType = HiddenType.UNHIDDEN;
        if (hidden != hiddenType || itemData.getHidden() != hiddenType) {
            LogTagBuildersKt.info(this, "createFolderAndAddItemByPostPosition() one is hidden, newItem.hidden : " + itemData3.getHidden() + " appItem.hidden : " + itemData.getHidden());
            this.honeyDataSource.deleteItem(itemData2, "createFolderAndAddItemByPostPosition failed");
            return -1;
        }
        itemData.setPositionX(-1);
        itemData.setPositionY(-1);
        itemData.setContainerId(itemData2.getId());
        itemData3.setContainerId(itemData2.getId());
        ContainerType containerType = ContainerType.FOLDER;
        itemData.setContainerType(containerType);
        itemData3.setContainerType(containerType);
        itemData.setRank(0);
        itemData3.setRank(1);
        LogTagBuildersKt.info(this, "createFolderAndAddItemByPostPosition() folder : " + itemData2 + ", appItem : " + itemData + ", newItem : " + itemData3);
        this.honeyDataSource.insertItem(itemData2);
        this.honeyDataSource.updateItem(itemData);
        this.honeyDataSource.updateItem(itemData3);
        return itemData2.getId();
    }

    private final ItemType getItemType(int i6) {
        if (i6 == 0) {
            return ItemType.APP;
        }
        if (i6 != 1) {
            return i6 != 2 ? ItemType.UNDEFINED : ItemType.SHORTCUT;
        }
        return ItemType.WIDGET;
    }

    /* JADX WARN: Code duplicated, block: B:24:0x00a6  */
    /* JADX WARN: Code duplicated, block: B:29:0x00c0  */
    private final boolean isAlreadyExistOnHomescreen(ComponentKey componentKey, UserHandle userHandle, PostPositionFrontHomeData postPositionFrontHomeData, AppItem appItem) {
        boolean z2;
        ItemData honeyData;
        boolean z3;
        boolean z9;
        if (userHandle == null) {
            return false;
        }
        HoneyDataSource honeyDataSource = this.honeyDataSource;
        String type = HoneyType.WORKSPACE.getType();
        DeviceStatusSource.Companion companion = DeviceStatusSource.Companion;
        int id2 = ((ItemGroupData) m.H0(honeyDataSource.getHoneyGroupData(type, companion.getDISPLAY_COVER()))).getId();
        List<ItemGroupData> honeyGroupData = this.honeyDataSource.getHoneyGroupData(HoneyType.PAGE.getType(), companion.getDISPLAY_COVER());
        ArrayList arrayList = new ArrayList();
        Iterator<T> it = honeyGroupData.iterator();
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            Object next = it.next();
            if (((ItemGroupData) next).getContainerId() == id2) {
                arrayList.add(next);
            }
        }
        List<ItemData> allHoneyData = this.honeyDataSource.getAllHoneyData();
        ArrayList<ItemData> arrayList2 = new ArrayList();
        for (Object obj : allHoneyData) {
            ItemData itemData = (ItemData) obj;
            if (!k.d(itemData.getComponent(), componentKey.getComponentName().flattenToShortString())) {
                String component = itemData.getComponent();
                if (!(component != null ? n.h0(component, componentKey.getPackageName() + "/", false) : false)) {
                    z9 = false;
                } else if (itemData.getId() == appItem.getId()) {
                    z9 = false;
                } else {
                    z9 = false;
                }
            } else if (itemData.getId() == appItem.getId() && getItemType(postPositionFrontHomeData.getItemType()) == itemData.getType()) {
                z9 = true;
            } else {
                z9 = false;
            }
            if (z9) {
                arrayList2.add(obj);
            }
        }
        for (ItemData itemData2 : arrayList2) {
            int containerId = itemData2.getContainerId();
            if (itemData2.getContainerType() == ContainerType.FOLDER && (honeyData = this.honeyDataSource.getHoneyData(itemData2.getContainerId())) != null && honeyData.getType() == ItemType.FOLDER) {
                if (arrayList.isEmpty()) {
                    z3 = false;
                    break;
                }
                Iterator it2 = arrayList.iterator();
                while (true) {
                    if (!it2.hasNext()) {
                        z3 = false;
                        break;
                    }
                    if (((ItemGroupData) it2.next()).getId() == honeyData.getContainerId()) {
                        z3 = true;
                        break;
                    }
                }
                if (z3) {
                    LogTagBuildersKt.info(this, componentKey.getPackageName() + " already exist on folder : " + honeyData);
                    return true;
                }
            }
            if (arrayList.isEmpty()) {
                z2 = false;
                break;
            }
            Iterator it3 = arrayList.iterator();
            while (true) {
                if (!it3.hasNext()) {
                    z2 = false;
                    break;
                }
                if (((ItemGroupData) it3.next()).getId() == containerId) {
                    z2 = true;
                    break;
                }
            }
            if (z2) {
                LogTagBuildersKt.info(this, componentKey.getPackageName() + " already exist on homescreen page");
                return true;
            }
            if (containerId == ((ItemGroupData) m.H0(this.honeyDataSource.getHoneyGroupData(HoneyType.HOTSEAT.getType(), DeviceStatusSource.Companion.getDISPLAY_COVER()))).getId()) {
                LogTagBuildersKt.info(this, componentKey.getPackageName() + " already exist on hotseat");
                return true;
            }
        }
        return false;
    }

    private final boolean isSameWithReadyItem(String str, ComponentKey componentKey) {
        if (str == null) {
            return false;
        }
        return k.d(str, componentKey.getComponentName().toString());
    }

    private final int performHomeNewPage(PostPositionFrontHomeData postPositionFrontHomeData, boolean z2) {
        if (!postPositionFrontHomeData.isNewPageNeeded() && !z2) {
            return -1;
        }
        LogTagBuildersKt.info(this, "performHomeNewPage()");
        HoneyDataSource honeyDataSource = this.honeyDataSource;
        String type = HoneyType.WORKSPACE.getType();
        DeviceStatusSource.Companion companion = DeviceStatusSource.Companion;
        int id2 = ((ItemGroupData) m.H0(honeyDataSource.getHoneyGroupData(type, companion.getDISPLAY_COVER()))).getId();
        int size = this.honeyDataSource.getHoneyGroupData(id2, companion.getDISPLAY_COVER()).size();
        int newHoneyGroupId = this.honeyDataSource.getNewHoneyGroupId();
        this.honeyDataSource.insertItemGroup(new ItemGroupData(newHoneyGroupId, HoneyType.PAGE.getType(), id2, null, 0, 0, size, null, null, 0, 0.0f, 0.0f, 0.0f, null, 0, 32696, null));
        return newHoneyGroupId;
    }

    private final void setShortcutInfo(PostPositionFrontHomeData postPositionFrontHomeData, String str, byte[] bArr) {
        postPositionFrontHomeData.setShortcutIcon(bArr);
        postPositionFrontHomeData.setShortcutTitle(str);
        this.postPositionDataSource.update(postPositionFrontHomeData);
    }

    private final void setWidgetSpanXY(PostPositionFrontHomeData postPositionFrontHomeData, int i6, int i10, int i11, int i12, int[] iArr) {
        if (i11 < 1) {
            i11 = 1;
        }
        if (i12 < 1) {
            i12 = 1;
        }
        int i13 = iArr[0];
        if (i11 > i13) {
            i11 = i13;
        }
        int i14 = iArr[1];
        if (i12 > i14) {
            i12 = i14;
        }
        if (i6 + i11 > i13) {
            i11 = i13 - i6;
        }
        if (i10 + i12 > i14) {
            i12 = i14 - i10;
        }
        postPositionFrontHomeData.setSpanX(i11);
        postPositionFrontHomeData.setSpanY(i12);
        this.postPositionDataSource.update(postPositionFrontHomeData);
    }

    public final PostPositionActionResult addHomeItem(ComponentKey componentKey, UserHandle userHandle, PostPositionFrontHomeData postPositionFrontHomeData, AppItem appItem) {
        k.m(componentKey, "componentKey");
        k.m(userHandle, "user");
        k.m(postPositionFrontHomeData, "homeData");
        k.m(appItem, "addedItem");
        if (postPositionFrontHomeData.getResultState()) {
            return new PostPositionActionResult(PostPositionActionType.NO_ACTION, -1);
        }
        checkAndUpdatePositionInfo(postPositionFrontHomeData);
        PostPositionActionResult postPositionActionResultAddItem = addItem(componentKey, userHandle, postPositionFrontHomeData, appItem);
        if (!postPositionFrontHomeData.getResultState()) {
            postPositionFrontHomeData.setResultState(true);
            this.postPositionDataSource.update(postPositionFrontHomeData);
        }
        return postPositionActionResultAddItem;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final byte[] toByteArray(Bitmap bitmap) {
        k.m(bitmap, "bitmap");
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        bitmap.compress(Bitmap.CompressFormat.PNG, 100, byteArrayOutputStream);
        byte[] byteArray = byteArrayOutputStream.toByteArray();
        k.l(byteArray, "outputStream.toByteArray()");
        return byteArray;
    }
}

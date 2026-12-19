package com.honeyspace.sdk.source.entity;

import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class AddLockedAppFromFolderEventData {
    private final BaseItem addItem;
    private final int folderItemId;

    public AddLockedAppFromFolderEventData(BaseItem baseItem, int i6) {
        k.m(baseItem, "addItem");
        this.addItem = baseItem;
        this.folderItemId = i6;
    }

    public static /* synthetic */ AddLockedAppFromFolderEventData copy$default(AddLockedAppFromFolderEventData addLockedAppFromFolderEventData, BaseItem baseItem, int i6, int i10, Object obj) {
        if ((i10 & 1) != 0) {
            baseItem = addLockedAppFromFolderEventData.addItem;
        }
        if ((i10 & 2) != 0) {
            i6 = addLockedAppFromFolderEventData.folderItemId;
        }
        return addLockedAppFromFolderEventData.copy(baseItem, i6);
    }

    public final BaseItem component1() {
        return this.addItem;
    }

    public final int component2() {
        return this.folderItemId;
    }

    public final AddLockedAppFromFolderEventData copy(BaseItem baseItem, int i6) {
        k.m(baseItem, "addItem");
        return new AddLockedAppFromFolderEventData(baseItem, i6);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof AddLockedAppFromFolderEventData)) {
            return false;
        }
        AddLockedAppFromFolderEventData addLockedAppFromFolderEventData = (AddLockedAppFromFolderEventData) obj;
        return k.d(this.addItem, addLockedAppFromFolderEventData.addItem) && this.folderItemId == addLockedAppFromFolderEventData.folderItemId;
    }

    public final BaseItem getAddItem() {
        return this.addItem;
    }

    public final int getFolderItemId() {
        return this.folderItemId;
    }

    public int hashCode() {
        return Integer.hashCode(this.folderItemId) + (this.addItem.hashCode() * 31);
    }

    public String toString() {
        return "AddLockedAppFromFolderEventData(addItem=" + this.addItem + ", folderItemId=" + this.folderItemId + ")";
    }

    public /* synthetic */ AddLockedAppFromFolderEventData(BaseItem baseItem, int i6, int i10, f fVar) {
        this(baseItem, (i10 & 2) != 0 ? -1 : i6);
    }
}

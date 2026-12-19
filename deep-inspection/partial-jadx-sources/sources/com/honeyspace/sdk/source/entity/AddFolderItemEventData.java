package com.honeyspace.sdk.source.entity;

import com.samsung.android.gtscell.data.FieldName;
import gi.k;
import i4.e;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class AddFolderItemEventData {
    private final int folderId;
    private final FolderItem folderItem;
    private final List<ComponentKey> items;

    public AddFolderItemEventData(List<ComponentKey> list, int i6, FolderItem folderItem) {
        k.m(list, FieldName.ITEMS);
        k.m(folderItem, "folderItem");
        this.items = list;
        this.folderId = i6;
        this.folderItem = folderItem;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ AddFolderItemEventData copy$default(AddFolderItemEventData addFolderItemEventData, List list, int i6, FolderItem folderItem, int i10, Object obj) {
        if ((i10 & 1) != 0) {
            list = addFolderItemEventData.items;
        }
        if ((i10 & 2) != 0) {
            i6 = addFolderItemEventData.folderId;
        }
        if ((i10 & 4) != 0) {
            folderItem = addFolderItemEventData.folderItem;
        }
        return addFolderItemEventData.copy(list, i6, folderItem);
    }

    public final List<ComponentKey> component1() {
        return this.items;
    }

    public final int component2() {
        return this.folderId;
    }

    public final FolderItem component3() {
        return this.folderItem;
    }

    public final AddFolderItemEventData copy(List<ComponentKey> list, int i6, FolderItem folderItem) {
        k.m(list, FieldName.ITEMS);
        k.m(folderItem, "folderItem");
        return new AddFolderItemEventData(list, i6, folderItem);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof AddFolderItemEventData)) {
            return false;
        }
        AddFolderItemEventData addFolderItemEventData = (AddFolderItemEventData) obj;
        return k.d(this.items, addFolderItemEventData.items) && this.folderId == addFolderItemEventData.folderId && k.d(this.folderItem, addFolderItemEventData.folderItem);
    }

    public final int getFolderId() {
        return this.folderId;
    }

    public final FolderItem getFolderItem() {
        return this.folderItem;
    }

    public final List<ComponentKey> getItems() {
        return this.items;
    }

    public int hashCode() {
        return this.folderItem.hashCode() + e.e(this.folderId, this.items.hashCode() * 31, 31);
    }

    public String toString() {
        return "AddFolderItemEventData(items=" + this.items + ", folderId=" + this.folderId + ", folderItem=" + this.folderItem + ")";
    }
}

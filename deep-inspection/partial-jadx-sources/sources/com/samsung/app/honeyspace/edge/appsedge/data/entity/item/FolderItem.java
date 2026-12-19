package com.samsung.app.honeyspace.edge.appsedge.data.entity.item;

import com.honeyspace.common.constants.ParserConstants;
import gi.k;
import java.util.ArrayList;
import java.util.List;
import ui.i;

/* JADX INFO: loaded from: classes2.dex */
public final class FolderItem extends Item {
    private final List<Item> itemList;

    public FolderItem(i iVar) {
        k.m(iVar, "_data");
        this.itemList = new ArrayList();
        setData(i.a(iVar));
    }

    public final void addItem(Item item) {
        k.m(item, ParserConstants.TAG_ITEM);
        this.itemList.add(item);
    }

    public final List<Item> getItemList() {
        return this.itemList;
    }
}

package com.samsung.app.honeyspace.edge.appsedge.data.entity;

import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem;
import com.samsung.app.honeyspace.edge.appsedge.data.entity.item.ComponentItem;
import com.samsung.app.honeyspace.edge.appsedge.data.entity.item.FolderItem;
import com.samsung.app.honeyspace.edge.appsedge.data.entity.item.Item;
import com.samsung.app.honeyspace.edge.appsedge.data.entity.item.PairItem;
import com.samsung.app.honeyspace.edge.appsedge.data.entity.item.RestoreItem;
import gi.k;
import javax.inject.Inject;
import ui.i;

/* JADX INFO: loaded from: classes2.dex */
public final class ItemFactory {
    @Inject
    public ItemFactory() {
    }

    private final Item getComponentItem(i iVar) {
        return new ComponentItem(iVar);
    }

    private final i getComponentItemData(AppItem appItem, int i6) {
        String strFlattenToShortString = appItem.getComponent().getComponentName().flattenToShortString();
        int userId = appItem.getComponent().getUserId();
        k.l(strFlattenToShortString, "flattenToShortString()");
        return new i(0, 0, i6, strFlattenToShortString, userId, (String) null, 0, 0, (String) null, 963);
    }

    private final Item getDualItem(i iVar) {
        return new RestoreItem(iVar);
    }

    private final Item getFolderItem(i iVar) {
        return new FolderItem(iVar);
    }

    private final Item getPairItem(i iVar) {
        return new PairItem(iVar);
    }

    private final i getPairItemData(PairAppsItem pairAppsItem, int i6) {
        return new i(0, 4, i6, (String) null, 0, (String) null, 0, 0, pairAppsItem.getData(), 499);
    }

    public final Item getItem(i iVar) {
        k.m(iVar, "data");
        int i6 = iVar.f24125c;
        if (i6 == 0) {
            return getComponentItem(iVar);
        }
        if (i6 == 2) {
            return getFolderItem(iVar);
        }
        if (i6 != 3) {
            return i6 != 4 ? getComponentItem(iVar) : getPairItem(iVar);
        }
        return getDualItem(iVar);
    }

    public final i getItemData(AppsEdgeItem appsEdgeItem) {
        k.m(appsEdgeItem, "edgeItem");
        if (appsEdgeItem.getItem() instanceof AppItem) {
            IconItem item = appsEdgeItem.getItem();
            k.k(item, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
            return getComponentItemData((AppItem) item, appsEdgeItem.getPosition());
        }
        if (!(appsEdgeItem.getItem() instanceof PairAppsItem)) {
            return null;
        }
        IconItem item2 = appsEdgeItem.getItem();
        k.k(item2, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.PairAppsItem");
        return getPairItemData((PairAppsItem) item2, appsEdgeItem.getPosition());
    }
}

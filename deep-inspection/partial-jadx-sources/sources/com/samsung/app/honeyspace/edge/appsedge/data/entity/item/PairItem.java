package com.samsung.app.honeyspace.edge.appsedge.data.entity.item;

import gi.k;
import ui.i;

/* JADX INFO: loaded from: classes2.dex */
public final class PairItem extends Item {
    public PairItem(i iVar) {
        String str;
        k.m(iVar, "_data");
        setData(i.a(iVar));
        String str2 = getData().f24132j;
        if (str2 == null || str2.length() == 0) {
            str = "";
        } else {
            str = getData().f24132j;
            k.j(str);
        }
        setKey(str);
    }

    @Override // com.samsung.app.honeyspace.edge.appsedge.data.entity.item.Item
    public boolean equals(Object obj) {
        return obj instanceof PairItem ? k.d(((PairItem) obj).getKey(), getKey()) : super.equals(obj);
    }

    public String toString() {
        return getKey();
    }
}

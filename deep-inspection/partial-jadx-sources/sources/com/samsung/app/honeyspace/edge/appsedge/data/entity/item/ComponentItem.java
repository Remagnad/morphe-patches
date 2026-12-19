package com.samsung.app.honeyspace.edge.appsedge.data.entity.item;

import android.os.UserHandle;
import com.honeyspace.sdk.source.entity.ComponentKey;
import gi.k;
import ui.i;

/* JADX INFO: loaded from: classes2.dex */
public final class ComponentItem extends Item {
    public ComponentItem(i iVar) {
        k.m(iVar, "_data");
        setData(i.a(iVar));
        if (getData().c() == -1) {
            getData().e(UserHandle.semGetMyUserId());
        }
        String strB = getData().b();
        UserHandle userHandleSemOf = UserHandle.semOf(getData().c());
        k.l(userHandleSemOf, "semOf(data.userId)");
        setComponentKey(new ComponentKey(strB, userHandleSemOf));
        setKey(getComponentKey().toString());
    }

    @Override // com.samsung.app.honeyspace.edge.appsedge.data.entity.item.Item
    public boolean equals(Object obj) {
        return obj instanceof ComponentItem ? k.d(((ComponentItem) obj).getKey(), getKey()) : super.equals(obj);
    }

    public String toString() {
        return getKey();
    }
}

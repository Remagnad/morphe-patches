package com.samsung.app.honeyspace.edge.appsedge.data.entity.item;

import android.os.UserHandle;
import com.honeyspace.sdk.source.entity.ComponentKey;
import gi.k;
import ui.i;

/* JADX INFO: loaded from: classes2.dex */
public final class RestoreItem extends Item {
    public RestoreItem(i iVar) {
        k.m(iVar, "_data");
        setData(i.a(iVar));
        if (getData().c() == -1) {
            getData().e(UserHandle.semGetMyUserId());
        }
        String strB = getData().b();
        UserHandle userHandleSemOf = UserHandle.semOf(getData().c());
        k.l(userHandleSemOf, "semOf(data.userId)");
        setComponentKey(new ComponentKey(strB, userHandleSemOf));
    }
}

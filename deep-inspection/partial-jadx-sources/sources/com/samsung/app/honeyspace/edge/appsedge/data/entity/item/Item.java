package com.samsung.app.honeyspace.edge.appsedge.data.entity.item;

import com.honeyspace.sdk.source.entity.ComponentKey;
import gi.k;
import ui.i;

/* JADX INFO: loaded from: classes2.dex */
public abstract class Item {
    public ComponentKey componentKey;
    public i data;
    public String key;

    public boolean equals(Object obj) {
        if (obj == null) {
            return false;
        }
        return obj instanceof Item ? k.d(getData(), ((Item) obj).getData()) : super.equals(obj);
    }

    public final ComponentKey getComponentKey() {
        ComponentKey componentKey = this.componentKey;
        if (componentKey != null) {
            return componentKey;
        }
        k.Z("componentKey");
        throw null;
    }

    public final i getData() {
        i iVar = this.data;
        if (iVar != null) {
            return iVar;
        }
        k.Z("data");
        throw null;
    }

    public final String getKey() {
        String str = this.key;
        if (str != null) {
            return str;
        }
        k.Z("key");
        throw null;
    }

    public int hashCode() {
        return getData().hashCode();
    }

    public final void setComponentKey(ComponentKey componentKey) {
        k.m(componentKey, "<set-?>");
        this.componentKey = componentKey;
    }

    public final void setData(i iVar) {
        k.m(iVar, "<set-?>");
        this.data = iVar;
    }

    public final void setKey(String str) {
        k.m(str, "<set-?>");
        this.key = str;
    }
}

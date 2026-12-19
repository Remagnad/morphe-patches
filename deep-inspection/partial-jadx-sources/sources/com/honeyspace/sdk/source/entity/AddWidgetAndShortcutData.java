package com.honeyspace.sdk.source.entity;

import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class AddWidgetAndShortcutData {
    private final int stackedWidgetId;
    private final BaseItem widgetItem;

    public AddWidgetAndShortcutData(BaseItem baseItem, int i6) {
        k.m(baseItem, "widgetItem");
        this.widgetItem = baseItem;
        this.stackedWidgetId = i6;
    }

    public static /* synthetic */ AddWidgetAndShortcutData copy$default(AddWidgetAndShortcutData addWidgetAndShortcutData, BaseItem baseItem, int i6, int i10, Object obj) {
        if ((i10 & 1) != 0) {
            baseItem = addWidgetAndShortcutData.widgetItem;
        }
        if ((i10 & 2) != 0) {
            i6 = addWidgetAndShortcutData.stackedWidgetId;
        }
        return addWidgetAndShortcutData.copy(baseItem, i6);
    }

    public final BaseItem component1() {
        return this.widgetItem;
    }

    public final int component2() {
        return this.stackedWidgetId;
    }

    public final AddWidgetAndShortcutData copy(BaseItem baseItem, int i6) {
        k.m(baseItem, "widgetItem");
        return new AddWidgetAndShortcutData(baseItem, i6);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof AddWidgetAndShortcutData)) {
            return false;
        }
        AddWidgetAndShortcutData addWidgetAndShortcutData = (AddWidgetAndShortcutData) obj;
        return k.d(this.widgetItem, addWidgetAndShortcutData.widgetItem) && this.stackedWidgetId == addWidgetAndShortcutData.stackedWidgetId;
    }

    public final int getStackedWidgetId() {
        return this.stackedWidgetId;
    }

    public final BaseItem getWidgetItem() {
        return this.widgetItem;
    }

    public int hashCode() {
        return Integer.hashCode(this.stackedWidgetId) + (this.widgetItem.hashCode() * 31);
    }

    public String toString() {
        return "AddWidgetAndShortcutData(widgetItem=" + this.widgetItem + ", stackedWidgetId=" + this.stackedWidgetId + ")";
    }

    public /* synthetic */ AddWidgetAndShortcutData(BaseItem baseItem, int i6, int i10, f fVar) {
        this(baseItem, (i10 & 2) != 0 ? -1 : i6);
    }
}

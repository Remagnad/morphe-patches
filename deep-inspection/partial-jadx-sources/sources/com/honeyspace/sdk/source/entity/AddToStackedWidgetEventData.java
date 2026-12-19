package com.honeyspace.sdk.source.entity;

import android.view.View;
import com.honeyspace.sdk.HoneyState;
import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class AddToStackedWidgetEventData {
    private final int fromContainerId;
    private final HoneyState fromState;

    /* JADX INFO: renamed from: id, reason: collision with root package name */
    private final int f6261id;
    private final boolean shouldOpenEdit;
    private final View view;
    private final WidgetItem widgetItem;

    public AddToStackedWidgetEventData(int i6, View view, WidgetItem widgetItem, boolean z2, HoneyState honeyState, int i10) {
        k.m(widgetItem, "widgetItem");
        this.f6261id = i6;
        this.view = view;
        this.widgetItem = widgetItem;
        this.shouldOpenEdit = z2;
        this.fromState = honeyState;
        this.fromContainerId = i10;
    }

    public static /* synthetic */ AddToStackedWidgetEventData copy$default(AddToStackedWidgetEventData addToStackedWidgetEventData, int i6, View view, WidgetItem widgetItem, boolean z2, HoneyState honeyState, int i10, int i11, Object obj) {
        if ((i11 & 1) != 0) {
            i6 = addToStackedWidgetEventData.f6261id;
        }
        if ((i11 & 2) != 0) {
            view = addToStackedWidgetEventData.view;
        }
        View view2 = view;
        if ((i11 & 4) != 0) {
            widgetItem = addToStackedWidgetEventData.widgetItem;
        }
        WidgetItem widgetItem2 = widgetItem;
        if ((i11 & 8) != 0) {
            z2 = addToStackedWidgetEventData.shouldOpenEdit;
        }
        boolean z3 = z2;
        if ((i11 & 16) != 0) {
            honeyState = addToStackedWidgetEventData.fromState;
        }
        HoneyState honeyState2 = honeyState;
        if ((i11 & 32) != 0) {
            i10 = addToStackedWidgetEventData.fromContainerId;
        }
        return addToStackedWidgetEventData.copy(i6, view2, widgetItem2, z3, honeyState2, i10);
    }

    public final int component1() {
        return this.f6261id;
    }

    public final View component2() {
        return this.view;
    }

    public final WidgetItem component3() {
        return this.widgetItem;
    }

    public final boolean component4() {
        return this.shouldOpenEdit;
    }

    public final HoneyState component5() {
        return this.fromState;
    }

    public final int component6() {
        return this.fromContainerId;
    }

    public final AddToStackedWidgetEventData copy(int i6, View view, WidgetItem widgetItem, boolean z2, HoneyState honeyState, int i10) {
        k.m(widgetItem, "widgetItem");
        return new AddToStackedWidgetEventData(i6, view, widgetItem, z2, honeyState, i10);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof AddToStackedWidgetEventData)) {
            return false;
        }
        AddToStackedWidgetEventData addToStackedWidgetEventData = (AddToStackedWidgetEventData) obj;
        return this.f6261id == addToStackedWidgetEventData.f6261id && k.d(this.view, addToStackedWidgetEventData.view) && k.d(this.widgetItem, addToStackedWidgetEventData.widgetItem) && this.shouldOpenEdit == addToStackedWidgetEventData.shouldOpenEdit && k.d(this.fromState, addToStackedWidgetEventData.fromState) && this.fromContainerId == addToStackedWidgetEventData.fromContainerId;
    }

    public final int getFromContainerId() {
        return this.fromContainerId;
    }

    public final HoneyState getFromState() {
        return this.fromState;
    }

    public final int getId() {
        return this.f6261id;
    }

    public final boolean getShouldOpenEdit() {
        return this.shouldOpenEdit;
    }

    public final View getView() {
        return this.view;
    }

    public final WidgetItem getWidgetItem() {
        return this.widgetItem;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v6, types: [int] */
    /* JADX WARN: Type inference failed for: r0v8 */
    /* JADX WARN: Type inference failed for: r0v9 */
    /* JADX WARN: Type inference failed for: r1v7, types: [int] */
    public int hashCode() {
        int iHashCode = Integer.hashCode(this.f6261id) * 31;
        View view = this.view;
        int iHashCode2 = (this.widgetItem.hashCode() + ((iHashCode + (view == null ? 0 : view.hashCode())) * 31)) * 31;
        boolean z2 = this.shouldOpenEdit;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        int i6 = (iHashCode2 + r10) * 31;
        HoneyState honeyState = this.fromState;
        return Integer.hashCode(this.fromContainerId) + ((i6 + (honeyState != null ? honeyState.hashCode() : 0)) * 31);
    }

    public String toString() {
        return "AddToStackedWidgetEventData(id=" + this.f6261id + ", view=" + this.view + ", widgetItem=" + this.widgetItem + ", shouldOpenEdit=" + this.shouldOpenEdit + ", fromState=" + this.fromState + ", fromContainerId=" + this.fromContainerId + ")";
    }

    public /* synthetic */ AddToStackedWidgetEventData(int i6, View view, WidgetItem widgetItem, boolean z2, HoneyState honeyState, int i10, int i11, f fVar) {
        this(i6, view, widgetItem, z2, (i11 & 16) != 0 ? null : honeyState, (i11 & 32) != 0 ? -1 : i10);
    }
}

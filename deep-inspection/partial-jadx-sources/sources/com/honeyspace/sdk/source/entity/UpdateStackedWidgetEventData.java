package com.honeyspace.sdk.source.entity;

import androidx.appcompat.widget.b3;

/* JADX INFO: loaded from: classes.dex */
public final class UpdateStackedWidgetEventData {

    /* JADX INFO: renamed from: id, reason: collision with root package name */
    private final int f6272id;

    public UpdateStackedWidgetEventData(int i6) {
        this.f6272id = i6;
    }

    public static /* synthetic */ UpdateStackedWidgetEventData copy$default(UpdateStackedWidgetEventData updateStackedWidgetEventData, int i6, int i10, Object obj) {
        if ((i10 & 1) != 0) {
            i6 = updateStackedWidgetEventData.f6272id;
        }
        return updateStackedWidgetEventData.copy(i6);
    }

    public final int component1() {
        return this.f6272id;
    }

    public final UpdateStackedWidgetEventData copy(int i6) {
        return new UpdateStackedWidgetEventData(i6);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        return (obj instanceof UpdateStackedWidgetEventData) && this.f6272id == ((UpdateStackedWidgetEventData) obj).f6272id;
    }

    public final int getId() {
        return this.f6272id;
    }

    public int hashCode() {
        return Integer.hashCode(this.f6272id);
    }

    public String toString() {
        return b3.d("UpdateStackedWidgetEventData(id=", this.f6272id, ")");
    }
}

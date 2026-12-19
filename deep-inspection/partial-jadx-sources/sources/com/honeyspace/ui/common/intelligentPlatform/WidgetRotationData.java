package com.honeyspace.ui.common.intelligentPlatform;

import android.content.ComponentName;
import android.support.v4.media.e;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class WidgetRotationData {
    private final ComponentName componentName;
    private final long duration;
    private final int stackedWidgetId;
    private final long time;
    private final boolean visibility;

    public WidgetRotationData(int i6, ComponentName componentName, boolean z2, long j10, long j11) {
        this.stackedWidgetId = i6;
        this.componentName = componentName;
        this.visibility = z2;
        this.duration = j10;
        this.time = j11;
    }

    public static /* synthetic */ WidgetRotationData copy$default(WidgetRotationData widgetRotationData, int i6, ComponentName componentName, boolean z2, long j10, long j11, int i10, Object obj) {
        if ((i10 & 1) != 0) {
            i6 = widgetRotationData.stackedWidgetId;
        }
        if ((i10 & 2) != 0) {
            componentName = widgetRotationData.componentName;
        }
        ComponentName componentName2 = componentName;
        if ((i10 & 4) != 0) {
            z2 = widgetRotationData.visibility;
        }
        boolean z3 = z2;
        if ((i10 & 8) != 0) {
            j10 = widgetRotationData.duration;
        }
        long j12 = j10;
        if ((i10 & 16) != 0) {
            j11 = widgetRotationData.time;
        }
        return widgetRotationData.copy(i6, componentName2, z3, j12, j11);
    }

    public final int component1() {
        return this.stackedWidgetId;
    }

    public final ComponentName component2() {
        return this.componentName;
    }

    public final boolean component3() {
        return this.visibility;
    }

    public final long component4() {
        return this.duration;
    }

    public final long component5() {
        return this.time;
    }

    public final WidgetRotationData copy(int i6, ComponentName componentName, boolean z2, long j10, long j11) {
        return new WidgetRotationData(i6, componentName, z2, j10, j11);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof WidgetRotationData)) {
            return false;
        }
        WidgetRotationData widgetRotationData = (WidgetRotationData) obj;
        return this.stackedWidgetId == widgetRotationData.stackedWidgetId && k.d(this.componentName, widgetRotationData.componentName) && this.visibility == widgetRotationData.visibility && this.duration == widgetRotationData.duration && this.time == widgetRotationData.time;
    }

    public final ComponentName getComponentName() {
        return this.componentName;
    }

    public final long getDuration() {
        return this.duration;
    }

    public final int getStackedWidgetId() {
        return this.stackedWidgetId;
    }

    public final long getTime() {
        return this.time;
    }

    public final boolean getVisibility() {
        return this.visibility;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v5, types: [int] */
    /* JADX WARN: Type inference failed for: r1v4, types: [int] */
    /* JADX WARN: Type inference failed for: r1v7 */
    /* JADX WARN: Type inference failed for: r1v9 */
    public int hashCode() {
        int iHashCode = Integer.hashCode(this.stackedWidgetId) * 31;
        ComponentName componentName = this.componentName;
        int iHashCode2 = (iHashCode + (componentName == null ? 0 : componentName.hashCode())) * 31;
        boolean z2 = this.visibility;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        return Long.hashCode(this.time) + e.h(this.duration, (iHashCode2 + r10) * 31, 31);
    }

    public String toString() {
        return "WidgetRotationData(stackedWidgetId=" + this.stackedWidgetId + ", componentName=" + this.componentName + ", visibility=" + this.visibility + ", duration=" + this.duration + ", time=" + this.time + ")";
    }
}

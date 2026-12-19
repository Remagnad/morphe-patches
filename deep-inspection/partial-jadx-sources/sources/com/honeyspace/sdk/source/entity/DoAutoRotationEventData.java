package com.honeyspace.sdk.source.entity;

import android.content.ComponentName;
import android.support.v4.media.e;
import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class DoAutoRotationEventData {
    private final ComponentName componentName;
    private final long duration;

    /* JADX INFO: renamed from: id, reason: collision with root package name */
    private final int f6264id;
    private final boolean isVisible;

    public DoAutoRotationEventData() {
        this(0, null, 0L, false, 15, null);
    }

    public static /* synthetic */ DoAutoRotationEventData copy$default(DoAutoRotationEventData doAutoRotationEventData, int i6, ComponentName componentName, long j10, boolean z2, int i10, Object obj) {
        if ((i10 & 1) != 0) {
            i6 = doAutoRotationEventData.f6264id;
        }
        if ((i10 & 2) != 0) {
            componentName = doAutoRotationEventData.componentName;
        }
        ComponentName componentName2 = componentName;
        if ((i10 & 4) != 0) {
            j10 = doAutoRotationEventData.duration;
        }
        long j11 = j10;
        if ((i10 & 8) != 0) {
            z2 = doAutoRotationEventData.isVisible;
        }
        return doAutoRotationEventData.copy(i6, componentName2, j11, z2);
    }

    public final int component1() {
        return this.f6264id;
    }

    public final ComponentName component2() {
        return this.componentName;
    }

    public final long component3() {
        return this.duration;
    }

    public final boolean component4() {
        return this.isVisible;
    }

    public final DoAutoRotationEventData copy(int i6, ComponentName componentName, long j10, boolean z2) {
        return new DoAutoRotationEventData(i6, componentName, j10, z2);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof DoAutoRotationEventData)) {
            return false;
        }
        DoAutoRotationEventData doAutoRotationEventData = (DoAutoRotationEventData) obj;
        return this.f6264id == doAutoRotationEventData.f6264id && k.d(this.componentName, doAutoRotationEventData.componentName) && this.duration == doAutoRotationEventData.duration && this.isVisible == doAutoRotationEventData.isVisible;
    }

    public final ComponentName getComponentName() {
        return this.componentName;
    }

    public final long getDuration() {
        return this.duration;
    }

    public final int getId() {
        return this.f6264id;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v6, types: [int] */
    /* JADX WARN: Type inference failed for: r4v2, types: [int] */
    /* JADX WARN: Type inference failed for: r4v3 */
    /* JADX WARN: Type inference failed for: r4v4 */
    public int hashCode() {
        int iHashCode = Integer.hashCode(this.f6264id) * 31;
        ComponentName componentName = this.componentName;
        int iH = e.h(this.duration, (iHashCode + (componentName == null ? 0 : componentName.hashCode())) * 31, 31);
        boolean z2 = this.isVisible;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        return iH + r10;
    }

    public final boolean isVisible() {
        return this.isVisible;
    }

    public String toString() {
        return "DoAutoRotationEventData(id=" + this.f6264id + ", componentName=" + this.componentName + ", duration=" + this.duration + ", isVisible=" + this.isVisible + ")";
    }

    public DoAutoRotationEventData(int i6, ComponentName componentName, long j10, boolean z2) {
        this.f6264id = i6;
        this.componentName = componentName;
        this.duration = j10;
        this.isVisible = z2;
    }

    public /* synthetic */ DoAutoRotationEventData(int i6, ComponentName componentName, long j10, boolean z2, int i10, f fVar) {
        this((i10 & 1) != 0 ? -1 : i6, (i10 & 2) != 0 ? null : componentName, (i10 & 4) != 0 ? 0L : j10, (i10 & 8) != 0 ? false : z2);
    }
}

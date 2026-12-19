package com.honeyspace.sdk.source.entity;

import android.support.v4.media.e;

/* JADX INFO: loaded from: classes.dex */
public final class CenterMostTask extends TaskViewEvent {
    private final int appearance;
    private final int key;

    public CenterMostTask(int i6, int i10) {
        super(null);
        this.key = i6;
        this.appearance = i10;
    }

    public static /* synthetic */ CenterMostTask copy$default(CenterMostTask centerMostTask, int i6, int i10, int i11, Object obj) {
        if ((i11 & 1) != 0) {
            i6 = centerMostTask.key;
        }
        if ((i11 & 2) != 0) {
            i10 = centerMostTask.appearance;
        }
        return centerMostTask.copy(i6, i10);
    }

    public final int component1() {
        return this.key;
    }

    public final int component2() {
        return this.appearance;
    }

    public final CenterMostTask copy(int i6, int i10) {
        return new CenterMostTask(i6, i10);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof CenterMostTask)) {
            return false;
        }
        CenterMostTask centerMostTask = (CenterMostTask) obj;
        return this.key == centerMostTask.key && this.appearance == centerMostTask.appearance;
    }

    public final int getAppearance() {
        return this.appearance;
    }

    public final int getKey() {
        return this.key;
    }

    public int hashCode() {
        return Integer.hashCode(this.appearance) + (Integer.hashCode(this.key) * 31);
    }

    public String toString() {
        return e.n("CenterMostTask(key=", this.key, ", appearance=", this.appearance, ")");
    }
}

package com.honeyspace.sdk.source.entity;

import i4.e;

/* JADX INFO: loaded from: classes.dex */
public final class GestureMoveHintData {
    private final int distanceX;
    private final int distanceY;
    private final long duration;

    /* JADX INFO: renamed from: id, reason: collision with root package name */
    private final int f6268id;

    public GestureMoveHintData(int i6, int i10, int i11, long j10) {
        this.f6268id = i6;
        this.distanceX = i10;
        this.distanceY = i11;
        this.duration = j10;
    }

    public static /* synthetic */ GestureMoveHintData copy$default(GestureMoveHintData gestureMoveHintData, int i6, int i10, int i11, long j10, int i12, Object obj) {
        if ((i12 & 1) != 0) {
            i6 = gestureMoveHintData.f6268id;
        }
        if ((i12 & 2) != 0) {
            i10 = gestureMoveHintData.distanceX;
        }
        int i13 = i10;
        if ((i12 & 4) != 0) {
            i11 = gestureMoveHintData.distanceY;
        }
        int i14 = i11;
        if ((i12 & 8) != 0) {
            j10 = gestureMoveHintData.duration;
        }
        return gestureMoveHintData.copy(i6, i13, i14, j10);
    }

    public final int component1() {
        return this.f6268id;
    }

    public final int component2() {
        return this.distanceX;
    }

    public final int component3() {
        return this.distanceY;
    }

    public final long component4() {
        return this.duration;
    }

    public final GestureMoveHintData copy(int i6, int i10, int i11, long j10) {
        return new GestureMoveHintData(i6, i10, i11, j10);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof GestureMoveHintData)) {
            return false;
        }
        GestureMoveHintData gestureMoveHintData = (GestureMoveHintData) obj;
        return this.f6268id == gestureMoveHintData.f6268id && this.distanceX == gestureMoveHintData.distanceX && this.distanceY == gestureMoveHintData.distanceY && this.duration == gestureMoveHintData.duration;
    }

    public final int getDistanceX() {
        return this.distanceX;
    }

    public final int getDistanceY() {
        return this.distanceY;
    }

    public final long getDuration() {
        return this.duration;
    }

    public final int getId() {
        return this.f6268id;
    }

    public int hashCode() {
        return Long.hashCode(this.duration) + e.e(this.distanceY, e.e(this.distanceX, Integer.hashCode(this.f6268id) * 31, 31), 31);
    }

    public String toString() {
        int i6 = this.f6268id;
        int i10 = this.distanceX;
        int i11 = this.distanceY;
        long j10 = this.duration;
        StringBuilder sbS = android.support.v4.media.e.s("GestureMoveHintData(id=", i6, ", distanceX=", i10, ", distanceY=");
        sbS.append(i11);
        sbS.append(", duration=");
        sbS.append(j10);
        sbS.append(")");
        return sbS.toString();
    }
}

package com.honeyspace.gesture.entity;

import android.graphics.Point;
import android.view.DisplayCutout;
import gi.k;
import i4.e;

/* JADX INFO: loaded from: classes.dex */
public final class DisplayInfo {
    private final DisplayCutout displayCutout;
    private final int displayId;
    private final Point displaySize;
    private final boolean isNavCanMove;
    private final boolean isTablet;
    private final int rotation;

    public DisplayInfo(int i6, int i10, Point point, DisplayCutout displayCutout, boolean z2, boolean z3) {
        k.m(point, "displaySize");
        this.rotation = i6;
        this.displayId = i10;
        this.displaySize = point;
        this.displayCutout = displayCutout;
        this.isNavCanMove = z2;
        this.isTablet = z3;
    }

    public static /* synthetic */ DisplayInfo copy$default(DisplayInfo displayInfo, int i6, int i10, Point point, DisplayCutout displayCutout, boolean z2, boolean z3, int i11, Object obj) {
        if ((i11 & 1) != 0) {
            i6 = displayInfo.rotation;
        }
        if ((i11 & 2) != 0) {
            i10 = displayInfo.displayId;
        }
        int i12 = i10;
        if ((i11 & 4) != 0) {
            point = displayInfo.displaySize;
        }
        Point point2 = point;
        if ((i11 & 8) != 0) {
            displayCutout = displayInfo.displayCutout;
        }
        DisplayCutout displayCutout2 = displayCutout;
        if ((i11 & 16) != 0) {
            z2 = displayInfo.isNavCanMove;
        }
        boolean z9 = z2;
        if ((i11 & 32) != 0) {
            z3 = displayInfo.isTablet;
        }
        return displayInfo.copy(i6, i12, point2, displayCutout2, z9, z3);
    }

    public final int component1() {
        return this.rotation;
    }

    public final int component2() {
        return this.displayId;
    }

    public final Point component3() {
        return this.displaySize;
    }

    public final DisplayCutout component4() {
        return this.displayCutout;
    }

    public final boolean component5() {
        return this.isNavCanMove;
    }

    public final boolean component6() {
        return this.isTablet;
    }

    public final DisplayInfo copy(int i6, int i10, Point point, DisplayCutout displayCutout, boolean z2, boolean z3) {
        k.m(point, "displaySize");
        return new DisplayInfo(i6, i10, point, displayCutout, z2, z3);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof DisplayInfo)) {
            return false;
        }
        DisplayInfo displayInfo = (DisplayInfo) obj;
        return this.rotation == displayInfo.rotation && this.displayId == displayInfo.displayId && k.d(this.displaySize, displayInfo.displaySize) && k.d(this.displayCutout, displayInfo.displayCutout) && this.isNavCanMove == displayInfo.isNavCanMove && this.isTablet == displayInfo.isTablet;
    }

    public final DisplayCutout getDisplayCutout() {
        return this.displayCutout;
    }

    public final int getDisplayId() {
        return this.displayId;
    }

    public final Point getDisplaySize() {
        return this.displaySize;
    }

    public final int getRotation() {
        return this.rotation;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v11 */
    /* JADX WARN: Type inference failed for: r0v8, types: [int] */
    /* JADX WARN: Type inference failed for: r0v9 */
    /* JADX WARN: Type inference failed for: r1v7, types: [int] */
    /* JADX WARN: Type inference failed for: r1v9, types: [int] */
    /* JADX WARN: Type inference failed for: r2v1 */
    /* JADX WARN: Type inference failed for: r2v2, types: [int] */
    /* JADX WARN: Type inference failed for: r2v3 */
    public int hashCode() {
        int iHashCode = (this.displaySize.hashCode() + e.e(this.displayId, Integer.hashCode(this.rotation) * 31, 31)) * 31;
        DisplayCutout displayCutout = this.displayCutout;
        int iHashCode2 = (iHashCode + (displayCutout == null ? 0 : displayCutout.hashCode())) * 31;
        boolean z2 = this.isNavCanMove;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        int i6 = (iHashCode2 + r10) * 31;
        boolean z3 = this.isTablet;
        return i6 + (z3 ? 1 : z3);
    }

    public final boolean isNavCanMove() {
        return this.isNavCanMove;
    }

    public final boolean isTablet() {
        return this.isTablet;
    }

    public String toString() {
        int i6 = this.rotation;
        int i10 = this.displayId;
        Point point = this.displaySize;
        DisplayCutout displayCutout = this.displayCutout;
        boolean z2 = this.isNavCanMove;
        boolean z3 = this.isTablet;
        StringBuilder sbS = android.support.v4.media.e.s("DisplayInfo(rotation=", i6, ", displayId=", i10, ", displaySize=");
        sbS.append(point);
        sbS.append(", displayCutout=");
        sbS.append(displayCutout);
        sbS.append(", isNavCanMove=");
        sbS.append(z2);
        sbS.append(", isTablet=");
        sbS.append(z3);
        sbS.append(")");
        return sbS.toString();
    }
}

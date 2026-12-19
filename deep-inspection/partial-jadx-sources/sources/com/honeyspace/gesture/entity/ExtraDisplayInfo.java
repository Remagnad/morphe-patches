package com.honeyspace.gesture.entity;

import android.graphics.Point;
import android.view.DisplayCutout;
import com.honeyspace.ui.common.parser.a;
import gi.k;
import i4.e;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class ExtraDisplayInfo {
    public static final Companion Companion = new Companion(null);
    public static final int EXTRA_DISPLAY_ID = 1;
    private final DisplayCutout displayCutout;
    private final int displayId;
    private final Point displaySize;
    private final int foldState;
    private final int rotation;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    public ExtraDisplayInfo(int i6, int i10, Point point, DisplayCutout displayCutout, int i11) {
        k.m(point, "displaySize");
        this.rotation = i6;
        this.displayId = i10;
        this.displaySize = point;
        this.displayCutout = displayCutout;
        this.foldState = i11;
    }

    public static /* synthetic */ ExtraDisplayInfo copy$default(ExtraDisplayInfo extraDisplayInfo, int i6, int i10, Point point, DisplayCutout displayCutout, int i11, int i12, Object obj) {
        if ((i12 & 1) != 0) {
            i6 = extraDisplayInfo.rotation;
        }
        if ((i12 & 2) != 0) {
            i10 = extraDisplayInfo.displayId;
        }
        int i13 = i10;
        if ((i12 & 4) != 0) {
            point = extraDisplayInfo.displaySize;
        }
        Point point2 = point;
        if ((i12 & 8) != 0) {
            displayCutout = extraDisplayInfo.displayCutout;
        }
        DisplayCutout displayCutout2 = displayCutout;
        if ((i12 & 16) != 0) {
            i11 = extraDisplayInfo.foldState;
        }
        return extraDisplayInfo.copy(i6, i13, point2, displayCutout2, i11);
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

    public final int component5() {
        return this.foldState;
    }

    public final ExtraDisplayInfo copy(int i6, int i10, Point point, DisplayCutout displayCutout, int i11) {
        k.m(point, "displaySize");
        return new ExtraDisplayInfo(i6, i10, point, displayCutout, i11);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof ExtraDisplayInfo)) {
            return false;
        }
        ExtraDisplayInfo extraDisplayInfo = (ExtraDisplayInfo) obj;
        return this.rotation == extraDisplayInfo.rotation && this.displayId == extraDisplayInfo.displayId && k.d(this.displaySize, extraDisplayInfo.displaySize) && k.d(this.displayCutout, extraDisplayInfo.displayCutout) && this.foldState == extraDisplayInfo.foldState;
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

    public final int getFoldState() {
        return this.foldState;
    }

    public final int getRotation() {
        return this.rotation;
    }

    public int hashCode() {
        int iHashCode = (this.displaySize.hashCode() + e.e(this.displayId, Integer.hashCode(this.rotation) * 31, 31)) * 31;
        DisplayCutout displayCutout = this.displayCutout;
        return Integer.hashCode(this.foldState) + ((iHashCode + (displayCutout == null ? 0 : displayCutout.hashCode())) * 31);
    }

    public String toString() {
        int i6 = this.rotation;
        int i10 = this.displayId;
        Point point = this.displaySize;
        DisplayCutout displayCutout = this.displayCutout;
        int i11 = this.foldState;
        StringBuilder sbS = android.support.v4.media.e.s("ExtraDisplayInfo(rotation=", i6, ", displayId=", i10, ", displaySize=");
        sbS.append(point);
        sbS.append(", displayCutout=");
        sbS.append(displayCutout);
        sbS.append(", foldState=");
        return a.l(sbS, i11, ")");
    }
}

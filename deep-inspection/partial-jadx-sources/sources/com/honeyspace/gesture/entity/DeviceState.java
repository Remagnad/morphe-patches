package com.honeyspace.gesture.entity;

import android.graphics.Point;
import android.view.DisplayCutout;
import com.honeyspace.sdk.NaviMode;
import gi.k;
import i4.e;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class DeviceState {
    public static final Companion Companion = new Companion(null);
    private static final DeviceState DEFAULT = new DeviceState(NaviMode.THREE_BUTTON, -1, true, false, -1, -1, new Point(0, 0), null, false, false, new ExtraDisplayInfo(-1, -1, new Point(0, 0), null, -1), false);
    private DisplayCutout displayCutout;
    private int displayId;
    private Point displaySize;
    private boolean enableOverlayWindow;
    private ExtraDisplayInfo extraDisplayInfo;
    private boolean hint;
    private boolean isNavCanMove;
    private boolean isTablet;
    private NaviMode naviMode;
    private int navigationBarHeight;
    private int rotation;
    private boolean transparentHint;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public final DeviceState getDEFAULT() {
            return DeviceState.DEFAULT;
        }
    }

    public DeviceState(NaviMode naviMode, int i6, boolean z2, boolean z3, int i10, int i11, Point point, DisplayCutout displayCutout, boolean z9, boolean z10, ExtraDisplayInfo extraDisplayInfo, boolean z11) {
        k.m(naviMode, "naviMode");
        k.m(point, "displaySize");
        k.m(extraDisplayInfo, "extraDisplayInfo");
        this.naviMode = naviMode;
        this.navigationBarHeight = i6;
        this.hint = z2;
        this.transparentHint = z3;
        this.rotation = i10;
        this.displayId = i11;
        this.displaySize = point;
        this.displayCutout = displayCutout;
        this.isNavCanMove = z9;
        this.isTablet = z10;
        this.extraDisplayInfo = extraDisplayInfo;
        this.enableOverlayWindow = z11;
    }

    public final NaviMode component1() {
        return this.naviMode;
    }

    public final boolean component10() {
        return this.isTablet;
    }

    public final ExtraDisplayInfo component11() {
        return this.extraDisplayInfo;
    }

    public final boolean component12() {
        return this.enableOverlayWindow;
    }

    public final int component2() {
        return this.navigationBarHeight;
    }

    public final boolean component3() {
        return this.hint;
    }

    public final boolean component4() {
        return this.transparentHint;
    }

    public final int component5() {
        return this.rotation;
    }

    public final int component6() {
        return this.displayId;
    }

    public final Point component7() {
        return this.displaySize;
    }

    public final DisplayCutout component8() {
        return this.displayCutout;
    }

    public final boolean component9() {
        return this.isNavCanMove;
    }

    public final DeviceState copy(NaviMode naviMode, int i6, boolean z2, boolean z3, int i10, int i11, Point point, DisplayCutout displayCutout, boolean z9, boolean z10, ExtraDisplayInfo extraDisplayInfo, boolean z11) {
        k.m(naviMode, "naviMode");
        k.m(point, "displaySize");
        k.m(extraDisplayInfo, "extraDisplayInfo");
        return new DeviceState(naviMode, i6, z2, z3, i10, i11, point, displayCutout, z9, z10, extraDisplayInfo, z11);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof DeviceState)) {
            return false;
        }
        DeviceState deviceState = (DeviceState) obj;
        return this.naviMode == deviceState.naviMode && this.navigationBarHeight == deviceState.navigationBarHeight && this.hint == deviceState.hint && this.transparentHint == deviceState.transparentHint && this.rotation == deviceState.rotation && this.displayId == deviceState.displayId && k.d(this.displaySize, deviceState.displaySize) && k.d(this.displayCutout, deviceState.displayCutout) && this.isNavCanMove == deviceState.isNavCanMove && this.isTablet == deviceState.isTablet && k.d(this.extraDisplayInfo, deviceState.extraDisplayInfo) && this.enableOverlayWindow == deviceState.enableOverlayWindow;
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

    public final boolean getEnableOverlayWindow() {
        return this.enableOverlayWindow;
    }

    public final ExtraDisplayInfo getExtraDisplayInfo() {
        return this.extraDisplayInfo;
    }

    public final boolean getHint() {
        return this.hint;
    }

    public final NaviMode getNaviMode() {
        return this.naviMode;
    }

    public final int getNavigationBarHeight() {
        return this.navigationBarHeight;
    }

    public final int getRotation() {
        return this.rotation;
    }

    public final boolean getTransparentHint() {
        return this.transparentHint;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v14, types: [int] */
    /* JADX WARN: Type inference failed for: r0v16, types: [int] */
    /* JADX WARN: Type inference failed for: r0v21, types: [int] */
    /* JADX WARN: Type inference failed for: r0v22 */
    /* JADX WARN: Type inference failed for: r0v23 */
    /* JADX WARN: Type inference failed for: r0v25 */
    /* JADX WARN: Type inference failed for: r0v26 */
    /* JADX WARN: Type inference failed for: r0v4, types: [int] */
    /* JADX WARN: Type inference failed for: r0v6, types: [int] */
    /* JADX WARN: Type inference failed for: r1v13, types: [int] */
    /* JADX WARN: Type inference failed for: r1v15, types: [int] */
    /* JADX WARN: Type inference failed for: r1v17 */
    /* JADX WARN: Type inference failed for: r1v18 */
    /* JADX WARN: Type inference failed for: r1v19 */
    /* JADX WARN: Type inference failed for: r1v2, types: [int] */
    /* JADX WARN: Type inference failed for: r1v20 */
    /* JADX WARN: Type inference failed for: r1v4, types: [int] */
    /* JADX WARN: Type inference failed for: r2v1 */
    /* JADX WARN: Type inference failed for: r2v2, types: [int] */
    /* JADX WARN: Type inference failed for: r2v3 */
    public int hashCode() {
        int iE = e.e(this.navigationBarHeight, this.naviMode.hashCode() * 31, 31);
        boolean z2 = this.hint;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        int i6 = (iE + r10) * 31;
        boolean z3 = this.transparentHint;
        ?? r11 = z3;
        if (z3) {
            r11 = 1;
        }
        int iHashCode = (this.displaySize.hashCode() + e.e(this.displayId, e.e(this.rotation, (i6 + r11) * 31, 31), 31)) * 31;
        DisplayCutout displayCutout = this.displayCutout;
        int iHashCode2 = (iHashCode + (displayCutout == null ? 0 : displayCutout.hashCode())) * 31;
        boolean z9 = this.isNavCanMove;
        ?? r12 = z9;
        if (z9) {
            r12 = 1;
        }
        int i10 = (iHashCode2 + r12) * 31;
        boolean z10 = this.isTablet;
        ?? r13 = z10;
        if (z10) {
            r13 = 1;
        }
        int iHashCode3 = (this.extraDisplayInfo.hashCode() + ((i10 + r13) * 31)) * 31;
        boolean z11 = this.enableOverlayWindow;
        return iHashCode3 + (z11 ? 1 : z11);
    }

    public final boolean isNavCanMove() {
        return this.isNavCanMove;
    }

    public final boolean isTablet() {
        return this.isTablet;
    }

    public final void setDisplayCutout(DisplayCutout displayCutout) {
        this.displayCutout = displayCutout;
    }

    public final void setDisplayId(int i6) {
        this.displayId = i6;
    }

    public final void setDisplaySize(Point point) {
        k.m(point, "<set-?>");
        this.displaySize = point;
    }

    public final void setEnableOverlayWindow(boolean z2) {
        this.enableOverlayWindow = z2;
    }

    public final void setExtraDisplayInfo(ExtraDisplayInfo extraDisplayInfo) {
        k.m(extraDisplayInfo, "<set-?>");
        this.extraDisplayInfo = extraDisplayInfo;
    }

    public final void setHint(boolean z2) {
        this.hint = z2;
    }

    public final void setNavCanMove(boolean z2) {
        this.isNavCanMove = z2;
    }

    public final void setNaviMode(NaviMode naviMode) {
        k.m(naviMode, "<set-?>");
        this.naviMode = naviMode;
    }

    public final void setNavigationBarHeight(int i6) {
        this.navigationBarHeight = i6;
    }

    public final void setRotation(int i6) {
        this.rotation = i6;
    }

    public final void setTablet(boolean z2) {
        this.isTablet = z2;
    }

    public final void setTransparentHint(boolean z2) {
        this.transparentHint = z2;
    }

    public String toString() {
        NaviMode naviMode = this.naviMode;
        int i6 = this.navigationBarHeight;
        boolean z2 = this.hint;
        boolean z3 = this.transparentHint;
        int i10 = this.rotation;
        int i11 = this.displayId;
        Point point = this.displaySize;
        DisplayCutout displayCutout = this.displayCutout;
        boolean z9 = this.isNavCanMove;
        boolean z10 = this.isTablet;
        ExtraDisplayInfo extraDisplayInfo = this.extraDisplayInfo;
        boolean z11 = this.enableOverlayWindow;
        StringBuilder sb2 = new StringBuilder("DeviceState(naviMode=");
        sb2.append(naviMode);
        sb2.append(", navigationBarHeight=");
        sb2.append(i6);
        sb2.append(", hint=");
        e.v(sb2, z2, ", transparentHint=", z3, ", rotation=");
        e.u(sb2, i10, ", displayId=", i11, ", displaySize=");
        sb2.append(point);
        sb2.append(", displayCutout=");
        sb2.append(displayCutout);
        sb2.append(", isNavCanMove=");
        e.v(sb2, z9, ", isTablet=", z10, ", extraDisplayInfo=");
        sb2.append(extraDisplayInfo);
        sb2.append(", enableOverlayWindow=");
        sb2.append(z11);
        sb2.append(")");
        return sb2.toString();
    }
}

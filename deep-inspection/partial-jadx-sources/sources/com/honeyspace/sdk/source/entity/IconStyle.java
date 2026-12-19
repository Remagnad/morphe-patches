package com.honeyspace.sdk.source.entity;

import android.graphics.Point;
import android.support.v4.media.e;
import com.android.systemui.shared.launcher.ViewCompat;
import com.honeyspace.sdk.source.HomeUpDataSource;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.parser.a;
import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class IconStyle {
    public static final Companion Companion = new Companion(null);
    public static final int TEXT_ALIGN_HORIZONTAL = 1;
    public static final int TEXT_ALIGN_VERTICAL = 0;
    private boolean adjustIconSize;
    private boolean applyThemeLabel;
    private int drawablePadding;
    private boolean hideBadge;
    private boolean hideLabel;
    private Point iconPadding;
    private int iconSize;
    private int maxLine;
    private int orientation;
    private int shadowColor;
    private float shadowDx;
    private float shadowDy;
    private float shadowRadius;
    private int textColor;
    private float textSize;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    public IconStyle() {
        this(0, false, 0, 0, 0, 0, 0.0f, false, 0.0f, 0.0f, 0.0f, 0, null, false, false, 32767, null);
    }

    public static /* synthetic */ void applyHomeUpSetting$default(IconStyle iconStyle, HomeUpDataSource.IconViewData iconViewData, boolean z2, int i6, Object obj) {
        if ((i6 & 2) != 0) {
            z2 = true;
        }
        iconStyle.applyHomeUpSetting(iconViewData, z2);
    }

    public final void applyHomeUpSetting(HomeUpDataSource.IconViewData iconViewData, boolean z2) {
        k.m(iconViewData, "value");
        boolean z3 = false;
        if (!z2 ? iconViewData.getHideLabel() || !iconViewData.getShowAppsLabel() : iconViewData.getHideLabel() || !iconViewData.getShowHomeLabel()) {
            z3 = true;
        }
        this.hideLabel = z3;
        this.iconSize = (int) (iconViewData.getSizeScale() * this.iconSize);
    }

    public final int component1() {
        return this.iconSize;
    }

    public final float component10() {
        return this.shadowDx;
    }

    public final float component11() {
        return this.shadowDy;
    }

    public final int component12() {
        return this.shadowColor;
    }

    public final Point component13() {
        return this.iconPadding;
    }

    public final boolean component14() {
        return this.adjustIconSize;
    }

    public final boolean component15() {
        return this.applyThemeLabel;
    }

    public final boolean component2() {
        return this.hideLabel;
    }

    public final int component3() {
        return this.orientation;
    }

    public final int component4() {
        return this.maxLine;
    }

    public final int component5() {
        return this.textColor;
    }

    public final int component6() {
        return this.drawablePadding;
    }

    public final float component7() {
        return this.textSize;
    }

    public final boolean component8() {
        return this.hideBadge;
    }

    public final float component9() {
        return this.shadowRadius;
    }

    public final IconStyle copy(int i6, boolean z2, int i10, int i11, int i12, int i13, float f10, boolean z3, float f11, float f12, float f13, int i14, Point point, boolean z9, boolean z10) {
        k.m(point, "iconPadding");
        return new IconStyle(i6, z2, i10, i11, i12, i13, f10, z3, f11, f12, f13, i14, point, z9, z10);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof IconStyle)) {
            return false;
        }
        IconStyle iconStyle = (IconStyle) obj;
        return this.iconSize == iconStyle.iconSize && this.hideLabel == iconStyle.hideLabel && this.orientation == iconStyle.orientation && this.maxLine == iconStyle.maxLine && this.textColor == iconStyle.textColor && this.drawablePadding == iconStyle.drawablePadding && Float.compare(this.textSize, iconStyle.textSize) == 0 && this.hideBadge == iconStyle.hideBadge && Float.compare(this.shadowRadius, iconStyle.shadowRadius) == 0 && Float.compare(this.shadowDx, iconStyle.shadowDx) == 0 && Float.compare(this.shadowDy, iconStyle.shadowDy) == 0 && this.shadowColor == iconStyle.shadowColor && k.d(this.iconPadding, iconStyle.iconPadding) && this.adjustIconSize == iconStyle.adjustIconSize && this.applyThemeLabel == iconStyle.applyThemeLabel;
    }

    public final boolean getAdjustIconSize() {
        return this.adjustIconSize;
    }

    public final boolean getApplyThemeLabel() {
        return this.applyThemeLabel;
    }

    public final int getDrawablePadding() {
        return this.drawablePadding;
    }

    public final boolean getHideBadge() {
        return this.hideBadge;
    }

    public final boolean getHideLabel() {
        return this.hideLabel;
    }

    public final Point getIconPadding() {
        return this.iconPadding;
    }

    public final int getIconSize() {
        return this.iconSize;
    }

    public final int getMaxLine() {
        return this.maxLine;
    }

    public final int getOrientation() {
        return this.orientation;
    }

    public final int getShadowColor() {
        return this.shadowColor;
    }

    public final float getShadowDx() {
        return this.shadowDx;
    }

    public final float getShadowDy() {
        return this.shadowDy;
    }

    public final float getShadowRadius() {
        return this.shadowRadius;
    }

    public final int getTextColor() {
        return this.textColor;
    }

    public final float getTextSize() {
        return this.textSize;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v10, types: [int] */
    /* JADX WARN: Type inference failed for: r0v17, types: [int] */
    /* JADX WARN: Type inference failed for: r0v18 */
    /* JADX WARN: Type inference failed for: r0v19 */
    /* JADX WARN: Type inference failed for: r0v3, types: [int] */
    /* JADX WARN: Type inference failed for: r1v1, types: [int] */
    /* JADX WARN: Type inference failed for: r1v17, types: [int] */
    /* JADX WARN: Type inference failed for: r1v19, types: [int] */
    /* JADX WARN: Type inference failed for: r1v20 */
    /* JADX WARN: Type inference failed for: r1v21 */
    /* JADX WARN: Type inference failed for: r1v22 */
    /* JADX WARN: Type inference failed for: r1v23 */
    /* JADX WARN: Type inference failed for: r1v8, types: [int] */
    /* JADX WARN: Type inference failed for: r2v0 */
    /* JADX WARN: Type inference failed for: r2v1, types: [int] */
    /* JADX WARN: Type inference failed for: r2v2 */
    public int hashCode() {
        int iHashCode = Integer.hashCode(this.iconSize) * 31;
        boolean z2 = this.hideLabel;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        int iG = e.g(this.textSize, i4.e.e(this.drawablePadding, i4.e.e(this.textColor, i4.e.e(this.maxLine, i4.e.e(this.orientation, (iHashCode + r10) * 31, 31), 31), 31), 31), 31);
        boolean z3 = this.hideBadge;
        ?? r11 = z3;
        if (z3) {
            r11 = 1;
        }
        int iHashCode2 = (this.iconPadding.hashCode() + i4.e.e(this.shadowColor, e.g(this.shadowDy, e.g(this.shadowDx, e.g(this.shadowRadius, (iG + r11) * 31, 31), 31), 31), 31)) * 31;
        boolean z9 = this.adjustIconSize;
        ?? r12 = z9;
        if (z9) {
            r12 = 1;
        }
        int i6 = (iHashCode2 + r12) * 31;
        boolean z10 = this.applyThemeLabel;
        return i6 + (z10 ? 1 : z10);
    }

    public final void setAdjustIconSize(boolean z2) {
        this.adjustIconSize = z2;
    }

    public final void setApplyThemeLabel(boolean z2) {
        this.applyThemeLabel = z2;
    }

    public final void setDrawablePadding(int i6) {
        this.drawablePadding = i6;
    }

    public final void setHideBadge(boolean z2) {
        this.hideBadge = z2;
    }

    public final void setHideLabel(boolean z2) {
        this.hideLabel = z2;
    }

    public final void setIconPadding(Point point) {
        k.m(point, "<set-?>");
        this.iconPadding = point;
    }

    public final void setIconSize(int i6) {
        this.iconSize = i6;
    }

    public final void setMaxLine(int i6) {
        this.maxLine = i6;
    }

    public final void setOrientation(int i6) {
        this.orientation = i6;
    }

    public final void setShadowColor(int i6) {
        this.shadowColor = i6;
    }

    public final void setShadowDx(float f10) {
        this.shadowDx = f10;
    }

    public final void setShadowDy(float f10) {
        this.shadowDy = f10;
    }

    public final void setShadowRadius(float f10) {
        this.shadowRadius = f10;
    }

    public final void setTextColor(int i6) {
        this.textColor = i6;
    }

    public final void setTextSize(float f10) {
        this.textSize = f10;
    }

    public String toString() {
        int i6 = this.iconSize;
        boolean z2 = this.hideLabel;
        int i10 = this.orientation;
        int i11 = this.maxLine;
        int i12 = this.textColor;
        int i13 = this.drawablePadding;
        float f10 = this.textSize;
        boolean z3 = this.hideBadge;
        float f11 = this.shadowRadius;
        float f12 = this.shadowDx;
        float f13 = this.shadowDy;
        int i14 = this.shadowColor;
        Point point = this.iconPadding;
        boolean z9 = this.adjustIconSize;
        boolean z10 = this.applyThemeLabel;
        StringBuilder sb2 = new StringBuilder("IconStyle(iconSize=");
        sb2.append(i6);
        sb2.append(", hideLabel=");
        sb2.append(z2);
        sb2.append(", orientation=");
        i4.e.u(sb2, i10, ", maxLine=", i11, ", textColor=");
        i4.e.u(sb2, i12, ", drawablePadding=", i13, ", textSize=");
        sb2.append(f10);
        sb2.append(", hideBadge=");
        sb2.append(z3);
        sb2.append(", shadowRadius=");
        e.z(sb2, f11, ", shadowDx=", f12, ", shadowDy=");
        sb2.append(f13);
        sb2.append(", shadowColor=");
        sb2.append(i14);
        sb2.append(", iconPadding=");
        sb2.append(point);
        sb2.append(", adjustIconSize=");
        sb2.append(z9);
        sb2.append(", applyThemeLabel=");
        return a.n(sb2, z10, ")");
    }

    public IconStyle(int i6, boolean z2, int i10, int i11, int i12, int i13, float f10, boolean z3, float f11, float f12, float f13, int i14, Point point, boolean z9, boolean z10) {
        k.m(point, "iconPadding");
        this.iconSize = i6;
        this.hideLabel = z2;
        this.orientation = i10;
        this.maxLine = i11;
        this.textColor = i12;
        this.drawablePadding = i13;
        this.textSize = f10;
        this.hideBadge = z3;
        this.shadowRadius = f11;
        this.shadowDx = f12;
        this.shadowDy = f13;
        this.shadowColor = i14;
        this.iconPadding = point;
        this.adjustIconSize = z9;
        this.applyThemeLabel = z10;
    }

    public /* synthetic */ IconStyle(int i6, boolean z2, int i10, int i11, int i12, int i13, float f10, boolean z3, float f11, float f12, float f13, int i14, Point point, boolean z9, boolean z10, int i15, f fVar) {
        this((i15 & 1) != 0 ? 100 : i6, (i15 & 2) != 0 ? false : z2, (i15 & 4) != 0 ? 0 : i10, (i15 & 8) != 0 ? 1 : i11, (i15 & 16) != 0 ? -1 : i12, (i15 & 32) != 0 ? 0 : i13, (i15 & 64) != 0 ? 13.0f : f10, (i15 & 128) != 0 ? false : z3, (i15 & 256) != 0 ? 0.0f : f11, (i15 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? 0.0f : f12, (i15 & 1024) == 0 ? f13 : 0.0f, (i15 & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) != 0 ? 0 : i14, (i15 & AppTransitionParams.TransitionParams.FLAG_SCALE) != 0 ? new Point(0, 0) : point, (i15 & AppTransitionParams.TransitionParams.FLAG_CROP) == 0 ? z9 : true, (i15 & AppTransitionParams.TransitionParams.FLAG_WITHOUT_ICON) != 0 ? false : z10);
    }
}

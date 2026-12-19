package com.honeyspace.sdk.database.entity;

import android.graphics.Bitmap;
import com.android.systemui.shared.launcher.ViewCompat;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.HoneyPositionData;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.parser.a;
import gi.k;
import i4.e;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class ItemGroupData {
    private float alpha;
    private float angle;
    private int arrangement;
    private Bitmap background;
    private int containerId;
    private DisplayType displayType;
    private int extendStyle;
    private int gridX;
    private int gridY;

    /* JADX INFO: renamed from: id, reason: collision with root package name */
    private final int f6257id;
    private HoneyPositionData positionData;
    private int rank;
    private String refPackageName;
    private float scale;
    private final String type;

    public ItemGroupData(int i6, String str, int i10, HoneyPositionData honeyPositionData, int i11, int i12, int i13, DisplayType displayType, Bitmap bitmap, int i14, float f10, float f11, float f12, String str2, int i15) {
        k.m(str, SALogging.Constants.Detail.KEY_TYPE);
        k.m(honeyPositionData, "positionData");
        k.m(displayType, "displayType");
        this.f6257id = i6;
        this.type = str;
        this.containerId = i10;
        this.positionData = honeyPositionData;
        this.gridX = i11;
        this.gridY = i12;
        this.rank = i13;
        this.displayType = displayType;
        this.background = bitmap;
        this.arrangement = i14;
        this.alpha = f10;
        this.scale = f11;
        this.angle = f12;
        this.refPackageName = str2;
        this.extendStyle = i15;
    }

    public final int component1() {
        return this.f6257id;
    }

    public final int component10() {
        return this.arrangement;
    }

    public final float component11() {
        return this.alpha;
    }

    public final float component12() {
        return this.scale;
    }

    public final float component13() {
        return this.angle;
    }

    public final String component14() {
        return this.refPackageName;
    }

    public final int component15() {
        return this.extendStyle;
    }

    public final String component2() {
        return this.type;
    }

    public final int component3() {
        return this.containerId;
    }

    public final HoneyPositionData component4() {
        return this.positionData;
    }

    public final int component5() {
        return this.gridX;
    }

    public final int component6() {
        return this.gridY;
    }

    public final int component7() {
        return this.rank;
    }

    public final DisplayType component8() {
        return this.displayType;
    }

    public final Bitmap component9() {
        return this.background;
    }

    public final ItemGroupData copy(int i6, String str, int i10, HoneyPositionData honeyPositionData, int i11, int i12, int i13, DisplayType displayType, Bitmap bitmap, int i14, float f10, float f11, float f12, String str2, int i15) {
        k.m(str, SALogging.Constants.Detail.KEY_TYPE);
        k.m(honeyPositionData, "positionData");
        k.m(displayType, "displayType");
        return new ItemGroupData(i6, str, i10, honeyPositionData, i11, i12, i13, displayType, bitmap, i14, f10, f11, f12, str2, i15);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof ItemGroupData)) {
            return false;
        }
        ItemGroupData itemGroupData = (ItemGroupData) obj;
        return this.f6257id == itemGroupData.f6257id && k.d(this.type, itemGroupData.type) && this.containerId == itemGroupData.containerId && k.d(this.positionData, itemGroupData.positionData) && this.gridX == itemGroupData.gridX && this.gridY == itemGroupData.gridY && this.rank == itemGroupData.rank && this.displayType == itemGroupData.displayType && k.d(this.background, itemGroupData.background) && this.arrangement == itemGroupData.arrangement && Float.compare(this.alpha, itemGroupData.alpha) == 0 && Float.compare(this.scale, itemGroupData.scale) == 0 && Float.compare(this.angle, itemGroupData.angle) == 0 && k.d(this.refPackageName, itemGroupData.refPackageName) && this.extendStyle == itemGroupData.extendStyle;
    }

    public final float getAlpha() {
        return this.alpha;
    }

    public final float getAngle() {
        return this.angle;
    }

    public final int getArrangement() {
        return this.arrangement;
    }

    public final Bitmap getBackground() {
        return this.background;
    }

    public final int getContainerId() {
        return this.containerId;
    }

    public final DisplayType getDisplayType() {
        return this.displayType;
    }

    public final int getExtendStyle() {
        return this.extendStyle;
    }

    public final int getGridX() {
        return this.gridX;
    }

    public final int getGridY() {
        return this.gridY;
    }

    public final int getId() {
        return this.f6257id;
    }

    public final HoneyPositionData getPositionData() {
        return this.positionData;
    }

    public final int getRank() {
        return this.rank;
    }

    public final String getRefPackageName() {
        return this.refPackageName;
    }

    public final float getScale() {
        return this.scale;
    }

    public final String getType() {
        return this.type;
    }

    public int hashCode() {
        int iHashCode = (this.displayType.hashCode() + e.e(this.rank, e.e(this.gridY, e.e(this.gridX, (this.positionData.hashCode() + e.e(this.containerId, e.f(this.type, Integer.hashCode(this.f6257id) * 31, 31), 31)) * 31, 31), 31), 31)) * 31;
        Bitmap bitmap = this.background;
        int iG = android.support.v4.media.e.g(this.angle, android.support.v4.media.e.g(this.scale, android.support.v4.media.e.g(this.alpha, e.e(this.arrangement, (iHashCode + (bitmap == null ? 0 : bitmap.hashCode())) * 31, 31), 31), 31), 31);
        String str = this.refPackageName;
        return Integer.hashCode(this.extendStyle) + ((iG + (str != null ? str.hashCode() : 0)) * 31);
    }

    public final void setAlpha(float f10) {
        this.alpha = f10;
    }

    public final void setAngle(float f10) {
        this.angle = f10;
    }

    public final void setArrangement(int i6) {
        this.arrangement = i6;
    }

    public final void setBackground(Bitmap bitmap) {
        this.background = bitmap;
    }

    public final void setContainerId(int i6) {
        this.containerId = i6;
    }

    public final void setDisplayType(DisplayType displayType) {
        k.m(displayType, "<set-?>");
        this.displayType = displayType;
    }

    public final void setExtendStyle(int i6) {
        this.extendStyle = i6;
    }

    public final void setGridX(int i6) {
        this.gridX = i6;
    }

    public final void setGridY(int i6) {
        this.gridY = i6;
    }

    public final void setPositionData(HoneyPositionData honeyPositionData) {
        k.m(honeyPositionData, "<set-?>");
        this.positionData = honeyPositionData;
    }

    public final void setRank(int i6) {
        this.rank = i6;
    }

    public final void setRefPackageName(String str) {
        this.refPackageName = str;
    }

    public final void setScale(float f10) {
        this.scale = f10;
    }

    public String toString() {
        DisplayType displayType = this.displayType;
        int i6 = this.f6257id;
        String str = this.type;
        int i10 = this.containerId;
        int i11 = this.rank;
        StringBuilder sb2 = new StringBuilder("[");
        sb2.append(displayType);
        sb2.append("] id=");
        sb2.append(i6);
        sb2.append(", type=");
        a.x(sb2, str, ", containerId=", i10, ", rank=");
        sb2.append(i11);
        sb2.append(", displayType=");
        sb2.append(displayType);
        return sb2.toString();
    }

    public /* synthetic */ ItemGroupData(int i6, String str, int i10, HoneyPositionData honeyPositionData, int i11, int i12, int i13, DisplayType displayType, Bitmap bitmap, int i14, float f10, float f11, float f12, String str2, int i15, int i16, f fVar) {
        this(i6, str, i10, (i16 & 8) != 0 ? new HoneyPositionData(0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 65535, (f) null) : honeyPositionData, (i16 & 16) != 0 ? 0 : i11, (i16 & 32) != 0 ? 0 : i12, (i16 & 64) != 0 ? 0 : i13, (i16 & 128) != 0 ? DisplayType.MAIN : displayType, (i16 & 256) != 0 ? null : bitmap, (i16 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? 1 : i14, (i16 & 1024) != 0 ? 1.0f : f10, (i16 & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) != 0 ? 1.0f : f11, (i16 & AppTransitionParams.TransitionParams.FLAG_SCALE) != 0 ? 0.0f : f12, (i16 & AppTransitionParams.TransitionParams.FLAG_CROP) != 0 ? null : str2, (i16 & AppTransitionParams.TransitionParams.FLAG_WITHOUT_ICON) != 0 ? 0 : i15);
    }
}

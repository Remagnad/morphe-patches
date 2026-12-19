package com.honeyspace.sdk.database.entity;

import android.graphics.Bitmap;
import android.os.Process;
import android.os.UserHandle;
import com.android.systemui.shared.launcher.ViewCompat;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.HoneyPositionData;
import com.honeyspace.sdk.UserHandleWrapper;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.database.field.HiddenType;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.parser.a;
import gi.k;
import i4.e;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class ItemData extends ItemDataWithMultiDisplayPosition {
    private float alpha;
    private float angle;
    private int appWidgetId;
    private int color;
    private String component;
    private int containerId;
    private ContainerType containerType;
    private int extendStyle;
    private HiddenType hidden;
    private Bitmap icon;
    private String iconPackage;
    private String iconResource;

    /* JADX INFO: renamed from: id, reason: collision with root package name */
    private final int f6256id;
    private String intent;
    private int options;
    private HoneyPositionData positionData;
    private int positionX;
    private int positionY;
    private int profileId;
    private int rank;
    private String refPackageName;
    private int restored;
    private float scale;
    private int spanX;
    private int spanY;
    private String title;
    private final ItemType type;

    /* JADX WARN: Illegal instructions before constructor call */
    public /* synthetic */ ItemData(int i6, ItemType itemType, String str, String str2, String str3, int i10, Bitmap bitmap, String str4, String str5, int i11, int i12, int i13, int i14, HiddenType hiddenType, int i15, int i16, int i17, HoneyPositionData honeyPositionData, int i18, int i19, ContainerType containerType, int i20, float f10, float f11, float f12, String str6, int i21, int i22, f fVar) {
        int identifier;
        String str7 = (i22 & 4) != 0 ? null : str;
        String str8 = (i22 & 8) != 0 ? null : str2;
        String str9 = (i22 & 16) != 0 ? null : str3;
        int i23 = (i22 & 32) != 0 ? -1 : i10;
        Bitmap bitmap2 = (i22 & 64) != 0 ? null : bitmap;
        String str10 = (i22 & 128) != 0 ? null : str4;
        String str11 = (i22 & 256) != 0 ? null : str5;
        int i24 = (i22 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? 0 : i11;
        int i25 = (i22 & 1024) != 0 ? -1 : i12;
        if ((i22 & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) != 0) {
            UserHandleWrapper userHandleWrapper = UserHandleWrapper.INSTANCE;
            UserHandle userHandleMyUserHandle = Process.myUserHandle();
            k.l(userHandleMyUserHandle, "myUserHandle()");
            identifier = userHandleWrapper.getIdentifier(userHandleMyUserHandle);
        } else {
            identifier = i13;
        }
        this(i6, itemType, str7, str8, str9, i23, bitmap2, str10, str11, i24, i25, identifier, (i22 & AppTransitionParams.TransitionParams.FLAG_SCALE) != 0 ? 0 : i14, (i22 & AppTransitionParams.TransitionParams.FLAG_CROP) != 0 ? HiddenType.UNHIDDEN : hiddenType, (i22 & AppTransitionParams.TransitionParams.FLAG_WITHOUT_ICON) != 0 ? -1 : i15, (32768 & i22) != 0 ? -1 : i16, (65536 & i22) != 0 ? -1 : i17, (131072 & i22) != 0 ? new HoneyPositionData(0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 65535, (f) null) : honeyPositionData, (262144 & i22) != 0 ? -1 : i18, (524288 & i22) != 0 ? -1 : i19, (1048576 & i22) != 0 ? ContainerType.ITEM_GROUP : containerType, i20, (4194304 & i22) != 0 ? 1.0f : f10, (8388608 & i22) != 0 ? 1.0f : f11, (16777216 & i22) != 0 ? 0.0f : f12, (33554432 & i22) != 0 ? null : str6, (i22 & 67108864) != 0 ? 0 : i21);
    }

    private final void addToStringBuilder(StringBuilder sb2, String str) {
        sb2.append(" / ");
        sb2.append(str);
    }

    public final int component1() {
        return this.f6256id;
    }

    public final int component10() {
        return this.options;
    }

    public final int component11() {
        return this.color;
    }

    public final int component12() {
        return this.profileId;
    }

    public final int component13() {
        return this.restored;
    }

    public final HiddenType component14() {
        return this.hidden;
    }

    public final int component15() {
        return this.spanX;
    }

    public final int component16() {
        return this.spanY;
    }

    public final int component17() {
        return this.rank;
    }

    public final HoneyPositionData component18() {
        return this.positionData;
    }

    public final int component19() {
        return this.positionX;
    }

    public final ItemType component2() {
        return this.type;
    }

    public final int component20() {
        return this.positionY;
    }

    public final ContainerType component21() {
        return this.containerType;
    }

    public final int component22() {
        return this.containerId;
    }

    public final float component23() {
        return this.alpha;
    }

    public final float component24() {
        return this.scale;
    }

    public final float component25() {
        return this.angle;
    }

    public final String component26() {
        return this.refPackageName;
    }

    public final int component27() {
        return this.extendStyle;
    }

    public final String component3() {
        return this.title;
    }

    public final String component4() {
        return this.intent;
    }

    public final String component5() {
        return this.component;
    }

    public final int component6() {
        return this.appWidgetId;
    }

    public final Bitmap component7() {
        return this.icon;
    }

    public final String component8() {
        return this.iconPackage;
    }

    public final String component9() {
        return this.iconResource;
    }

    public final ItemData copy(int i6, ItemType itemType, String str, String str2, String str3, int i10, Bitmap bitmap, String str4, String str5, int i11, int i12, int i13, int i14, HiddenType hiddenType, int i15, int i16, int i17, HoneyPositionData honeyPositionData, int i18, int i19, ContainerType containerType, int i20, float f10, float f11, float f12, String str6, int i21) {
        k.m(itemType, SALogging.Constants.Detail.KEY_TYPE);
        k.m(hiddenType, ParserConstants.ATTR_HIDDEN);
        k.m(honeyPositionData, "positionData");
        k.m(containerType, "containerType");
        return new ItemData(i6, itemType, str, str2, str3, i10, bitmap, str4, str5, i11, i12, i13, i14, hiddenType, i15, i16, i17, honeyPositionData, i18, i19, containerType, i20, f10, f11, f12, str6, i21);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof ItemData)) {
            return false;
        }
        ItemData itemData = (ItemData) obj;
        return this.f6256id == itemData.f6256id && this.type == itemData.type && k.d(this.title, itemData.title) && k.d(this.intent, itemData.intent) && k.d(this.component, itemData.component) && this.appWidgetId == itemData.appWidgetId && k.d(this.icon, itemData.icon) && k.d(this.iconPackage, itemData.iconPackage) && k.d(this.iconResource, itemData.iconResource) && this.options == itemData.options && this.color == itemData.color && this.profileId == itemData.profileId && this.restored == itemData.restored && this.hidden == itemData.hidden && this.spanX == itemData.spanX && this.spanY == itemData.spanY && this.rank == itemData.rank && k.d(this.positionData, itemData.positionData) && this.positionX == itemData.positionX && this.positionY == itemData.positionY && this.containerType == itemData.containerType && this.containerId == itemData.containerId && Float.compare(this.alpha, itemData.alpha) == 0 && Float.compare(this.scale, itemData.scale) == 0 && Float.compare(this.angle, itemData.angle) == 0 && k.d(this.refPackageName, itemData.refPackageName) && this.extendStyle == itemData.extendStyle;
    }

    public final String flattenToShortString() {
        StringBuilder sb2 = new StringBuilder();
        sb2.append(this.type);
        addToStringBuilder(sb2, String.valueOf(this.f6256id));
        String str = this.title;
        if (str != null) {
            addToStringBuilder(sb2, str);
        }
        String str2 = this.intent;
        if (str2 != null) {
            addToStringBuilder(sb2, str2);
        }
        String str3 = this.component;
        if (str3 != null) {
            addToStringBuilder(sb2, str3);
        }
        addToStringBuilder(sb2, String.valueOf(this.appWidgetId));
        addToStringBuilder(sb2, String.valueOf(this.profileId));
        String string = sb2.toString();
        k.l(string, "builder.toString()");
        return string;
    }

    public final float getAlpha() {
        return this.alpha;
    }

    public final float getAngle() {
        return this.angle;
    }

    public final int getAppWidgetId() {
        return this.appWidgetId;
    }

    public final int getColor() {
        return this.color;
    }

    public final String getComponent() {
        return this.component;
    }

    public final int getContainerId() {
        return this.containerId;
    }

    public final ContainerType getContainerType() {
        return this.containerType;
    }

    public final int getExtendStyle() {
        return this.extendStyle;
    }

    public final HiddenType getHidden() {
        return this.hidden;
    }

    public final Bitmap getIcon() {
        return this.icon;
    }

    public final String getIconPackage() {
        return this.iconPackage;
    }

    public final String getIconResource() {
        return this.iconResource;
    }

    public final int getId() {
        return this.f6256id;
    }

    public final String getIntent() {
        return this.intent;
    }

    public final int getOptions() {
        return this.options;
    }

    public final HoneyPositionData getPositionData() {
        return this.positionData;
    }

    public final int getPositionX() {
        return this.positionX;
    }

    public final int getPositionY() {
        return this.positionY;
    }

    public final int getProfileId() {
        return this.profileId;
    }

    public final int getRank() {
        return this.rank;
    }

    public final String getRefPackageName() {
        return this.refPackageName;
    }

    public final int getRestored() {
        return this.restored;
    }

    public final float getScale() {
        return this.scale;
    }

    public final int getSpanX() {
        return this.spanX;
    }

    public final int getSpanY() {
        return this.spanY;
    }

    public final String getTitle() {
        return this.title;
    }

    public final ItemType getType() {
        return this.type;
    }

    public int hashCode() {
        int iHashCode = (this.type.hashCode() + (Integer.hashCode(this.f6256id) * 31)) * 31;
        String str = this.title;
        int iHashCode2 = (iHashCode + (str == null ? 0 : str.hashCode())) * 31;
        String str2 = this.intent;
        int iHashCode3 = (iHashCode2 + (str2 == null ? 0 : str2.hashCode())) * 31;
        String str3 = this.component;
        int iE = e.e(this.appWidgetId, (iHashCode3 + (str3 == null ? 0 : str3.hashCode())) * 31, 31);
        Bitmap bitmap = this.icon;
        int iHashCode4 = (iE + (bitmap == null ? 0 : bitmap.hashCode())) * 31;
        String str4 = this.iconPackage;
        int iHashCode5 = (iHashCode4 + (str4 == null ? 0 : str4.hashCode())) * 31;
        String str5 = this.iconResource;
        int iG = android.support.v4.media.e.g(this.angle, android.support.v4.media.e.g(this.scale, android.support.v4.media.e.g(this.alpha, e.e(this.containerId, (this.containerType.hashCode() + e.e(this.positionY, e.e(this.positionX, (this.positionData.hashCode() + e.e(this.rank, e.e(this.spanY, e.e(this.spanX, (this.hidden.hashCode() + e.e(this.restored, e.e(this.profileId, e.e(this.color, e.e(this.options, (iHashCode5 + (str5 == null ? 0 : str5.hashCode())) * 31, 31), 31), 31), 31)) * 31, 31), 31), 31)) * 31, 31), 31)) * 31, 31), 31), 31), 31);
        String str6 = this.refPackageName;
        return Integer.hashCode(this.extendStyle) + ((iG + (str6 != null ? str6.hashCode() : 0)) * 31);
    }

    public final void setAlpha(float f10) {
        this.alpha = f10;
    }

    public final void setAngle(float f10) {
        this.angle = f10;
    }

    public final void setAppWidgetId(int i6) {
        this.appWidgetId = i6;
    }

    public final void setColor(int i6) {
        this.color = i6;
    }

    public final void setComponent(String str) {
        this.component = str;
    }

    public final void setContainerId(int i6) {
        this.containerId = i6;
    }

    public final void setContainerType(ContainerType containerType) {
        k.m(containerType, "<set-?>");
        this.containerType = containerType;
    }

    public final void setExtendStyle(int i6) {
        this.extendStyle = i6;
    }

    public final void setHidden(HiddenType hiddenType) {
        k.m(hiddenType, "<set-?>");
        this.hidden = hiddenType;
    }

    public final void setIcon(Bitmap bitmap) {
        this.icon = bitmap;
    }

    public final void setIconPackage(String str) {
        this.iconPackage = str;
    }

    public final void setIconResource(String str) {
        this.iconResource = str;
    }

    public final void setIntent(String str) {
        this.intent = str;
    }

    public final void setOptions(int i6) {
        this.options = i6;
    }

    public final void setPosition(int i6, int i10) {
        this.positionX = i6;
        this.positionY = i10;
    }

    public final void setPositionData(HoneyPositionData honeyPositionData) {
        k.m(honeyPositionData, "<set-?>");
        this.positionData = honeyPositionData;
    }

    public final void setPositionX(int i6) {
        this.positionX = i6;
    }

    public final void setPositionY(int i6) {
        this.positionY = i6;
    }

    public final void setProfileId(int i6) {
        this.profileId = i6;
    }

    public final void setRank(int i6) {
        this.rank = i6;
    }

    public final void setRefPackageName(String str) {
        this.refPackageName = str;
    }

    public final void setRestored(int i6) {
        this.restored = i6;
    }

    public final void setScale(float f10) {
        this.scale = f10;
    }

    public final void setSpan(int i6, int i10) {
        this.spanX = i6;
        this.spanY = i10;
    }

    public final void setSpanX(int i6) {
        this.spanX = i6;
    }

    public final void setSpanY(int i6) {
        this.spanY = i6;
    }

    public final void setTitle(String str) {
        this.title = str;
    }

    public String toString() {
        int i6 = this.f6256id;
        String str = this.title;
        ItemType itemType = this.type;
        ContainerType containerType = this.containerType;
        int i10 = this.containerId;
        int i11 = this.positionX;
        int i12 = this.positionY;
        int i13 = this.rank;
        String str2 = this.component;
        int i14 = this.profileId;
        String str3 = this.intent;
        int i15 = this.restored;
        HiddenType hiddenType = this.hidden;
        StringBuilder sbL = e.l("id=", i6, ", title=", str, ", type=");
        sbL.append(itemType);
        sbL.append(", containerType=");
        sbL.append(containerType);
        sbL.append(", containerId=");
        e.u(sbL, i10, ", x=", i11, ", y=");
        e.u(sbL, i12, ", rank=", i13, ", component=");
        a.x(sbL, str2, ", profileId=", i14, ", intent=");
        a.x(sbL, str3, ", restored=", i15, ", hidden=");
        sbL.append(hiddenType);
        return sbL.toString();
    }

    public ItemData(int i6, ItemType itemType, String str, String str2, String str3, int i10, Bitmap bitmap, String str4, String str5, int i11, int i12, int i13, int i14, HiddenType hiddenType, int i15, int i16, int i17, HoneyPositionData honeyPositionData, int i18, int i19, ContainerType containerType, int i20, float f10, float f11, float f12, String str6, int i21) {
        k.m(itemType, SALogging.Constants.Detail.KEY_TYPE);
        k.m(hiddenType, ParserConstants.ATTR_HIDDEN);
        k.m(honeyPositionData, "positionData");
        k.m(containerType, "containerType");
        this.f6256id = i6;
        this.type = itemType;
        this.title = str;
        this.intent = str2;
        this.component = str3;
        this.appWidgetId = i10;
        this.icon = bitmap;
        this.iconPackage = str4;
        this.iconResource = str5;
        this.options = i11;
        this.color = i12;
        this.profileId = i13;
        this.restored = i14;
        this.hidden = hiddenType;
        this.spanX = i15;
        this.spanY = i16;
        this.rank = i17;
        this.positionData = honeyPositionData;
        this.positionX = i18;
        this.positionY = i19;
        this.containerType = containerType;
        this.containerId = i20;
        this.alpha = f10;
        this.scale = f11;
        this.angle = f12;
        this.refPackageName = str6;
        this.extendStyle = i21;
    }
}

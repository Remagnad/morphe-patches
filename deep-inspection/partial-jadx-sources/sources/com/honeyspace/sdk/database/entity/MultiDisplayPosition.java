package com.honeyspace.sdk.database.entity;

import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.database.field.DisplayType;
import gi.k;
import i4.e;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class MultiDisplayPosition {
    private int containerId;
    private ContainerType containerType;
    private final DisplayType displayType;

    /* JADX INFO: renamed from: id, reason: collision with root package name */
    private final int f6260id;
    private final int itemId;
    private int positionX;
    private int positionY;
    private int rank;

    public MultiDisplayPosition(int i6, int i10, DisplayType displayType, ContainerType containerType, int i11, int i12, int i13, int i14) {
        k.m(displayType, "displayType");
        k.m(containerType, "containerType");
        this.f6260id = i6;
        this.itemId = i10;
        this.displayType = displayType;
        this.containerType = containerType;
        this.containerId = i11;
        this.positionX = i12;
        this.positionY = i13;
        this.rank = i14;
    }

    public final int component1() {
        return this.f6260id;
    }

    public final int component2() {
        return this.itemId;
    }

    public final DisplayType component3() {
        return this.displayType;
    }

    public final ContainerType component4() {
        return this.containerType;
    }

    public final int component5() {
        return this.containerId;
    }

    public final int component6() {
        return this.positionX;
    }

    public final int component7() {
        return this.positionY;
    }

    public final int component8() {
        return this.rank;
    }

    public final MultiDisplayPosition copy(int i6, int i10, DisplayType displayType, ContainerType containerType, int i11, int i12, int i13, int i14) {
        k.m(displayType, "displayType");
        k.m(containerType, "containerType");
        return new MultiDisplayPosition(i6, i10, displayType, containerType, i11, i12, i13, i14);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof MultiDisplayPosition)) {
            return false;
        }
        MultiDisplayPosition multiDisplayPosition = (MultiDisplayPosition) obj;
        return this.f6260id == multiDisplayPosition.f6260id && this.itemId == multiDisplayPosition.itemId && this.displayType == multiDisplayPosition.displayType && this.containerType == multiDisplayPosition.containerType && this.containerId == multiDisplayPosition.containerId && this.positionX == multiDisplayPosition.positionX && this.positionY == multiDisplayPosition.positionY && this.rank == multiDisplayPosition.rank;
    }

    public final int getContainerId() {
        return this.containerId;
    }

    public final ContainerType getContainerType() {
        return this.containerType;
    }

    public final DisplayType getDisplayType() {
        return this.displayType;
    }

    public final int getId() {
        return this.f6260id;
    }

    public final int getItemId() {
        return this.itemId;
    }

    public final int getPositionX() {
        return this.positionX;
    }

    public final int getPositionY() {
        return this.positionY;
    }

    public final int getRank() {
        return this.rank;
    }

    public int hashCode() {
        return Integer.hashCode(this.rank) + e.e(this.positionY, e.e(this.positionX, e.e(this.containerId, (this.containerType.hashCode() + ((this.displayType.hashCode() + e.e(this.itemId, Integer.hashCode(this.f6260id) * 31, 31)) * 31)) * 31, 31), 31), 31);
    }

    public final void setContainerId(int i6) {
        this.containerId = i6;
    }

    public final void setContainerType(ContainerType containerType) {
        k.m(containerType, "<set-?>");
        this.containerType = containerType;
    }

    public final void setPosition(int i6, int i10) {
        this.positionX = i6;
        this.positionY = i10;
    }

    public final void setPositionX(int i6) {
        this.positionX = i6;
    }

    public final void setPositionY(int i6) {
        this.positionY = i6;
    }

    public final void setRank(int i6) {
        this.rank = i6;
    }

    public String toString() {
        int i6 = this.f6260id;
        int i10 = this.itemId;
        ContainerType containerType = this.containerType;
        int i11 = this.containerId;
        int i12 = this.positionX;
        int i13 = this.positionY;
        int i14 = this.rank;
        StringBuilder sbS = android.support.v4.media.e.s("id=", i6, ", refId=", i10, ", containerType=");
        sbS.append(containerType);
        sbS.append(", containerId=");
        sbS.append(i11);
        sbS.append(", x=");
        e.u(sbS, i12, ", y=", i13, ", rank=");
        sbS.append(i14);
        return sbS.toString();
    }

    public /* synthetic */ MultiDisplayPosition(int i6, int i10, DisplayType displayType, ContainerType containerType, int i11, int i12, int i13, int i14, int i15, f fVar) {
        this(i6, i10, (i15 & 4) != 0 ? DisplayType.COVER : displayType, (i15 & 8) != 0 ? ContainerType.UNDEFINED : containerType, (i15 & 16) != 0 ? -1 : i11, (i15 & 32) != 0 ? -1 : i12, (i15 & 64) != 0 ? -1 : i13, (i15 & 128) != 0 ? -1 : i14);
    }
}

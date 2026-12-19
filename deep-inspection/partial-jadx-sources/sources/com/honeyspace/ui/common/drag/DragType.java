package com.honeyspace.ui.common.drag;

import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.HoneyType;
import gi.k;
import i4.e;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class DragType {
    private DragTriggerType dragTriggerType;
    private final OtherType fromElse;
    private final HoneyType fromHoney;
    private final int fromId;
    private final HoneyState fromState;

    public DragType() {
        this(null, null, null, 0, null, 31, null);
    }

    private final HoneyType component2() {
        return this.fromHoney;
    }

    private final OtherType component3() {
        return this.fromElse;
    }

    public static /* synthetic */ DragType copy$default(DragType dragType, HoneyState honeyState, HoneyType honeyType, OtherType otherType, int i6, DragTriggerType dragTriggerType, int i10, Object obj) {
        if ((i10 & 1) != 0) {
            honeyState = dragType.fromState;
        }
        if ((i10 & 2) != 0) {
            honeyType = dragType.fromHoney;
        }
        HoneyType honeyType2 = honeyType;
        if ((i10 & 4) != 0) {
            otherType = dragType.fromElse;
        }
        OtherType otherType2 = otherType;
        if ((i10 & 8) != 0) {
            i6 = dragType.fromId;
        }
        int i11 = i6;
        if ((i10 & 16) != 0) {
            dragTriggerType = dragType.dragTriggerType;
        }
        return dragType.copy(honeyState, honeyType2, otherType2, i11, dragTriggerType);
    }

    public final HoneyState component1() {
        return this.fromState;
    }

    public final int component4() {
        return this.fromId;
    }

    public final DragTriggerType component5() {
        return this.dragTriggerType;
    }

    public final DragType copy(HoneyState honeyState, HoneyType honeyType, OtherType otherType, int i6, DragTriggerType dragTriggerType) {
        k.m(dragTriggerType, "dragTriggerType");
        return new DragType(honeyState, honeyType, otherType, i6, dragTriggerType);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof DragType)) {
            return false;
        }
        DragType dragType = (DragType) obj;
        return k.d(this.fromState, dragType.fromState) && this.fromHoney == dragType.fromHoney && this.fromElse == dragType.fromElse && this.fromId == dragType.fromId && this.dragTriggerType == dragType.dragTriggerType;
    }

    public final boolean from(HoneyState honeyState) {
        k.m(honeyState, "state");
        return k.d(this.fromState, honeyState);
    }

    public final DragTriggerType getDragTriggerType() {
        return this.dragTriggerType;
    }

    public final int getFromId() {
        return this.fromId;
    }

    public final HoneyState getFromState() {
        return this.fromState;
    }

    public int hashCode() {
        HoneyState honeyState = this.fromState;
        int iHashCode = (honeyState == null ? 0 : honeyState.hashCode()) * 31;
        HoneyType honeyType = this.fromHoney;
        int iHashCode2 = (iHashCode + (honeyType == null ? 0 : honeyType.hashCode())) * 31;
        OtherType otherType = this.fromElse;
        return this.dragTriggerType.hashCode() + e.e(this.fromId, (iHashCode2 + (otherType != null ? otherType.hashCode() : 0)) * 31, 31);
    }

    public final void setDragTriggerType(DragTriggerType dragTriggerType) {
        k.m(dragTriggerType, "<set-?>");
        this.dragTriggerType = dragTriggerType;
    }

    public String toString() {
        return "DragType(fromState=" + this.fromState + ", fromHoney=" + this.fromHoney + ", fromElse=" + this.fromElse + ", fromId=" + this.fromId + ", dragTriggerType=" + this.dragTriggerType + ")";
    }

    public DragType(HoneyState honeyState, HoneyType honeyType, OtherType otherType, int i6, DragTriggerType dragTriggerType) {
        k.m(dragTriggerType, "dragTriggerType");
        this.fromState = honeyState;
        this.fromHoney = honeyType;
        this.fromElse = otherType;
        this.fromId = i6;
        this.dragTriggerType = dragTriggerType;
    }

    public final boolean from(HoneyType honeyType) {
        k.m(honeyType, "honey");
        return this.fromHoney == honeyType;
    }

    public final boolean from(OtherType otherType) {
        k.m(otherType, SALogging.Constants.Detail.KEY_TYPE);
        return this.fromElse == otherType;
    }

    public final boolean from(int i6) {
        return this.fromId == i6;
    }

    public /* synthetic */ DragType(HoneyState honeyState, HoneyType honeyType, OtherType otherType, int i6, DragTriggerType dragTriggerType, int i10, f fVar) {
        this((i10 & 1) != 0 ? null : honeyState, (i10 & 2) != 0 ? null : honeyType, (i10 & 4) != 0 ? null : otherType, (i10 & 8) != 0 ? -1 : i6, (i10 & 16) != 0 ? DragTriggerType.OTHER : dragTriggerType);
    }
}

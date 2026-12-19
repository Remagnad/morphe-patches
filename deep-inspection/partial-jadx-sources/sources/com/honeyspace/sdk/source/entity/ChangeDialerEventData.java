package com.honeyspace.sdk.source.entity;

import com.honeyspace.sdk.database.field.DisplayType;
import gi.k;
import i4.e;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class ChangeDialerEventData {
    private final boolean changeWorkspaceNeeded;
    private final int childItemId;
    private final DisplayType displayType;
    private final int folderItemId;
    private final String toBeSet;
    private final int value;

    public ChangeDialerEventData(int i6, boolean z2, int i10, int i11, String str, DisplayType displayType) {
        k.m(displayType, "displayType");
        this.value = i6;
        this.changeWorkspaceNeeded = z2;
        this.folderItemId = i10;
        this.childItemId = i11;
        this.toBeSet = str;
        this.displayType = displayType;
    }

    public static /* synthetic */ ChangeDialerEventData copy$default(ChangeDialerEventData changeDialerEventData, int i6, boolean z2, int i10, int i11, String str, DisplayType displayType, int i12, Object obj) {
        if ((i12 & 1) != 0) {
            i6 = changeDialerEventData.value;
        }
        if ((i12 & 2) != 0) {
            z2 = changeDialerEventData.changeWorkspaceNeeded;
        }
        boolean z3 = z2;
        if ((i12 & 4) != 0) {
            i10 = changeDialerEventData.folderItemId;
        }
        int i13 = i10;
        if ((i12 & 8) != 0) {
            i11 = changeDialerEventData.childItemId;
        }
        int i14 = i11;
        if ((i12 & 16) != 0) {
            str = changeDialerEventData.toBeSet;
        }
        String str2 = str;
        if ((i12 & 32) != 0) {
            displayType = changeDialerEventData.displayType;
        }
        return changeDialerEventData.copy(i6, z3, i13, i14, str2, displayType);
    }

    public final int component1() {
        return this.value;
    }

    public final boolean component2() {
        return this.changeWorkspaceNeeded;
    }

    public final int component3() {
        return this.folderItemId;
    }

    public final int component4() {
        return this.childItemId;
    }

    public final String component5() {
        return this.toBeSet;
    }

    public final DisplayType component6() {
        return this.displayType;
    }

    public final ChangeDialerEventData copy(int i6, boolean z2, int i10, int i11, String str, DisplayType displayType) {
        k.m(displayType, "displayType");
        return new ChangeDialerEventData(i6, z2, i10, i11, str, displayType);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof ChangeDialerEventData)) {
            return false;
        }
        ChangeDialerEventData changeDialerEventData = (ChangeDialerEventData) obj;
        return this.value == changeDialerEventData.value && this.changeWorkspaceNeeded == changeDialerEventData.changeWorkspaceNeeded && this.folderItemId == changeDialerEventData.folderItemId && this.childItemId == changeDialerEventData.childItemId && k.d(this.toBeSet, changeDialerEventData.toBeSet) && this.displayType == changeDialerEventData.displayType;
    }

    public final boolean getChangeWorkspaceNeeded() {
        return this.changeWorkspaceNeeded;
    }

    public final int getChildItemId() {
        return this.childItemId;
    }

    public final DisplayType getDisplayType() {
        return this.displayType;
    }

    public final int getFolderItemId() {
        return this.folderItemId;
    }

    public final String getToBeSet() {
        return this.toBeSet;
    }

    public final int getValue() {
        return this.value;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v3, types: [int] */
    /* JADX WARN: Type inference failed for: r1v1, types: [int] */
    /* JADX WARN: Type inference failed for: r1v8 */
    /* JADX WARN: Type inference failed for: r1v9 */
    public int hashCode() {
        int iHashCode = Integer.hashCode(this.value) * 31;
        boolean z2 = this.changeWorkspaceNeeded;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        int iE = e.e(this.childItemId, e.e(this.folderItemId, (iHashCode + r10) * 31, 31), 31);
        String str = this.toBeSet;
        return this.displayType.hashCode() + ((iE + (str == null ? 0 : str.hashCode())) * 31);
    }

    public String toString() {
        int i6 = this.value;
        boolean z2 = this.changeWorkspaceNeeded;
        int i10 = this.folderItemId;
        int i11 = this.childItemId;
        String str = this.toBeSet;
        DisplayType displayType = this.displayType;
        StringBuilder sb2 = new StringBuilder("ChangeDialerEventData(value=");
        sb2.append(i6);
        sb2.append(", changeWorkspaceNeeded=");
        sb2.append(z2);
        sb2.append(", folderItemId=");
        e.u(sb2, i10, ", childItemId=", i11, ", toBeSet=");
        sb2.append(str);
        sb2.append(", displayType=");
        sb2.append(displayType);
        sb2.append(")");
        return sb2.toString();
    }

    public /* synthetic */ ChangeDialerEventData(int i6, boolean z2, int i10, int i11, String str, DisplayType displayType, int i12, f fVar) {
        this(i6, z2, (i12 & 4) != 0 ? -1 : i10, (i12 & 8) != 0 ? -1 : i11, (i12 & 16) != 0 ? null : str, (i12 & 32) != 0 ? DisplayType.MAIN : displayType);
    }
}

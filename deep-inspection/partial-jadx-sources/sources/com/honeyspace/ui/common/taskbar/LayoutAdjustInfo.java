package com.honeyspace.ui.common.taskbar;

import com.honeyspace.ui.common.parser.a;
import i4.e;

/* JADX INFO: loaded from: classes2.dex */
public final class LayoutAdjustInfo {
    private final boolean moreButtonVisible;
    private final int runningCount;
    private final int totalCount;

    public LayoutAdjustInfo(int i6, int i10, boolean z2) {
        this.runningCount = i6;
        this.totalCount = i10;
        this.moreButtonVisible = z2;
    }

    public static /* synthetic */ LayoutAdjustInfo copy$default(LayoutAdjustInfo layoutAdjustInfo, int i6, int i10, boolean z2, int i11, Object obj) {
        if ((i11 & 1) != 0) {
            i6 = layoutAdjustInfo.runningCount;
        }
        if ((i11 & 2) != 0) {
            i10 = layoutAdjustInfo.totalCount;
        }
        if ((i11 & 4) != 0) {
            z2 = layoutAdjustInfo.moreButtonVisible;
        }
        return layoutAdjustInfo.copy(i6, i10, z2);
    }

    public final int component1() {
        return this.runningCount;
    }

    public final int component2() {
        return this.totalCount;
    }

    public final boolean component3() {
        return this.moreButtonVisible;
    }

    public final LayoutAdjustInfo copy(int i6, int i10, boolean z2) {
        return new LayoutAdjustInfo(i6, i10, z2);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof LayoutAdjustInfo)) {
            return false;
        }
        LayoutAdjustInfo layoutAdjustInfo = (LayoutAdjustInfo) obj;
        return this.runningCount == layoutAdjustInfo.runningCount && this.totalCount == layoutAdjustInfo.totalCount && this.moreButtonVisible == layoutAdjustInfo.moreButtonVisible;
    }

    public final boolean getMoreButtonVisible() {
        return this.moreButtonVisible;
    }

    public final int getRunningCount() {
        return this.runningCount;
    }

    public final int getTotalCount() {
        return this.totalCount;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v4, types: [int] */
    /* JADX WARN: Type inference failed for: r3v2, types: [int] */
    /* JADX WARN: Type inference failed for: r3v3 */
    /* JADX WARN: Type inference failed for: r3v4 */
    public int hashCode() {
        int iE = e.e(this.totalCount, Integer.hashCode(this.runningCount) * 31, 31);
        boolean z2 = this.moreButtonVisible;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        return iE + r10;
    }

    public String toString() {
        int i6 = this.runningCount;
        int i10 = this.totalCount;
        return a.n(android.support.v4.media.e.s("LayoutAdjustInfo(runningCount=", i6, ", totalCount=", i10, ", moreButtonVisible="), this.moreButtonVisible, ")");
    }
}

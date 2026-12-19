package com.honeyspace.ui.common;

/* JADX INFO: loaded from: classes2.dex */
public final class CellAndSpan {
    private int cellX;
    private int cellY;
    private int spanX;
    private int spanY;

    public CellAndSpan() {
        this(0, 0, 0, 0, 15, null);
    }

    public static /* synthetic */ CellAndSpan copy$default(CellAndSpan cellAndSpan, int i6, int i10, int i11, int i12, int i13, Object obj) {
        if ((i13 & 1) != 0) {
            i6 = cellAndSpan.cellX;
        }
        if ((i13 & 2) != 0) {
            i10 = cellAndSpan.cellY;
        }
        if ((i13 & 4) != 0) {
            i11 = cellAndSpan.spanX;
        }
        if ((i13 & 8) != 0) {
            i12 = cellAndSpan.spanY;
        }
        return cellAndSpan.copy(i6, i10, i11, i12);
    }

    public final int component1() {
        return this.cellX;
    }

    public final int component2() {
        return this.cellY;
    }

    public final int component3() {
        return this.spanX;
    }

    public final int component4() {
        return this.spanY;
    }

    public final CellAndSpan copy(int i6, int i10, int i11, int i12) {
        return new CellAndSpan(i6, i10, i11, i12);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof CellAndSpan)) {
            return false;
        }
        CellAndSpan cellAndSpan = (CellAndSpan) obj;
        return this.cellX == cellAndSpan.cellX && this.cellY == cellAndSpan.cellY && this.spanX == cellAndSpan.spanX && this.spanY == cellAndSpan.spanY;
    }

    public final int getCellX() {
        return this.cellX;
    }

    public final int getCellY() {
        return this.cellY;
    }

    public final int getSpanX() {
        return this.spanX;
    }

    public final int getSpanY() {
        return this.spanY;
    }

    public int hashCode() {
        return Integer.hashCode(this.spanY) + i4.e.e(this.spanX, i4.e.e(this.cellY, Integer.hashCode(this.cellX) * 31, 31), 31);
    }

    public final void setCellX(int i6) {
        this.cellX = i6;
    }

    public final void setCellY(int i6) {
        this.cellY = i6;
    }

    public final void setSpanX(int i6) {
        this.spanX = i6;
    }

    public final void setSpanY(int i6) {
        this.spanY = i6;
    }

    public String toString() {
        int i6 = this.cellX;
        int i10 = this.cellY;
        int i11 = this.spanX;
        int i12 = this.spanY;
        StringBuilder sbS = android.support.v4.media.e.s("CellAndSpan(cellX=", i6, ", cellY=", i10, ", spanX=");
        sbS.append(i11);
        sbS.append(", spanY=");
        sbS.append(i12);
        sbS.append(")");
        return sbS.toString();
    }

    public CellAndSpan(int i6, int i10, int i11, int i12) {
        this.cellX = i6;
        this.cellY = i10;
        this.spanX = i11;
        this.spanY = i12;
    }

    public /* synthetic */ CellAndSpan(int i6, int i10, int i11, int i12, int i13, kotlin.jvm.internal.f fVar) {
        this((i13 & 1) != 0 ? -1 : i6, (i13 & 2) != 0 ? -1 : i10, (i13 & 4) != 0 ? 1 : i11, (i13 & 8) != 0 ? 1 : i12);
    }
}

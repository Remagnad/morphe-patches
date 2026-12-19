package com.honeyspace.ui.common;

import android.graphics.Rect;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.field.ItemType;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class GridOccupancy implements LogTag {
    private boolean[][] cells;
    private int countX;
    private int countY;
    private final String tag = "GridOccupancy";

    public GridOccupancy(int i6, int i10) {
        this.countX = i6;
        this.countY = i10;
        boolean[][] zArr = new boolean[i6][];
        for (int i11 = 0; i11 < i6; i11++) {
            boolean[] zArr2 = new boolean[i10];
            for (int i12 = 0; i12 < i10; i12++) {
                zArr2[i12] = false;
            }
            zArr[i11] = zArr2;
        }
        this.cells = zArr;
    }

    public static /* synthetic */ boolean findVacantCell$default(GridOccupancy gridOccupancy, int[] iArr, int i6, int i10, int i11, Object obj) {
        if ((i11 & 2) != 0) {
            i6 = 1;
        }
        if ((i11 & 4) != 0) {
            i10 = 1;
        }
        return gridOccupancy.findVacantCell(iArr, i6, i10);
    }

    public static /* synthetic */ boolean isOccupied$default(GridOccupancy gridOccupancy, int i6, int i10, int i11, int i12, int i13, Object obj) {
        if ((i13 & 4) != 0) {
            i11 = 1;
        }
        if ((i13 & 8) != 0) {
            i12 = 1;
        }
        return gridOccupancy.isOccupied(i6, i10, i11, i12);
    }

    public final void clear() {
        markCells(0, 0, this.countX, this.countY, false);
    }

    public final void copyTo(GridOccupancy gridOccupancy) {
        k.m(gridOccupancy, "dest");
        int i6 = this.countX;
        for (int i10 = 0; i10 < i6; i10++) {
            int i11 = this.countY;
            for (int i12 = 0; i12 < i11; i12++) {
                gridOccupancy.cells[i10][i12] = this.cells[i10][i12];
            }
        }
    }

    public final boolean findVacantCell(int[] iArr, int i6, int i10) {
        k.m(iArr, "vacantOut");
        int i11 = 0;
        while (true) {
            int i12 = i11 + i10;
            if (i12 > this.countY) {
                return false;
            }
            int i13 = 0;
            while (true) {
                int i14 = i13 + i6;
                if (i14 <= this.countX) {
                    boolean z2 = !this.cells[i13][i11];
                    for (int i15 = i13; i15 < i14; i15++) {
                        for (int i16 = i11; i16 < i12; i16++) {
                            z2 = z2 && !this.cells[i15][i16];
                            if (!z2) {
                                break;
                            }
                        }
                    }
                    if (z2) {
                        iArr[0] = i13;
                        iArr[1] = i11;
                        return true;
                    }
                    i13++;
                }
            }
            i11++;
        }
    }

    public final boolean[][] getCells() {
        return this.cells;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final boolean isOccupied(int i6, int i10, int i11, int i12) {
        if (i6 < 0 || i10 < 0) {
            StringBuilder sbS = android.support.v4.media.e.s("invalid value cellX=", i6, ", cellY=", i10, ", spanX=");
            sbS.append(i11);
            sbS.append(", spanY=");
            sbS.append(i12);
            LogTagBuildersKt.info(this, sbS.toString());
            return true;
        }
        int i13 = i11 + i6;
        int i14 = i13 - 1;
        if (i14 >= 0 && i14 < this.countX) {
            int i15 = i12 + i10;
            int i16 = i15 - 1;
            if (i16 >= 0 && i16 < this.countY) {
                while (i6 < i13) {
                    for (int i17 = i10; i17 < i15; i17++) {
                        if (this.cells[i6][i17]) {
                            return true;
                        }
                    }
                    i6++;
                }
                return false;
            }
        }
        return true;
    }

    public final void markCells(int i6, int i10, int i11, int i12, boolean z2) {
        if (i6 < 0 || i10 < 0) {
            return;
        }
        for (int i13 = i6; i13 < i6 + i11 && i13 < this.countX; i13++) {
            for (int i14 = i10; i14 < i10 + i12 && i14 < this.countY; i14++) {
                this.cells[i13][i14] = z2;
            }
        }
    }

    public final void setCells(boolean[][] zArr) {
        k.m(zArr, "<set-?>");
        this.cells = zArr;
    }

    public String toString() {
        return android.support.v4.media.e.m("Grid_", this.countX, "x", this.countY);
    }

    public final void markCells(Rect rect, boolean z2) {
        k.m(rect, "r");
        markCells(rect.left, rect.top, rect.width(), rect.height(), z2);
    }

    public final void markCells(CellAndSpan cellAndSpan, boolean z2) {
        k.m(cellAndSpan, "cell");
        markCells(cellAndSpan.getCellX(), cellAndSpan.getCellY(), cellAndSpan.getSpanX(), cellAndSpan.getSpanY(), z2);
    }

    public final void markCells(ItemData itemData, boolean z2) {
        k.m(itemData, ParserConstants.TAG_ITEM);
        if (itemData.getType() == ItemType.APP || itemData.getType() == ItemType.FOLDER || itemData.getType() == ItemType.SHORTCUT || itemData.getType() == ItemType.DEEP_SHORTCUT || itemData.getType() == ItemType.PAIR_APPS) {
            itemData.setSpanX(1);
            itemData.setSpanY(1);
        }
        markCells(itemData.getPositionX(), itemData.getPositionY(), itemData.getSpanX(), itemData.getSpanY(), z2);
    }
}

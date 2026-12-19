package com.honeyspace.ui.common.util;

import android.view.View;
import android.view.ViewGroup;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.CellLayout;
import gi.k;
import java.util.Arrays;
import java.util.function.IntPredicate;
import java.util.stream.IntStream;

/* JADX INFO: loaded from: classes2.dex */
public final class FocusLogic implements LogTag {
    private static final int ALL_APPS_COLUMN = -11;
    public static final int CURRENT_PAGE_FIRST_ITEM = -6;
    public static final int CURRENT_PAGE_LAST_ITEM = -7;
    private static final boolean DEBUG = false;
    private static final int EMPTY = -1;
    public static final int NEXT_PAGE_FIRST_ITEM = -8;
    public static final int NEXT_PAGE_LEFT_COLUMN = -9;
    public static final int NEXT_PAGE_RIGHT_COLUMN = -10;
    public static final int NOOP = -1;
    public static final int PIVOT = 100;
    public static final int PREVIOUS_PAGE_FIRST_ITEM = -3;
    public static final int PREVIOUS_PAGE_LAST_ITEM = -4;
    public static final int PREVIOUS_PAGE_LEFT_COLUMN = -5;
    public static final int PREVIOUS_PAGE_RIGHT_COLUMN = -2;
    public static final FocusLogic INSTANCE = new FocusLogic();
    private static final String tag = "FocusLogic";

    private FocusLogic() {
    }

    private final int[][] createFullMatrix(int i6, int i10) {
        int[][] iArr = new int[i6][];
        for (int i11 = 0; i11 < i6; i11++) {
            iArr[i11] = new int[i10];
        }
        for (int i12 = 0; i12 < i6; i12++) {
            Arrays.fill(iArr[i12], -1);
        }
        return iArr;
    }

    private final int[] findIconIndex(final int i6, int i10, final int i11, final int[][] iArr) {
        int[] iArr2 = {-1, -1};
        int iOrElse = IntStream.range(0, i10 * i11).filter(new IntPredicate() { // from class: com.honeyspace.ui.common.util.d
            @Override // java.util.function.IntPredicate
            public final boolean test(int i12) {
                return FocusLogic.findIconIndex$lambda$3(iArr, i11, i6, i12);
            }
        }).findFirst().orElse(-1);
        if (iOrElse > -1) {
            iArr2[0] = iOrElse / i11;
            iArr2[1] = iOrElse % i11;
        }
        return iArr2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean findIconIndex$lambda$3(int[][] iArr, int i6, int i10, int i11) {
        k.m(iArr, "$matrix");
        return iArr[i11 / i6][i11 % i6] == i10;
    }

    private final int findIconIndexHorizontal(int i6, int i10, int[][] iArr, int i11, int i12, int i13) {
        int iInspectMatrix = -1;
        boolean z2 = false;
        boolean z3 = false;
        for (int i14 = 1; i14 < i10; i14++) {
            int i15 = i14 * i11;
            int i16 = i13 + i15;
            int i17 = i13 - i15;
            int i18 = i12 + i15;
            if (inspectMatrix(i18, i16, i6, i10, iArr) == -11) {
                z2 = true;
            }
            if (inspectMatrix(i18, i17, i6, i10, iArr) == -11) {
                z3 = true;
            }
            int i19 = i18;
            while (true) {
                if (i19 >= 0 && i19 < i6) {
                    int iInspectMatrix2 = inspectMatrix(i19, i16 + ((!z2 || i19 >= i6 + (-1)) ? 0 : i11), i6, i10, iArr);
                    if (iInspectMatrix2 != -1) {
                        return iInspectMatrix2;
                    }
                    iInspectMatrix = inspectMatrix(i19, i17 + ((!z3 || i19 >= i6 + (-1)) ? 0 : -i11), i6, i10, iArr);
                    if (iInspectMatrix != -1) {
                        return iInspectMatrix;
                    }
                    i19 += i11;
                }
            }
        }
        return iInspectMatrix;
    }

    private final int findIconIndexVertical(int i6, int i10, int[][] iArr, int i11, int i12, int i13) {
        int iInspectMatrix = -1;
        boolean z2 = false;
        boolean z3 = false;
        for (int i14 = 1; i14 < i6; i14++) {
            int i15 = i14 * i11;
            int i16 = i12 + i15;
            int i17 = i12 - i15;
            int i18 = i13 + i15;
            if (inspectMatrix(i16, i18, i6, i10, iArr) == -11) {
                z2 = true;
            }
            if (inspectMatrix(i17, i18, i6, i10, iArr) == -11) {
                z3 = true;
            }
            int i19 = i18;
            while (true) {
                if (i19 >= 0 && i19 < i10) {
                    int iInspectMatrix2 = inspectMatrix(i16 + ((!z2 || i19 >= i10 + (-1)) ? 0 : i11), i19, i6, i10, iArr);
                    if (iInspectMatrix2 != -1) {
                        return iInspectMatrix2;
                    }
                    iInspectMatrix = inspectMatrix(i17 + ((!z3 || i19 >= i10 + (-1)) ? 0 : -i11), i19, i6, i10, iArr);
                    if (iInspectMatrix != -1) {
                        return iInspectMatrix;
                    }
                    i19 += i11;
                }
            }
        }
        return iInspectMatrix;
    }

    private final int getDpadLeftIndex(int i6, int i10, boolean z2, int i11) {
        if (!z2 && i11 == -1 && i6 > 0) {
            return -2;
        }
        if (z2 && i11 == -1 && i6 < i10 - 1) {
            return -10;
        }
        return i11;
    }

    private final int getDpadRightIndex(int i6, int i10, boolean z2, int i11) {
        if (!z2 && i11 == -1 && i6 < i10 - 1) {
            return -9;
        }
        if (z2 && i11 == -1 && i6 > 0) {
            return -5;
        }
        return i11;
    }

    private final String getStringIndex(int i6) {
        switch (i6) {
            case -11:
                return "ALL_APPS_COLUMN";
            case -10:
            case -5:
            default:
                return String.valueOf(i6);
            case -9:
                return "NEXT_PAGE_LEFT_COLUMN";
            case -8:
                return "NEXT_PAGE_FIRST";
            case -7:
                return "CURRENT_PAGE_LAST";
            case -6:
                return "CURRENT_PAGE_FIRST";
            case -4:
                return "PREVIOUS_PAGE_LAST";
            case -3:
                return "PREVIOUS_PAGE_FIRST";
            case -2:
                return "PREVIOUS_PAGE_RIGHT_COLUMN";
            case -1:
                return "NOOP";
        }
    }

    private final int handleDpadHorizontal(int i6, int i10, int i11, int[][] iArr, int i12, boolean z2) {
        if (iArr == null) {
            LogTagBuildersKt.errorInfo(this, "Dpad navigation requires a matrix");
            return -1;
        }
        int[] iArrFindIconIndex = findIconIndex(i6, i10, i11, iArr);
        int i13 = iArrFindIconIndex[0];
        int i14 = iArrFindIconIndex[1];
        int i15 = i13 + i12;
        while (true) {
            if (!(i15 >= 0 && i15 < i10)) {
                int iFindIconIndexHorizontal = findIconIndexHorizontal(i10, i11, iArr, i12, i13, i14);
                if (iFindIconIndexHorizontal != -1 || i6 != 100) {
                    return iFindIconIndexHorizontal;
                }
                if (z2) {
                    return i12 < 0 ? -8 : -4;
                }
                return i12 < 0 ? -4 : -8;
            }
            int iInspectMatrix = inspectMatrix(i15, i14, i10, i11, iArr);
            if (iInspectMatrix != -1 && iInspectMatrix != -11) {
                return iInspectMatrix;
            }
            i15 += i12;
        }
    }

    private final int handleDpadVertical(int i6, int i10, int i11, int[][] iArr, int i12) {
        if (iArr == null) {
            LogTagBuildersKt.errorInfo(this, "Dpad navigation requires a matrix");
            return -1;
        }
        int[] iArrFindIconIndex = findIconIndex(i6, i10, i11, iArr);
        int i13 = iArrFindIconIndex[0];
        int i14 = iArrFindIconIndex[1];
        int i15 = i14 + i12;
        while (true) {
            if (!(i15 >= 0 && i15 < i11)) {
                return findIconIndexVertical(i10, i11, iArr, i12, i13, i14);
            }
            int iInspectMatrix = inspectMatrix(i13, i15, i10, i11, iArr);
            if (iInspectMatrix != -1 && iInspectMatrix != -11) {
                return iInspectMatrix;
            }
            i15 += i12;
        }
    }

    private final int handleMoveEnd() {
        return -7;
    }

    private final int handleMoveHome() {
        return -6;
    }

    private final int handlePageDown(int i6, int i10) {
        return i6 < i10 + (-1) ? -8 : -7;
    }

    private final int handlePageUp(int i6) {
        return i6 > 0 ? -3 : -6;
    }

    private final int inspectMatrix(int i6, int i10, int i11, int i12, int[][] iArr) {
        int i13;
        if (!isValid(i6, i10, i11, i12) || (i13 = iArr[i6][i10]) == -1) {
            return -1;
        }
        return i13;
    }

    private final boolean isValid(int i6, int i10, int i11, int i12) {
        return (i6 >= 0 && i6 < i11) && i10 >= 0 && i10 < i12;
    }

    private final void printMatrix(int[][] iArr) {
        LogTagBuildersKt.verbose(this, "\tprintMap:");
        int length = iArr[0].length;
        for (int i6 = 0; i6 < length; i6++) {
            String strJ = "\t\t";
            for (int[] iArr2 : iArr) {
                String str = String.format("%3d", Arrays.copyOf(new Object[]{Integer.valueOf(iArr2[i6])}, 1));
                k.l(str, "format(format, *args)");
                strJ = com.honeyspace.ui.common.parser.a.j(strJ, str);
            }
            LogTagBuildersKt.verbose(this, strJ);
        }
    }

    public final int[][] createSparseMatrix(CellLayout cellLayout) {
        k.m(cellLayout, "layout");
        int cellX = cellLayout.getCellX();
        int cellY = cellLayout.getCellY();
        int[][] iArrCreateFullMatrix = createFullMatrix(cellX, cellY);
        int i6 = 0;
        for (Object obj : k9.a.B(cellLayout)) {
            int i10 = i6 + 1;
            if (i6 < 0) {
                uh.a.k0();
                throw null;
            }
            View view = (View) obj;
            if (view.isFocusable()) {
                ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
                k.k(layoutParams, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams");
                int cellX2 = ((CellLayout.LayoutParams) layoutParams).getCellX();
                ViewGroup.LayoutParams layoutParams2 = view.getLayoutParams();
                k.k(layoutParams2, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams");
                int cellY2 = ((CellLayout.LayoutParams) layoutParams2).getCellY();
                if (cellX2 < cellX && cellY2 < cellY) {
                    iArrCreateFullMatrix[cellX2][cellY2] = i6;
                }
            }
            i6 = i10;
        }
        return iArrCreateFullMatrix;
    }

    public final int[][] createSparseMatrixWithHotseat(CellLayout cellLayout, CellLayout cellLayout2) {
        k.m(cellLayout, "iconLayout");
        k.m(cellLayout2, "hotseatLayout");
        int[][] iArrCreateFullMatrix = createFullMatrix(Math.max(cellLayout2.getCellX(), cellLayout.getCellX()), cellLayout2.getCellY() + cellLayout.getCellY());
        int childCount = cellLayout.getChildCount();
        for (int i6 = 0; i6 < childCount; i6++) {
            View childAt = cellLayout.getChildAt(i6);
            if (childAt.isFocusable()) {
                ViewGroup.LayoutParams layoutParams = childAt.getLayoutParams();
                k.k(layoutParams, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams");
                int cellX = ((CellLayout.LayoutParams) layoutParams).getCellX();
                ViewGroup.LayoutParams layoutParams2 = childAt.getLayoutParams();
                k.k(layoutParams2, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams");
                iArrCreateFullMatrix[cellX][((CellLayout.LayoutParams) layoutParams2).getCellY()] = i6;
            }
        }
        for (int childCount2 = cellLayout2.getChildCount() - 1; -1 < childCount2; childCount2--) {
            ViewGroup.LayoutParams layoutParams3 = cellLayout2.getChildAt(childCount2).getLayoutParams();
            k.k(layoutParams3, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams");
            iArrCreateFullMatrix[((CellLayout.LayoutParams) layoutParams3).getCellX()][cellLayout.getCellY()] = cellLayout.getChildCount() + childCount2;
        }
        return iArrCreateFullMatrix;
    }

    public final int[][] createSparseMatrixWithPivotColumn(CellLayout cellLayout, int i6, int i10) {
        k.m(cellLayout, "iconLayout");
        if (i6 >= cellLayout.getCellX() + 1 || i10 >= cellLayout.getCellY()) {
            return null;
        }
        int[][] iArrCreateFullMatrix = createFullMatrix(cellLayout.getCellX() + 1, cellLayout.getCellY());
        int childCount = cellLayout.getChildCount();
        for (int i11 = 0; i11 < childCount; i11++) {
            View childAt = cellLayout.getChildAt(i11);
            if (childAt.isFocusable()) {
                ViewGroup.LayoutParams layoutParams = childAt.getLayoutParams();
                k.k(layoutParams, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams");
                int cellX = ((CellLayout.LayoutParams) layoutParams).getCellX();
                ViewGroup.LayoutParams layoutParams2 = childAt.getLayoutParams();
                k.k(layoutParams2, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams");
                int cellY = ((CellLayout.LayoutParams) layoutParams2).getCellY();
                if (i6 < 0) {
                    iArrCreateFullMatrix[cellX - i6][cellY] = i11;
                } else {
                    iArrCreateFullMatrix[cellX][cellY] = i11;
                }
            }
        }
        if (i6 < 0) {
            iArrCreateFullMatrix[0][i10] = 100;
        } else {
            iArrCreateFullMatrix[i6][i10] = 100;
        }
        return iArrCreateFullMatrix;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return tag;
    }

    public final int handleKeyEvent(int i6, int[][] iArr, int i10, int i11, int i12, boolean z2) {
        int[] iArr2;
        int length = iArr != null ? iArr.length : -1;
        int length2 = (iArr == null || (iArr2 = iArr[0]) == null) ? -1 : iArr2.length;
        if (i6 == 92) {
            return handlePageUp(i11);
        }
        if (i6 == 93) {
            return handlePageDown(i11, i12);
        }
        if (i6 == 122) {
            return handleMoveHome();
        }
        if (i6 == 123) {
            return handleMoveEnd();
        }
        switch (i6) {
            case 19:
                return handleDpadVertical(i10, length, length2, iArr, -1);
            case 20:
                return handleDpadVertical(i10, length, length2, iArr, 1);
            case 21:
                return getDpadLeftIndex(i11, i12, z2, handleDpadHorizontal(i10, length, length2, iArr, z2 ? 1 : -1, z2));
            case 22:
                return getDpadRightIndex(i11, i12, z2, handleDpadHorizontal(i10, length, length2, iArr, z2 ? -1 : 1, z2));
            default:
                return -1;
        }
    }

    public final boolean shouldConsume(int i6) {
        return i6 == 21 || i6 == 22 || i6 == 19 || i6 == 20 || i6 == 122 || i6 == 123 || i6 == 92 || i6 == 93;
    }
}

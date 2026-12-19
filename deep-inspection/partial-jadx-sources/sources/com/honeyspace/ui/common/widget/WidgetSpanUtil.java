package com.honeyspace.ui.common.widget;

import android.appwidget.AppWidgetProviderInfo;
import android.content.Context;
import android.content.res.Resources;
import android.graphics.Point;
import com.honeyspace.ui.common.R;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class WidgetSpanUtil {
    public static final WidgetSpanUtil INSTANCE = new WidgetSpanUtil();
    private static final Point EASY_GRID = new Point(3, 4);

    private WidgetSpanUtil() {
    }

    /* JADX WARN: Code duplicated, block: B:21:0x0030 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:23:0x0033  */
    /* JADX WARN: Code duplicated, block: B:27:0x0039  */
    private final int[] calculateSpan(int[] iArr, AppWidgetProviderInfo appWidgetProviderInfo, Point point) {
        int i6 = iArr[0];
        int i10 = iArr[1];
        int i11 = appWidgetProviderInfo.targetCellWidth;
        int i12 = appWidgetProviderInfo.targetCellHeight;
        int i13 = point.x;
        int i14 = point.y;
        int[] iArr2 = new int[2];
        if (i6 <= i11 && i11 <= i13) {
            if (i10 <= i12 && i12 <= i14) {
                if (i13 <= i11) {
                    i11 = i13;
                }
                iArr2[0] = i11;
                if (i14 <= i12) {
                    i12 = i14;
                }
                iArr2[1] = i12;
            } else {
                if (i13 <= i6) {
                    i6 = i13;
                }
                iArr2[0] = i6;
                if (i14 <= i10) {
                    i10 = i14;
                }
                iArr2[1] = i10;
            }
        } else {
            if (i13 <= i6) {
                i6 = i13;
            }
            iArr2[0] = i6;
            if (i14 <= i10) {
                i10 = i14;
            }
            iArr2[1] = i10;
        }
        return iArr2;
    }

    private final int getSpanCount(int i6, int i10) {
        int i11 = ((i6 + i10) - 1) / i10;
        if (1 < i11) {
            return i11;
        }
        return 1;
    }

    public final int[] getSpan(Context context, int i6, int i10, Point point, boolean z2) {
        k.m(context, "context");
        k.m(point, "targetGrid");
        Resources resources = context.getResources();
        int dimensionPixelSize = resources.getDimensionPixelSize(R.dimen.min_home_cell_width);
        int dimensionPixelSize2 = resources.getDimensionPixelSize(R.dimen.min_home_cell_height);
        int spanCount = getSpanCount(i6, dimensionPixelSize);
        int spanCount2 = getSpanCount(i10, dimensionPixelSize2);
        boolean z3 = z2 && !isEasyGrid(point);
        int integer = z3 ? resources.getInteger(R.integer.min_home_cell_count_x) : point.x;
        int integer2 = z3 ? resources.getInteger(R.integer.min_home_cell_count_y) : point.y;
        int[] iArr = new int[2];
        if (integer <= spanCount) {
            spanCount = integer;
        }
        iArr[0] = spanCount;
        if (integer2 <= spanCount2) {
            spanCount2 = integer2;
        }
        iArr[1] = spanCount2;
        return iArr;
    }

    public final boolean isEasyGrid(Point point) {
        k.m(point, "homeGrid");
        return k.d(point, EASY_GRID);
    }

    public final boolean isSupportedResizeSpan(Context context, int[] iArr, Point point, AppWidgetProviderInfo appWidgetProviderInfo, int i6, int i10, boolean z2) {
        int iMin;
        int iMin2;
        k.m(context, "context");
        k.m(iArr, "span");
        k.m(point, "targetGrid");
        k.m(appWidgetProviderInfo, "info");
        int[] iArrCalculateSpan = calculateSpan(getSpan(context, appWidgetProviderInfo.minWidth, appWidgetProviderInfo.minHeight, point, false), appWidgetProviderInfo, point);
        if (iArrCalculateSpan[0] == iArr[0] && iArrCalculateSpan[1] == iArr[1]) {
            return true;
        }
        int[] span = getSpan(context, appWidgetProviderInfo.minResizeWidth, appWidgetProviderInfo.minResizeHeight, point, false);
        int[] span2 = getSpan(context, appWidgetProviderInfo.maxResizeWidth, appWidgetProviderInfo.maxResizeHeight, point, false);
        int iMax = Math.max(1, span[0]);
        int iMax2 = Math.max(1, span[1]);
        int i11 = appWidgetProviderInfo.resizeMode;
        boolean z3 = (i11 & 1) != 0;
        boolean z9 = (i11 & 2) != 0;
        if (appWidgetProviderInfo.maxResizeWidth > 0 || !z3) {
            iMin = span2[0];
        } else {
            iMin = z2 ? Math.min(i6, point.x) : point.x;
        }
        if (iMin < iMax) {
            iMin = iMax;
        }
        if (appWidgetProviderInfo.maxResizeHeight > 0 || !z9) {
            iMin2 = span2[1];
        } else {
            iMin2 = z2 ? Math.min(i10, point.y) : point.y;
        }
        if (iMin2 < iMax2) {
            iMin2 = iMax2;
        }
        int i12 = iArr[0];
        if (!(iMax <= i12 && i12 <= iMin)) {
            return false;
        }
        int i13 = iArr[1];
        if (iMax2 <= i13 && i13 <= iMin2) {
            return z3 || z9;
        }
        return false;
    }
}

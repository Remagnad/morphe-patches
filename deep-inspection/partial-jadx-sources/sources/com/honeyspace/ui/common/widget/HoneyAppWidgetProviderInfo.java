package com.honeyspace.ui.common.widget;

import android.appwidget.AppWidgetProviderInfo;
import android.content.ComponentName;
import android.content.Context;
import android.graphics.Point;
import android.os.Parcel;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.trace.TraceUtils;
import gi.k;
import java.util.ArrayList;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class HoneyAppWidgetProviderInfo extends AppWidgetProviderInfo implements LogTag {
    public static final Companion Companion = new Companion(null);
    private int maxSpanX;
    private int maxSpanY;
    private int minSpanX;
    private int minSpanY;
    private int spanX;
    private int spanY;
    public SamsungWidgetSupportedSpans supportedSpans;
    private final String tag;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public final HoneyAppWidgetProviderInfo fromProviderInfo(Context context, AppWidgetProviderInfo appWidgetProviderInfo, Point point) {
            k.m(context, "context");
            k.m(appWidgetProviderInfo, "info");
            k.m(point, "targetGrid");
            return (HoneyAppWidgetProviderInfo) TraceUtils.INSTANCE.setTag("fromProviderInfo", new HoneyAppWidgetProviderInfo$Companion$fromProviderInfo$1(appWidgetProviderInfo, context, point));
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public HoneyAppWidgetProviderInfo(Parcel parcel) {
        super(parcel);
        k.m(parcel, "parcel");
        this.tag = "HoneyAppWidgetProviderInfo";
        this.spanX = 1;
        this.spanY = 1;
        this.minSpanX = 1;
        this.minSpanY = 1;
        this.maxSpanX = 1;
        this.maxSpanY = 1;
    }

    public static /* synthetic */ void initSpans$default(HoneyAppWidgetProviderInfo honeyAppWidgetProviderInfo, Context context, Point point, boolean z2, int i6, Object obj) {
        if ((i6 & 4) != 0) {
            z2 = false;
        }
        honeyAppWidgetProviderInfo.initSpans(context, point, z2);
    }

    private final void setToLargestValidSpanIfNotSupported(Point point) {
        int i6;
        if (getSupportedSpans().isAvailableSize(this.spanX, this.spanY)) {
            return;
        }
        ArrayList<int[]> samsungSupportedSpans = getSupportedSpans().getSamsungSupportedSpans();
        for (int size = samsungSupportedSpans.size() - 1; -1 < size; size--) {
            int[] iArr = samsungSupportedSpans.get(size);
            k.l(iArr, "spanList[index]");
            int[] iArr2 = iArr;
            int i10 = iArr2[0];
            if (i10 <= point.x && (i6 = iArr2[1]) <= point.y) {
                this.spanX = i10;
                this.spanY = i6;
                return;
            }
        }
    }

    private final boolean supportsSingleSpan() {
        return this.supportedSpans != null && getSupportedSpans().getSamsungSupportedSpans().size() == 1;
    }

    private final void updateSpanRangeAndResizeMode() {
        if (this.supportedSpans == null || !getSupportedSpans().isSamsungSupportedSpanExist()) {
            return;
        }
        int[] minimumSpan = getSupportedSpans().getMinimumSpan();
        int[] maximumSpan = getSupportedSpans().getMaximumSpan();
        int i6 = minimumSpan[0];
        this.minSpanX = i6;
        int i10 = minimumSpan[1];
        this.minSpanY = i10;
        int i11 = maximumSpan[0];
        this.maxSpanX = i11;
        int i12 = maximumSpan[1];
        this.maxSpanY = i12;
        if (i11 != i6) {
            ((AppWidgetProviderInfo) this).resizeMode |= 1;
        }
        if (i12 != i10) {
            ((AppWidgetProviderInfo) this).resizeMode |= 2;
        }
    }

    public final boolean canResizeWidgetHorizontally(int i6, int i10) {
        if (supportsSingleSpan()) {
            return false;
        }
        int i11 = ((AppWidgetProviderInfo) this).resizeMode;
        return ((i11 & 1) != 0 && this.minSpanX < i6) || !(i10 == -1 || (i11 & 1) == 0 || i10 >= this.minSpanX);
    }

    public final boolean canResizeWidgetVertically(int i6, int i10) {
        if (supportsSingleSpan()) {
            return false;
        }
        int i11 = ((AppWidgetProviderInfo) this).resizeMode;
        return ((i11 & 2) != 0 && this.minSpanY < i6) || !(i10 == -1 || (i11 & 2) == 0 || i10 >= this.minSpanY);
    }

    public final int getMaxSpanX() {
        return this.maxSpanX;
    }

    public final int getMaxSpanY() {
        return this.maxSpanY;
    }

    public final int getMinSpanX() {
        return this.minSpanX;
    }

    public final int getMinSpanY() {
        return this.minSpanY;
    }

    public final int getSpanX() {
        return this.spanX;
    }

    public final int getSpanY() {
        return this.spanY;
    }

    public final SamsungWidgetSupportedSpans getSupportedSpans() {
        SamsungWidgetSupportedSpans samsungWidgetSupportedSpans = this.supportedSpans;
        if (samsungWidgetSupportedSpans != null) {
            return samsungWidgetSupportedSpans;
        }
        k.Z("supportedSpans");
        throw null;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final void initSpans(Context context, Point point, boolean z2) {
        k.m(context, "context");
        k.m(point, "targetGrid");
        int i6 = point.x;
        int i10 = point.y;
        WidgetSpanUtil widgetSpanUtil = WidgetSpanUtil.INSTANCE;
        int[] span = widgetSpanUtil.getSpan(context, ((AppWidgetProviderInfo) this).minResizeWidth, ((AppWidgetProviderInfo) this).minResizeHeight, point, true);
        boolean z3 = false;
        this.minSpanX = Math.max(1, span[0]);
        this.minSpanY = Math.max(1, span[1]);
        int[] span2 = widgetSpanUtil.getSpan(context, ((AppWidgetProviderInfo) this).maxResizeWidth, ((AppWidgetProviderInfo) this).maxResizeHeight, point, true);
        if (((AppWidgetProviderInfo) this).maxResizeWidth > 0) {
            i6 = span2[0];
        }
        this.maxSpanX = i6;
        if (((AppWidgetProviderInfo) this).maxResizeHeight > 0) {
            i10 = span2[1];
        }
        this.maxSpanY = i10;
        int[] span3 = widgetSpanUtil.getSpan(context, ((AppWidgetProviderInfo) this).minWidth, ((AppWidgetProviderInfo) this).minHeight, point, false);
        this.spanX = span3[0];
        this.spanY = span3[1];
        this.maxSpanX = Math.max(this.maxSpanX, this.minSpanX);
        int iMax = Math.max(this.maxSpanY, this.minSpanY);
        this.maxSpanY = iMax;
        int i11 = this.minSpanX;
        int i12 = this.maxSpanX;
        int i13 = ((AppWidgetProviderInfo) this).targetCellWidth;
        if (i11 <= i13 && i13 <= i12) {
            int i14 = this.minSpanY;
            int i15 = ((AppWidgetProviderInfo) this).targetCellHeight;
            if (i14 <= i15 && i15 <= iMax) {
                z3 = true;
            }
            if (z3) {
                this.spanX = i13;
                this.spanY = i15;
            }
        }
        if (this.supportedSpans == null || z2) {
            SamsungWidgetSupportedSpans samsungWidgetSupportedSpans = new SamsungWidgetSupportedSpans();
            samsungWidgetSupportedSpans.loadSupportedSpans(context, this, point);
            setSupportedSpans(samsungWidgetSupportedSpans);
        }
        setToLargestValidSpanIfNotSupported(point);
        updateSpanRangeAndResizeMode();
        ComponentName componentName = ((AppWidgetProviderInfo) this).provider;
        int i16 = this.minSpanX;
        int i17 = this.minSpanY;
        int i18 = this.maxSpanX;
        int i19 = this.maxSpanY;
        int i20 = this.spanX;
        int i21 = this.spanY;
        StringBuilder sb2 = new StringBuilder("provider : ");
        sb2.append(componentName);
        sb2.append(", minSpanX : ");
        sb2.append(i16);
        sb2.append(", minSpanY : ");
        i4.e.u(sb2, i17, ", maxSpanX: ", i18, ", maxSpanY : ");
        i4.e.u(sb2, i19, ", spanX : ", i20, ", spanY : ");
        sb2.append(i21);
        LogTagBuildersKt.info(this, sb2.toString());
    }

    public final boolean isSpanExpandPossible(Point point, boolean z2, boolean z3) {
        k.m(point, "newGrid");
        if (this.supportedSpans != null) {
            return getSupportedSpans().isExpandPossible(point.x, point.y, z2, z3);
        }
        return true;
    }

    public final void setMaxSpanX(int i6) {
        this.maxSpanX = i6;
    }

    public final void setMaxSpanY(int i6) {
        this.maxSpanY = i6;
    }

    public final void setMinSpanX(int i6) {
        this.minSpanX = i6;
    }

    public final void setMinSpanY(int i6) {
        this.minSpanY = i6;
    }

    public final void setSpanX(int i6) {
        this.spanX = i6;
    }

    public final void setSpanY(int i6) {
        this.spanY = i6;
    }

    public final void setSupportedSpans(SamsungWidgetSupportedSpans samsungWidgetSupportedSpans) {
        k.m(samsungWidgetSupportedSpans, "<set-?>");
        this.supportedSpans = samsungWidgetSupportedSpans;
    }

    public final void updateMaxSpan(Context context, int i6, int i10) {
        k.m(context, "context");
        int[] span = WidgetSpanUtil.INSTANCE.getSpan(context, ((AppWidgetProviderInfo) this).maxResizeWidth, ((AppWidgetProviderInfo) this).maxResizeHeight, new Point(i6, i10), true);
        if (((AppWidgetProviderInfo) this).maxResizeWidth > 0) {
            i6 = span[0];
        }
        this.maxSpanX = i6;
        if (((AppWidgetProviderInfo) this).maxResizeHeight > 0) {
            i10 = span[1];
        }
        this.maxSpanY = i10;
        this.maxSpanX = Math.max(i6, this.minSpanX);
        this.maxSpanY = Math.max(this.maxSpanY, this.minSpanY);
        updateSpanRangeAndResizeMode();
    }
}

package com.honeyspace.ui.common.widget;

import android.appwidget.AppWidgetManager;
import android.content.Context;
import android.graphics.Point;
import android.graphics.Rect;
import android.os.Bundle;
import android.os.Parcelable;
import android.util.Size;
import android.util.SizeF;
import com.honeyspace.common.di.HoneySpaceScoped;
import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.common.utils.SupportedGridStyle;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.R;
import com.honeyspace.ui.common.data.SharedDataConstants;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.common.model.ContainerDataRetriever;
import com.honeyspace.ui.common.trace.TraceUtils;
import dagger.hilt.EntryPoints;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import javax.inject.Inject;
import kotlin.jvm.internal.f;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
@HoneySpaceScoped
public final class WidgetSizeUtil implements LogTag {
    public static final Companion Companion = new Companion(null);
    private static final Point EMPTY_SIZE = new Point();
    private final ContainerDataRetriever containerDataRetriever;
    private final CoverSyncHelper coverSyncHelper;
    private final DeviceStatusSource deviceStatusSource;
    private final HoneySharedData honeySharedData;
    private final PreferenceDataSource preferenceDataSource;
    private final SupportedGridStyle supportedGridStyle;
    private final String tag;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public static /* synthetic */ Rect getDefaultWidgetPadding$default(Companion companion, Context context, float f10, int i6, Object obj) {
            if ((i6 & 2) != 0) {
                f10 = 1.0f;
            }
            return companion.getDefaultWidgetPadding(context, f10);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final Rect getPureWidgetPadding(Context context, float f10) {
            int dimensionPixelSize = (int) (context.getResources().getDimensionPixelSize(ModelFeature.Companion.isTabletModel() ? R.dimen.app_widget_host_view_padding_tablet : R.dimen.app_widget_host_view_padding) * f10);
            return new Rect(dimensionPixelSize, dimensionPixelSize, dimensionPixelSize, dimensionPixelSize);
        }

        public static /* synthetic */ Rect getPureWidgetPadding$default(Companion companion, Context context, float f10, int i6, Object obj) {
            if ((i6 & 2) != 0) {
                f10 = 1.0f;
            }
            return companion.getPureWidgetPadding(context, f10);
        }

        private final int getValue(Context context, int i6, int i10) {
            return (int) context.getResources().getFraction(i6, i10, 1);
        }

        public final Rect getCellGapWidgetPadding(Context context) {
            k.m(context, "context");
            WindowBounds windowBound = ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context), SingletonEntryPoint.class)).getHoneySpaceUtility().getWindowBound(context);
            int value = getValue(context, R.fraction.cell_gap_x_ratio, windowBound.getBaseScreenSize().x) / 2;
            int value2 = getValue(context, R.fraction.cell_gap_y_ratio, windowBound.getBaseScreenSize().y) / 2;
            return new Rect(value, value2, value, value2);
        }

        public final Rect getDefaultWidgetPadding(Context context, float f10) {
            k.m(context, "context");
            Rect pureWidgetPadding = getPureWidgetPadding(context, f10);
            Rect cellGapWidgetPadding = getCellGapWidgetPadding(context);
            return new Rect(pureWidgetPadding.left + cellGapWidgetPadding.left, pureWidgetPadding.top + cellGapWidgetPadding.top, pureWidgetPadding.right + cellGapWidgetPadding.right, pureWidgetPadding.bottom + cellGapWidgetPadding.bottom);
        }

        public final Point getEMPTY_SIZE() {
            return new Point(WidgetSizeUtil.EMPTY_SIZE);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.widget.WidgetSizeUtil$updateWidgetSizeRanges$1, reason: invalid class name */
    public static final class AnonymousClass1 extends kotlin.jvm.internal.k implements um.a {
        final /* synthetic */ Boolean $boostAppWidgetOptionChanged;
        final /* synthetic */ Context $context;
        final /* synthetic */ Point $grid;
        final /* synthetic */ Boolean $ignoreSkipCondition;
        final /* synthetic */ Boolean $needHotseatList;
        final /* synthetic */ int $spanX;
        final /* synthetic */ int $spanY;
        final /* synthetic */ int $widgetId;
        final /* synthetic */ Point $workspaceScreenSize;
        final /* synthetic */ WidgetSizeUtil this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(int i6, WidgetSizeUtil widgetSizeUtil, Boolean bool, Boolean bool2, Context context, int i10, int i11, Point point, Point point2, Boolean bool3) {
            super(0);
            this.$widgetId = i6;
            this.this$0 = widgetSizeUtil;
            this.$boostAppWidgetOptionChanged = bool;
            this.$needHotseatList = bool2;
            this.$context = context;
            this.$spanX = i10;
            this.$spanY = i11;
            this.$grid = point;
            this.$workspaceScreenSize = point2;
            this.$ignoreSkipCondition = bool3;
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m179invoke();
            return n.f17980a;
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m179invoke() {
            if (this.$widgetId <= 0 || k.d(this.this$0.getWorkspaceScreenSize(), WidgetSizeUtil.Companion.getEMPTY_SIZE())) {
                LogTagBuildersKt.info(this.this$0, "Failed to update widget due to invalid data " + this.$widgetId);
                return;
            }
            Boolean bool = this.$boostAppWidgetOptionChanged;
            Boolean bool2 = Boolean.TRUE;
            if (k.d(bool, bool2) && k.d(this.$needHotseatList, Boolean.FALSE)) {
                LogTagBuildersKt.info(this.this$0, "AppWidgetOptionChanged has been sent already " + this.$widgetId);
                return;
            }
            ArrayList<String> hotseatAppList = k.d(this.$needHotseatList, bool2) ? this.this$0.getHotseatAppList() : null;
            AppWidgetManager appWidgetManager = AppWidgetManager.getInstance(this.$context);
            Bundle widgetSizeOptions = this.this$0.getWidgetSizeOptions(this.$context, this.$spanX, this.$spanY, this.$grid, hotseatAppList, this.$workspaceScreenSize);
            if (k.d(this.$ignoreSkipCondition, Boolean.FALSE)) {
                WidgetSizeUtil widgetSizeUtil = this.this$0;
                Bundle appWidgetOptions = appWidgetManager.getAppWidgetOptions(this.$widgetId);
                k.l(appWidgetOptions, "widgetManager.getAppWidgetOptions(widgetId)");
                if (widgetSizeUtil.isBundleUpdateSkipCondition(widgetSizeOptions, appWidgetOptions, hotseatAppList)) {
                    LogTagBuildersKt.info(this.this$0, "isBundleUpdateSkipCondition " + this.$widgetId);
                    return;
                }
            }
            appWidgetManager.updateAppWidgetOptions(this.$widgetId, widgetSizeOptions);
            this.this$0.printWidgetSize(this.$widgetId, this.$context, this.$spanX, this.$spanY, widgetSizeOptions);
        }
    }

    @Inject
    public WidgetSizeUtil(HoneySharedData honeySharedData, PreferenceDataSource preferenceDataSource, CoverSyncHelper coverSyncHelper, DeviceStatusSource deviceStatusSource, ContainerDataRetriever containerDataRetriever, SupportedGridStyle supportedGridStyle) {
        k.m(honeySharedData, "honeySharedData");
        k.m(preferenceDataSource, "preferenceDataSource");
        k.m(coverSyncHelper, "coverSyncHelper");
        k.m(deviceStatusSource, "deviceStatusSource");
        k.m(containerDataRetriever, "containerDataRetriever");
        k.m(supportedGridStyle, "supportedGridStyle");
        this.honeySharedData = honeySharedData;
        this.preferenceDataSource = preferenceDataSource;
        this.coverSyncHelper = coverSyncHelper;
        this.deviceStatusSource = deviceStatusSource;
        this.containerDataRetriever = containerDataRetriever;
        this.supportedGridStyle = supportedGridStyle;
        this.tag = "WidgetSizeUtil";
    }

    private final void addBasicOptions(Bundle bundle, Rect rect, ArrayList<SizeF> arrayList) {
        bundle.putInt("appWidgetMinWidth", rect.left);
        bundle.putInt("appWidgetMinHeight", rect.top);
        bundle.putInt("appWidgetMaxWidth", rect.right);
        bundle.putInt("appWidgetMaxHeight", rect.bottom);
        bundle.putParcelableArrayList("appWidgetSizes", arrayList);
    }

    private final void addCurrentOrientationOptions(Bundle bundle, Context context) {
        bundle.putInt("hsCurrentOrientation", context.getResources().getConfiguration().orientation);
    }

    private final void addExtraWidgetOptions(Bundle bundle, Context context, int i6, int i10, Point point, Point point2, ArrayList<String> arrayList) {
        bundle.putInt("semAppWidgetColumnSpan", i6);
        bundle.putInt("semAppWidgetRowSpan", i10);
        bundle.putInt(WidgetManagerHelper.OPTION_APPWIDGET_DEFAULT_CELL_HEIGHT, getDefaultCellHeightDp(context, point, point2));
        bundle.putInt(WidgetManagerHelper.OPTION_APPWIDGET_DARK_MODE_STATUS, context.getResources().getConfiguration().uiMode & 48);
        bundle.putParcelable(WidgetManagerHelper.OPTION_APPWIDGET_HOME_GRID, point2);
        if (arrayList != null) {
            bundle.putStringArrayList("hsHotseatList", arrayList);
        }
    }

    private final void addForcedOrientationOptions(Bundle bundle, Context context) {
        if (ModelFeature.Companion.isFoldModel() && this.coverSyncHelper.isCoverMainSyncEnabled() && ContextExtensionKt.isMainDisplay(context)) {
            bundle.putInt("hsForcedOrientation", 1);
        } else {
            bundle.putInt("hsForcedOrientation", 0);
        }
    }

    private final void addOneByOneWidgetOptions(Bundle bundle, Context context, Point point, ResizeResult resizeResult, Point point2) {
        int i6;
        int i10;
        int i11;
        IconStyle workspaceIconStyle = getWorkspaceIconStyle();
        if (workspaceIconStyle == null) {
            return;
        }
        float scaleToResize = resizeResult.getScaleToResize() > 0.0f ? 1.0f / resizeResult.getScaleToResize() : 1.0f;
        int homeCellHeightDp = getHomeCellHeightDp(point, point2);
        float textSize = workspaceIconStyle.getTextSize() * context.getResources().getDisplayMetrics().density;
        int iAdjustResizePx = adjustResizePx(workspaceIconStyle.getIconSize(), scaleToResize);
        boolean z2 = workspaceIconStyle.getOrientation() == 1;
        Companion companion = Companion;
        Rect cellGapWidgetPadding = companion.getCellGapWidgetPadding(context);
        Rect paddingForIcon = IconView.Companion.getPaddingForIcon(context, homeCellHeightDp, workspaceIconStyle, textSize);
        if (z2) {
            i6 = paddingForIcon.left;
            i10 = cellGapWidgetPadding.left;
        } else {
            i6 = paddingForIcon.top;
            i10 = cellGapWidgetPadding.top;
        }
        int iAdjustResizePx2 = adjustResizePx(i6 - i10, scaleToResize);
        Rect pureWidgetPadding = companion.getPureWidgetPadding(context, scaleToResize);
        bundle.putParcelable("hsWidgetTotalPadding", pureWidgetPadding);
        int iAdjustResizePx3 = pureWidgetPadding.left + adjustResizePx(context.getResources().getDimensionPixelSize(R.dimen.one_by_one_widget_top_padding_threshold), scaleToResize);
        if (!z2 && iAdjustResizePx2 < iAdjustResizePx3 && iAdjustResizePx > (i11 = iAdjustResizePx3 - iAdjustResizePx2)) {
            iAdjustResizePx -= i11;
            iAdjustResizePx2 = iAdjustResizePx3;
        }
        bundle.putInt("hsIconSize", iAdjustResizePx);
        bundle.putInt("hsNaiveIconSize", workspaceIconStyle.getIconSize());
        bundle.putInt("hsTextPadding", adjustResizePx(workspaceIconStyle.getDrawablePadding(), scaleToResize));
        bundle.putInt("hsTextSize", adjustResizePx((int) textSize, scaleToResize));
        bundle.putBoolean("hsIsHorizontalIcon", z2);
        bundle.putInt("hsTextMaxLine", workspaceIconStyle.getMaxLine());
        bundle.putInt("hsIconPadding", iAdjustResizePx2);
        bundle.putInt("hsCellXGap", 0);
    }

    private final int adjustResizePx(int i6, float f10) {
        return f10 < 0.0f ? i6 : (int) (i6 * f10);
    }

    public static /* synthetic */ ResizeResult calculateWidgetSize$default(WidgetSizeUtil widgetSizeUtil, int i6, int i10, int i11, int i12, Point point, int i13, Object obj) {
        if ((i13 & 16) != 0) {
            point = widgetSizeUtil.getWorkspaceScreenSize();
        }
        return widgetSizeUtil.calculateWidgetSize(i6, i10, i11, i12, point);
    }

    private final Point getCellSize(Point point, Point point2) {
        return new Point(point.x / point2.x, point.y / point2.y);
    }

    private final int getDarkMode(Bundle bundle) {
        return bundle.getInt(WidgetManagerHelper.OPTION_APPWIDGET_DARK_MODE_STATUS);
    }

    private final int getDefaultCellHeightDp(Context context, Point point, Point point2) {
        Rect cellGapWidgetPadding = Companion.getCellGapWidgetPadding(context);
        return ((point.y / point2.y) - cellGapWidgetPadding.top) - cellGapWidgetPadding.bottom;
    }

    private final Point getGridFromRepository(boolean z2) {
        if (!ModelFeature.Companion.isFoldModel() || (!this.deviceStatusSource.isCoverState(z2) && !this.coverSyncHelper.isCoverSyncedDisplay(z2))) {
            return new Point(this.preferenceDataSource.getWorkspaceCellX().getValue().intValue(), this.preferenceDataSource.getWorkspaceCellY().getValue().intValue());
        }
        StateFlow<Integer> workspaceCellXForCover = this.preferenceDataSource.getWorkspaceCellXForCover();
        int iIntValue = workspaceCellXForCover != null ? workspaceCellXForCover.getValue().intValue() : this.preferenceDataSource.getWorkspaceCellX().getValue().intValue();
        StateFlow<Integer> workspaceCellYForCover = this.preferenceDataSource.getWorkspaceCellYForCover();
        return new Point(iIntValue, workspaceCellYForCover != null ? workspaceCellYForCover.getValue().intValue() : this.preferenceDataSource.getWorkspaceCellY().getValue().intValue());
    }

    public static /* synthetic */ Point getGridFromRepository$default(WidgetSizeUtil widgetSizeUtil, boolean z2, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            z2 = false;
        }
        return widgetSizeUtil.getGridFromRepository(z2);
    }

    private final float getHeightFraction(Context context, int i6) {
        return context.getResources().getFraction(i6, context.getResources().getDisplayMetrics().heightPixels, 1);
    }

    private final int getHomeCellHeightDp(Point point, Point point2) {
        return point.y / point2.y;
    }

    private final Parcelable getHomeGrid(Bundle bundle) {
        return (Parcelable) bundle.getParcelable(WidgetManagerHelper.OPTION_APPWIDGET_HOME_GRID, Parcelable.class);
    }

    private final ArrayList<String> getHotseatList(Bundle bundle) {
        return bundle.getParcelableArrayList("hsHotseatList", String.class);
    }

    private final Rect getMinMaxSizes(List<SizeF> list) {
        if (list.isEmpty()) {
            return new Rect();
        }
        SizeF sizeF = list.get(0);
        Rect rect = new Rect((int) sizeF.getWidth(), (int) sizeF.getHeight(), (int) sizeF.getWidth(), (int) sizeF.getHeight());
        int size = list.size();
        for (int i6 = 1; i6 < size; i6++) {
            rect.union((int) list.get(i6).getWidth(), (int) list.get(i6).getHeight());
        }
        return rect;
    }

    private final Size getRequiredWidgetSize(int i6, int i10, Point point) {
        Size defaultCellSize = getDefaultCellSize(point);
        return new Size(defaultCellSize.getWidth() * i6, defaultCellSize.getHeight() * i10);
    }

    private final int getTextSize(Bundle bundle) {
        return bundle.getInt("hsTextSize");
    }

    private final ArrayList<SizeF> getWidgetPaddedSizes(Context context, int i6, int i10, Point point, ResizeResult resizeResult, Point point2) {
        Rect rect = new Rect();
        ArrayList<SizeF> arrayList = new ArrayList<>(2);
        float f10 = context.getResources().getDisplayMetrics().density;
        Size widgetSizePx$default = getWidgetSizePx$default(this, i6, i10, point, point2, false, 16, null);
        ResizeResult resizeResultCalculateWidgetSize = calculateWidgetSize(i6, i10, widgetSizePx$default.getWidth(), widgetSizePx$default.getHeight(), point);
        resizeResult.setScaleToResize(resizeResultCalculateWidgetSize.getScaleToResize());
        rect.set(Companion.getDefaultWidgetPadding(context, resizeResult.getScaleToResize()));
        Size size = new Size(resizeResultCalculateWidgetSize.getWidth() - ((int) ((rect.left + rect.right) / resizeResultCalculateWidgetSize.getScaleToResize())), resizeResultCalculateWidgetSize.getHeight() - ((int) ((rect.top + rect.bottom) / resizeResultCalculateWidgetSize.getScaleToResize())));
        arrayList.add(new SizeF(size.getWidth() / f10, size.getHeight() / f10));
        printWidgetPaddedSizes(context, arrayList, size, resizeResultCalculateWidgetSize);
        return arrayList;
    }

    private final ArrayList<SizeF> getWidgetSize(Bundle bundle) {
        return bundle.getParcelableArrayList("appWidgetSizes", SizeF.class);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ Bundle getWidgetSizeOptions$default(WidgetSizeUtil widgetSizeUtil, Context context, int i6, int i10, Point point, ArrayList arrayList, Point point2, int i11, Object obj) {
        if ((i11 & 8) != 0) {
            point = Companion.getEMPTY_SIZE();
        }
        return widgetSizeUtil.getWidgetSizeOptions(context, i6, i10, point, (i11 & 16) != 0 ? null : arrayList, (i11 & 32) != 0 ? null : point2);
    }

    public static /* synthetic */ Size getWidgetSizePx$default(WidgetSizeUtil widgetSizeUtil, int i6, int i10, Point point, Point point2, boolean z2, int i11, Object obj) {
        if ((i11 & 8) != 0) {
            point2 = Companion.getEMPTY_SIZE();
        }
        Point point3 = point2;
        if ((i11 & 16) != 0) {
            z2 = false;
        }
        return widgetSizeUtil.getWidgetSizePx(i6, i10, point, point3, z2);
    }

    private final float getWidthFraction(Context context, int i6) {
        return context.getResources().getFraction(i6, context.getResources().getDisplayMetrics().widthPixels, 1);
    }

    private final boolean hasSameContents(ArrayList<String> arrayList, ArrayList<String> arrayList2) {
        return arrayList2 != null && arrayList.containsAll(arrayList2) && arrayList2.containsAll(arrayList);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean isBundleUpdateSkipCondition(Bundle bundle, Bundle bundle2, ArrayList<String> arrayList) {
        if (!k.d(getWidgetSize(bundle), getWidgetSize(bundle2)) || getDarkMode(bundle) != getDarkMode(bundle2) || getTextSize(bundle) != getTextSize(bundle2) || !k.d(getHomeGrid(bundle), getHomeGrid(bundle2))) {
            return false;
        }
        if (arrayList != null) {
            ArrayList<String> hotseatList = getHotseatList(bundle);
            if (hotseatList != null && hasSameContents(hotseatList, getHotseatList(bundle2))) {
                return false;
            }
        }
        return true;
    }

    private final void printWidgetPaddedSizes(Context context, ArrayList<SizeF> arrayList, Size size, ResizeResult resizeResult) {
        StringBuilder sb2 = new StringBuilder("printWidgetPaddedSizes, availableWidthPx : ");
        sb2.append(context.getResources().getDisplayMetrics().widthPixels);
        sb2.append(", availableHeightPx : ");
        sb2.append(context.getResources().getDisplayMetrics().heightPixels);
        sb2.append(", widgetSizePx.getWidth : ");
        sb2.append(size.getWidth());
        sb2.append(", widgetSizePx.getHeight : ");
        sb2.append(size.getHeight());
        sb2.append(", result.width : ");
        sb2.append(resizeResult.getWidth());
        sb2.append(", result.height : ");
        sb2.append(resizeResult.getHeight());
        sb2.append(", result.scaleToResize : ");
        sb2.append(resizeResult.getScaleToResize());
        sb2.append(", sizes : ");
        sb2.append(arrayList.get(0));
        sb2.append(", getConfiguration : ");
        sb2.append(context.getResources().getConfiguration());
        LogTagBuildersKt.info(this, "printWidgetPaddedSizes : " + ((Object) sb2));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void printWidgetSize(int i6, Context context, int i10, int i11, Bundle bundle) {
        Rect rect = new Rect(bundle.getInt("appWidgetMinWidth"), bundle.getInt("appWidgetMinHeight"), bundle.getInt("appWidgetMaxWidth"), bundle.getInt("appWidgetMaxHeight"));
        Point point = (Point) bundle.getParcelable(WidgetManagerHelper.OPTION_APPWIDGET_HOME_GRID, Point.class);
        StringBuilder sbS = android.support.v4.media.e.s("printWidgetSize, spanX: ", i10, ", spanY: ", i11, ", widgetId: ");
        sbS.append(i6);
        sbS.append(", ");
        sbS.append(rect);
        if (point != null) {
            sbS.append(", column: ");
            sbS.append(point.x);
            sbS.append(", row: ");
            sbS.append(point.y);
        }
        LogTagBuildersKt.info(this, "printWidgetSize : " + ((Object) sbS) + ", density : " + context.getResources().getDisplayMetrics().density);
    }

    public final ResizeResult calculateWidgetSize(int i6, int i10, int i11, int i12, Point point) {
        k.m(point, SharedDataConstants.WORKSPACE_SIZE_KEY);
        ResizeResult resizeResult = new ResizeResult(0, 0, 0.0f, 7, null);
        resizeResult.setScaleToResize(1.0f);
        resizeResult.setWidth(i11);
        resizeResult.setHeight(i12);
        if (this.preferenceDataSource.getHomeUp().getWorkspaceGrid().getValue().getDisableWidgetResize() && (this.preferenceDataSource.getHomeUp().getEnabled().getValue().getEnabled() || !this.supportedGridStyle.getCurrentHomeSupportedGridList().contains(getWorkspaceCurrentGrid()))) {
            return resizeResult;
        }
        Size requiredWidgetSize = getRequiredWidgetSize(i6, i10, point);
        resizeResult.setScaleToResize(Float.min(i11 < requiredWidgetSize.getWidth() ? i11 / requiredWidgetSize.getWidth() : 1.0f, i12 < requiredWidgetSize.getHeight() ? i12 / requiredWidgetSize.getHeight() : 1.0f));
        resizeResult.setWidth((int) (i11 / resizeResult.getScaleToResize()));
        resizeResult.setHeight((int) (i12 / resizeResult.getScaleToResize()));
        return resizeResult;
    }

    public final Size getDefaultCellSize(Point point) {
        k.m(point, SharedDataConstants.WORKSPACE_SIZE_KEY);
        return new Size(point.x / ((ModelFeature.Companion.isTabletModel() || DeviceStatusSource.DefaultImpls.isMainState$default(this.deviceStatusSource, false, 1, null)) ? 8 : 5), point.y / 5);
    }

    public final ArrayList<String> getHotseatAppList() {
        ArrayList<String> arrayList = new ArrayList<>();
        Iterator it = ContainerDataRetriever.getAppItems$default(this.containerDataRetriever, HoneyType.HOTSEAT.getType(), null, false, 2, null).iterator();
        while (it.hasNext()) {
            arrayList.add(((ComponentKey) it.next()).getPackageName());
        }
        return arrayList;
    }

    public final Size getShortCutItemSizePx(Context context) {
        k.m(context, "context");
        int dimensionPixelSize = (context.getResources().getDimensionPixelSize(R.dimen.widget_preview_shortcut_padding) * 2) + 150;
        return new Size(dimensionPixelSize, dimensionPixelSize);
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final Size getWidgetItemSizePx(int i6, int i10) {
        Size widgetSizePx$default = getWidgetSizePx$default(this, i6, i10, getWorkspaceScreenSize(), null, false, 24, null);
        ResizeResult resizeResultCalculateWidgetSize = calculateWidgetSize(i6, i10, widgetSizePx$default.getWidth(), widgetSizePx$default.getHeight(), getWorkspaceScreenSize());
        return new Size((int) (resizeResultCalculateWidgetSize.getWidth() / resizeResultCalculateWidgetSize.getScaleToResize()), (int) (resizeResultCalculateWidgetSize.getHeight() / resizeResultCalculateWidgetSize.getScaleToResize()));
    }

    public final ResizeResult getWidgetResizeResult(int i6, int i10) {
        Size widgetSizePx$default = getWidgetSizePx$default(this, i6, i10, getWorkspaceScreenSize(), getWorkspaceCurrentGrid(), false, 16, null);
        return calculateWidgetSize$default(this, i6, i10, widgetSizePx$default.getWidth(), widgetSizePx$default.getHeight(), null, 16, null);
    }

    public final Bundle getWidgetSizeOptions(Context context, int i6, int i10, Point point, ArrayList<String> arrayList, Point point2) {
        k.m(context, "context");
        k.m(point, "grid");
        ResizeResult resizeResult = new ResizeResult(0, 0, 0.0f, 7, null);
        Point workspaceScreenSize = point2 == null ? getWorkspaceScreenSize() : point2;
        ArrayList<SizeF> widgetPaddedSizes = getWidgetPaddedSizes(context, i6, i10, workspaceScreenSize, resizeResult, point);
        Rect minMaxSizes = getMinMaxSizes(widgetPaddedSizes);
        Bundle bundle = new Bundle();
        Point gridFromRepository$default = k.d(point, Companion.getEMPTY_SIZE()) ? getGridFromRepository$default(this, false, 1, null) : point;
        addBasicOptions(bundle, minMaxSizes, widgetPaddedSizes);
        addExtraWidgetOptions(bundle, context, i6, i10, workspaceScreenSize, gridFromRepository$default, arrayList);
        addOneByOneWidgetOptions(bundle, context, workspaceScreenSize, resizeResult, gridFromRepository$default);
        addForcedOrientationOptions(bundle, context);
        addCurrentOrientationOptions(bundle, context);
        return bundle;
    }

    public final Size getWidgetSizePx(int i6, int i10, Point point, Point point2, boolean z2) {
        k.m(point, SharedDataConstants.WORKSPACE_SIZE_KEY);
        k.m(point2, "grid");
        Point point3 = new Point(point2);
        if (k.d(point3, Companion.getEMPTY_SIZE())) {
            Point gridFromRepository = getGridFromRepository(z2);
            point3.x = gridFromRepository.x;
            point3.y = gridFromRepository.y;
        }
        Point cellSize = getCellSize(point, point3);
        return new Size(i6 * cellSize.x, i10 * cellSize.y);
    }

    public final Point getWorkspaceCurrentGrid() {
        Bundle bundle;
        MutableStateFlow state = HoneySharedDataKt.getState(this.honeySharedData, SharedDataConstants.WORKSPACE_SHARED_STATE);
        Parcelable parcelable = (state == null || (bundle = (Bundle) state.getValue()) == null) ? null : (Parcelable) bundle.getParcelable(SharedDataConstants.WORKSPACE_CURRENT_GRID_KEY, Parcelable.class);
        Point point = parcelable instanceof Point ? (Point) parcelable : null;
        return point == null ? getGridFromRepository$default(this, false, 1, null) : point;
    }

    public final IconStyle getWorkspaceIconStyle() {
        MutableStateFlow state = HoneySharedDataKt.getState(this.honeySharedData, SharedDataConstants.WORKSPACE_ICON_STYLE);
        if (state != null) {
            return (IconStyle) state.getValue();
        }
        return null;
    }

    public final Point getWorkspaceScreenSize() {
        Bundle bundle;
        MutableStateFlow state = HoneySharedDataKt.getState(this.honeySharedData, SharedDataConstants.WORKSPACE_SHARED_STATE);
        Parcelable parcelable = (state == null || (bundle = (Bundle) state.getValue()) == null) ? null : (Parcelable) bundle.getParcelable(SharedDataConstants.WORKSPACE_SIZE_KEY, Parcelable.class);
        Point point = parcelable instanceof Point ? (Point) parcelable : null;
        return point == null ? Companion.getEMPTY_SIZE() : point;
    }

    public final void updateHotseatBundle(Context context, ArrayList<Integer> arrayList) {
        k.m(context, "context");
        k.m(arrayList, "widgetIds");
        AppWidgetManager appWidgetManager = AppWidgetManager.getInstance(context);
        ArrayList<String> hotseatAppList = getHotseatAppList();
        Iterator<T> it = arrayList.iterator();
        while (it.hasNext()) {
            int iIntValue = ((Number) it.next()).intValue();
            Bundle appWidgetOptions = appWidgetManager.getAppWidgetOptions(iIntValue);
            k.l(appWidgetOptions, "bundle");
            ArrayList<String> hotseatList = getHotseatList(appWidgetOptions);
            boolean z2 = false;
            if (hotseatList != null && hasSameContents(hotseatList, hotseatAppList)) {
                z2 = true;
            }
            if (!z2) {
                appWidgetOptions.putStringArrayList("hsHotseatList", hotseatAppList);
                appWidgetManager.updateAppWidgetOptions(iIntValue, appWidgetOptions);
            }
        }
    }

    public final void updateWidgetSizeRanges(int i6, Context context, int i10, int i11, Point point, Boolean bool, Boolean bool2, Boolean bool3, Point point2) {
        k.m(context, "context");
        k.m(point, "grid");
        TraceUtils.INSTANCE.setTag("updateWidgetSizeRanges", new AnonymousClass1(i6, this, bool3, bool, context, i10, i11, point, point2, bool2));
    }
}

package com.honeyspace.ui.honeypots.widgetlist.viewmodel;

import android.appwidget.AppWidgetProviderInfo;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Point;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.icu.number.NumberFormatter;
import android.os.LocaleList;
import android.util.Size;
import androidx.lifecycle.ViewModel;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.common.utils.IconBaseInfo;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.ui.common.widget.BadgeIconProviderUtils;
import com.honeyspace.ui.common.widget.BaseData;
import com.honeyspace.ui.common.widget.BitmapRenderer;
import com.honeyspace.ui.common.widget.SamsungWidgetSupportedSpans;
import com.honeyspace.ui.common.widget.ShortcutData;
import com.honeyspace.ui.common.widget.WidgetData;
import com.honeyspace.ui.common.widget.WidgetSizeUtil;
import com.honeyspace.ui.common.widget.WidgetSpanUtil;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import hf.d;
import java.util.Locale;
import javax.inject.Inject;
import k9.a;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class WidgetExpandViewModel extends ViewModel implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f7410e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final PreferenceDataSource f7411h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final WidgetSizeUtil f7412i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final SamsungWidgetSupportedSpans f7413j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final CoverSyncHelper f7414k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final BadgeIconProviderUtils f7415l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final String f7416m;

    @Inject
    public WidgetExpandViewModel(@ApplicationContext Context context, PreferenceDataSource preferenceDataSource, WidgetSizeUtil widgetSizeUtil, SamsungWidgetSupportedSpans samsungWidgetSupportedSpans, CoverSyncHelper coverSyncHelper, BadgeIconProviderUtils badgeIconProviderUtils) {
        k.m(context, "context");
        k.m(preferenceDataSource, "preferenceSettings");
        k.m(widgetSizeUtil, "widgetSizeUtil");
        k.m(samsungWidgetSupportedSpans, "samsungWidgetSupportedSpans");
        k.m(coverSyncHelper, "coverSyncHelper");
        k.m(badgeIconProviderUtils, "badgeIconProvider");
        this.f7410e = context;
        this.f7411h = preferenceDataSource;
        this.f7412i = widgetSizeUtil;
        this.f7413j = samsungWidgetSupportedSpans;
        this.f7414k = coverSyncHelper;
        this.f7415l = badgeIconProviderUtils;
        this.f7416m = "WidgetExpandViewModel";
    }

    public static final Drawable a(WidgetExpandViewModel widgetExpandViewModel, ShortcutData shortcutData) {
        widgetExpandViewModel.getClass();
        return shortcutData.getActivityInfo().semGetBadgedIconForIconTray(IconBaseInfo.INSTANCE.getIconDensity());
    }

    public final BitmapDrawable b(Drawable drawable, Drawable drawable2) {
        Bitmap bitmapV0 = a.v0(drawable, 0, 0, 7);
        Bitmap bitmapV1 = a.v0(drawable2, 0, 0, 7);
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(bitmapV0.getWidth(), bitmapV0.getHeight(), Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(bitmapCreateBitmap);
        drawable.setBounds(0, 0, bitmapV0.getWidth(), bitmapV0.getHeight());
        drawable.draw(canvas);
        int width = bitmapV0.getWidth() - bitmapV1.getWidth();
        int height = bitmapV0.getHeight() - bitmapV1.getHeight();
        drawable2.setBounds(width, height, bitmapV1.getWidth() + width, bitmapV1.getHeight() + height);
        drawable2.draw(canvas);
        return new BitmapDrawable(this.f7410e.getResources(), bitmapCreateBitmap);
    }

    public final CharSequence c(WidgetData widgetData) {
        StateFlow<Integer> workspaceCellYForCover;
        StateFlow<Integer> workspaceCellXForCover;
        if (!k.d(widgetData.getSpan(), BaseData.UNLOADED_SPAN)) {
            return widgetData.getSpan();
        }
        CoverSyncHelper coverSyncHelper = this.f7414k;
        DisplayType currentDisplay$default = CoverSyncHelper.getCurrentDisplay$default(coverSyncHelper, false, 1, null);
        DisplayType displayType = DisplayType.COVER;
        PreferenceDataSource preferenceDataSource = this.f7411h;
        int iIntValue = (currentDisplay$default != displayType || (workspaceCellXForCover = preferenceDataSource.getWorkspaceCellXForCover()) == null) ? preferenceDataSource.getWorkspaceCellX().getValue().intValue() : workspaceCellXForCover.getValue().intValue();
        int iIntValue2 = (CoverSyncHelper.getCurrentDisplay$default(coverSyncHelper, false, 1, null) != displayType || (workspaceCellYForCover = preferenceDataSource.getWorkspaceCellYForCover()) == null) ? preferenceDataSource.getWorkspaceCellY().getValue().intValue() : workspaceCellYForCover.getValue().intValue();
        AppWidgetProviderInfo providerInfo = widgetData.getProviderInfo();
        Point point = new Point(iIntValue, iIntValue2);
        SamsungWidgetSupportedSpans samsungWidgetSupportedSpans = this.f7413j;
        samsungWidgetSupportedSpans.loadSupportedSpans(this.f7410e, providerInfo, point);
        int[] span = WidgetSpanUtil.INSTANCE.getSpan(this.f7410e, widgetData.getProviderInfo().minWidth, widgetData.getProviderInfo().minHeight, new Point(iIntValue, iIntValue2), false);
        int i6 = widgetData.getProviderInfo().targetCellWidth;
        int i10 = widgetData.getProviderInfo().targetCellHeight;
        if (span[0] <= i6 && i6 <= iIntValue) {
            if (span[1] <= i10 && i10 <= iIntValue2) {
                span[0] = i6;
                span[1] = i10;
            }
        }
        if (!samsungWidgetSupportedSpans.isAvailableSize(span[0], span[1])) {
            int[] supportedSpans = samsungWidgetSupportedSpans.getSupportedSpans(iIntValue, iIntValue2);
            if (supportedSpans[0] > 0 && supportedSpans[1] > 0) {
                span = supportedSpans;
            }
        }
        return span[0] + "x" + span[1];
    }

    public final BitmapDrawable d(WidgetData widgetData) {
        AppWidgetProviderInfo providerInfo = widgetData.getProviderInfo();
        CharSequence charSequenceC = c(widgetData);
        int iU = tm.a.u(charSequenceC.charAt(0));
        int iU2 = tm.a.u(charSequenceC.charAt(2));
        WidgetSizeUtil widgetSizeUtil = this.f7412i;
        Size widgetSizePx$default = WidgetSizeUtil.getWidgetSizePx$default(widgetSizeUtil, iU, iU2, widgetSizeUtil.getWorkspaceScreenSize(), null, false, 24, null);
        int width = widgetSizePx$default.getWidth();
        int height = widgetSizePx$default.getHeight();
        return new BitmapDrawable(this.f7410e.getResources(), BitmapRenderer.Companion.createHardwareBitmap(width, height, new d(width, height, this, providerInfo, iU, iU2)).copy(Bitmap.Config.ARGB_8888, false));
    }

    public final String e(int i6) {
        Locale locale = LocaleList.getDefault().get(0);
        k.l(locale, "getDefault().get(0)");
        String string = NumberFormatter.withLocale(locale).format(Integer.valueOf(i6)).toString();
        k.l(string, "withLocale(locale()).format(number).toString()");
        return string;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f7416m;
    }
}

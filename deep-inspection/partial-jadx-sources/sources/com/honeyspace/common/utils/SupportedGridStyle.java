package com.honeyspace.common.utils;

import android.content.Context;
import android.graphics.Point;
import android.icu.number.NumberFormatter;
import android.util.DisplayMetrics;
import android.view.Display;
import android.view.WindowManager;
import com.honeyspace.common.Rune;
import com.honeyspace.common.di.HoneySpaceScoped;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.entity.GridList;
import dagger.hilt.android.qualifiers.ApplicationContext;
import dn.n;
import gi.k;
import java.util.List;
import java.util.Locale;
import javax.inject.Inject;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
@HoneySpaceScoped
public final class SupportedGridStyle implements LogTag {
    public static final Companion Companion = new Companion(null);
    public static final float LARGE_TABLET_MIN_INCH = 14.0f;
    public static final float MID_TABLET_MIN_INCH = 10.0f;
    private List<? extends Point> _appsSupportedGridList;
    private List<? extends Point> _homeSupportedGridList;
    private final Context context;
    private final CoverSyncHelper coverSyncHelper;
    private final DeviceStatusSource deviceStatusSource;
    private final boolean isLargeTablet;
    private final boolean isMediumTablet;
    private final boolean isSmallTablet;
    private final double screenSize;
    private final String tag;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public final boolean isLargeTablet(double d3) {
            return d3 >= 14.0d;
        }

        public final boolean isMediumTablet(double d3) {
            return d3 >= 10.0d && d3 < 14.0d;
        }

        public final boolean isSmallTablet(double d3) {
            return d3 < 10.0d;
        }
    }

    @Inject
    public SupportedGridStyle(@ApplicationContext Context context, CoverSyncHelper coverSyncHelper, DeviceStatusSource deviceStatusSource) {
        k.m(context, "context");
        k.m(coverSyncHelper, "coverSyncHelper");
        k.m(deviceStatusSource, "deviceStatusSource");
        this.context = context;
        this.coverSyncHelper = coverSyncHelper;
        this.deviceStatusSource = deviceStatusSource;
        this.tag = "SupportedGridStyle";
        double screenInches = getScreenInches(context);
        this.screenSize = screenInches;
        Companion companion = Companion;
        boolean zIsSmallTablet = companion.isSmallTablet(screenInches);
        this.isSmallTablet = zIsSmallTablet;
        boolean zIsMediumTablet = companion.isMediumTablet(screenInches);
        this.isMediumTablet = zIsMediumTablet;
        boolean zIsLargeTablet = companion.isLargeTablet(screenInches);
        this.isLargeTablet = zIsLargeTablet;
        Rune.Companion companion2 = Rune.Companion;
        if (companion2.getSUPPORT_FOLDABLE_COVER_HOME()) {
            GridList gridList = GridList.INSTANCE;
            this._homeSupportedGridList = gridList.getFoldableMainHomeGridList();
            this._appsSupportedGridList = gridList.getFoldableMainAppsGridList();
            return;
        }
        if (!companion2.getSUPPORT_TABLET_TYPE()) {
            GridList gridList2 = GridList.INSTANCE;
            this._homeSupportedGridList = gridList2.getPhoneGridList();
            this._appsSupportedGridList = gridList2.getPhoneGridList();
            return;
        }
        if (zIsSmallTablet) {
            GridList gridList3 = GridList.INSTANCE;
            this._homeSupportedGridList = gridList3.getSmallTabletGridList();
            this._appsSupportedGridList = gridList3.getSmallTabletGridList();
        } else if (zIsMediumTablet) {
            GridList gridList4 = GridList.INSTANCE;
            this._homeSupportedGridList = gridList4.getMediumTabletGridList();
            this._appsSupportedGridList = gridList4.getMediumTabletGridList();
        } else if (zIsLargeTablet) {
            GridList gridList5 = GridList.INSTANCE;
            this._homeSupportedGridList = gridList5.getLargeTabletGridList();
            this._appsSupportedGridList = gridList5.getLargeTabletGridList();
        }
    }

    public final Context getContext() {
        return this.context;
    }

    public final List<Point> getCoverSupportedGridList() {
        return GridList.INSTANCE.getFoldableCoverGridList();
    }

    public final CoverSyncHelper getCoverSyncHelper() {
        return this.coverSyncHelper;
    }

    public final List<Point> getCurrentAppsSupportedGridList() {
        if (isCoverGridState()) {
            return GridList.INSTANCE.getFoldableCoverGridList();
        }
        List list = this._appsSupportedGridList;
        if (list != null) {
            return list;
        }
        k.Z("_appsSupportedGridList");
        throw null;
    }

    public final List<Point> getCurrentHomeSupportedGridList() {
        if (isCoverGridState()) {
            return GridList.INSTANCE.getFoldableCoverGridList();
        }
        List list = this._homeSupportedGridList;
        if (list != null) {
            return list;
        }
        k.Z("_homeSupportedGridList");
        throw null;
    }

    public final DeviceStatusSource getDeviceStatusSource() {
        return this.deviceStatusSource;
    }

    public final List<Point> getMainAppsSupportedGridList() {
        List<? extends Point> list = this._appsSupportedGridList;
        if (list == null) {
            k.Z("_appsSupportedGridList");
            throw null;
        }
        LogTagBuildersKt.info(this, "Get apps supported grid :  " + list);
        List list2 = this._appsSupportedGridList;
        if (list2 != null) {
            return list2;
        }
        k.Z("_appsSupportedGridList");
        throw null;
    }

    public final List<Point> getMainHomeSupportedGridList() {
        List<? extends Point> list = this._homeSupportedGridList;
        if (list == null) {
            k.Z("_homeSupportedGridList");
            throw null;
        }
        LogTagBuildersKt.info(this, "Get home supported grid : " + list);
        List list2 = this._homeSupportedGridList;
        if (list2 != null) {
            return list2;
        }
        k.Z("_homeSupportedGridList");
        throw null;
    }

    public final double getScreenInches(Context context) {
        double dPow;
        double dPow2;
        k.m(context, "context");
        Object systemService = context.getSystemService("window");
        k.k(systemService, "null cannot be cast to non-null type android.view.WindowManager");
        Display defaultDisplay = ((WindowManager) systemService).getDefaultDisplay();
        DisplayMetrics displayMetrics = new DisplayMetrics();
        defaultDisplay.getMetrics(displayMetrics);
        try {
            dPow = Math.pow(defaultDisplay.getMode().getPhysicalWidth() / displayMetrics.xdpi, 2.0d);
            dPow2 = Math.pow(defaultDisplay.getMode().getPhysicalHeight() / displayMetrics.ydpi, 2.0d);
        } catch (IllegalArgumentException unused) {
            dPow = Math.pow(displayMetrics.widthPixels / displayMetrics.xdpi, 2.0d);
            dPow2 = Math.pow(displayMetrics.heightPixels / displayMetrics.ydpi, 2.0d);
        }
        return Math.sqrt(dPow + dPow2);
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final boolean isCoverGridState() {
        if (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
            return DeviceStatusSource.DefaultImpls.isCoverState$default(this.deviceStatusSource, false, 1, null) || this.coverSyncHelper.isCoverSyncedDisplay();
        }
        return false;
    }

    public final boolean isNeedArabicDigits(Locale locale) {
        String language = locale != null ? locale.getLanguage() : null;
        return n.k0(language, "ar", false) || n.k0(language, "fa", false);
    }

    public final String toLocaleDigits(int i6, Locale locale) {
        String string = NumberFormatter.withLocale(locale).format(Integer.valueOf(i6)).toString();
        k.l(string, "withLocale(locale).format(number).toString()");
        return string;
    }
}

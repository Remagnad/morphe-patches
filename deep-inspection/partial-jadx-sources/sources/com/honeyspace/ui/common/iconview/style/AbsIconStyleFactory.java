package com.honeyspace.ui.common.iconview.style;

import android.content.Context;
import android.graphics.Point;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.ui.common.util.ResourceUtil;
import gi.k;
import java.util.HashMap;
import java.util.Iterator;
import java.util.NoSuchElementException;
import java.util.Set;
import kotlin.jvm.internal.f;
import mm.d;

/* JADX INFO: loaded from: classes2.dex */
public abstract class AbsIconStyleFactory implements IconStyleFactory, LogTag {
    public static final Companion Companion = new Companion(null);
    private static final float MAX_ICON_SIZE_RATIO = 0.85f;
    private static final float MAX_LANDSCAPE_ICON_SIZE_RATIO = 0.65f;
    private final Context context;
    private final int densityDpi;
    private int fixedHeight;
    private int fixedWidth;
    private Point maxGridOption;
    private final HashMap<Point, IconDisplayOption> supportDisplayOptionList;
    private final String tag;
    private final d windowBounds$delegate;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    public AbsIconStyleFactory(Context context) {
        k.m(context, "context");
        this.context = context;
        this.tag = "AbsIconStyleFactory";
        this.windowBounds$delegate = k.G(new AbsIconStyleFactory$windowBounds$2(this));
        this.fixedWidth = getWindowBounds().getWidth();
        this.fixedHeight = getWindowBounds().getHeight();
        this.densityDpi = context.getResources().getDisplayMetrics().densityDpi;
        HashMap<Point, IconDisplayOption> map = new HashMap<>();
        this.supportDisplayOptionList = map;
        this.maxGridOption = new Point();
        setDisplayOptionList$default(this, map, 0, 2, null);
        Set<Point> setKeySet = map.keySet();
        k.l(setKeySet, "keys");
        Iterator<T> it = setKeySet.iterator();
        if (!it.hasNext()) {
            throw new NoSuchElementException();
        }
        Point point = (Point) it.next();
        Integer numValueOf = Integer.valueOf((point.x * 10) + point.y);
        while (it.hasNext()) {
            Point point2 = (Point) it.next();
            Integer numValueOf2 = Integer.valueOf((point2.x * 10) + point2.y);
            if (numValueOf.compareTo(numValueOf2) < 0) {
                numValueOf = numValueOf2;
            }
        }
        int iIntValue = numValueOf.intValue();
        this.maxGridOption = new Point(iIntValue / 10, iIntValue % 10);
        if (getExcludeNavigationArea()) {
            if (getWindowBounds().isLandscape()) {
                this.fixedWidth -= ResourceUtil.INSTANCE.getNavbarSize(true);
            } else {
                this.fixedHeight -= ResourceUtil.INSTANCE.getNavbarSize(false);
            }
        }
    }

    private final int getAdjustedIconSize(int i6, int i10, int i11) {
        int i12 = (int) (i10 * (i11 == 0 ? MAX_ICON_SIZE_RATIO : MAX_LANDSCAPE_ICON_SIZE_RATIO));
        return i6 > i12 ? i12 : i6;
    }

    private final int getDrawablePadding(IconDisplayOption iconDisplayOption) {
        float f10;
        float iconDrawablePadding;
        if (getWindowBounds().isLandscape()) {
            f10 = this.fixedWidth;
            iconDrawablePadding = iconDisplayOption.getIconDrawablePaddingLand();
        } else {
            f10 = this.fixedHeight;
            iconDrawablePadding = iconDisplayOption.getIconDrawablePadding();
        }
        return (int) (iconDrawablePadding * f10);
    }

    private final int getHorizontalIconSize(IconDisplayOption iconDisplayOption) {
        return (int) (iconDisplayOption.getIconSize() * (getWindowBounds().isLandscape() ? getWindowBounds().getHeight() : getWindowBounds().getWidth()));
    }

    private final int getIconSize(Context context, IconDisplayOption iconDisplayOption, Point point) {
        if (getWindowBounds().isLandscape()) {
            return getAdjustedIconSize((int) (iconDisplayOption.getIconSizeLand() * this.fixedWidth), this.fixedHeight / point.y, getTextOrientation(context));
        }
        return getAdjustedIconSize((int) (iconDisplayOption.getIconSize() * this.fixedHeight), this.fixedWidth / point.x, getTextOrientation(context));
    }

    private final IconDisplayOption getNearDisplayOption(Point point) {
        IconDisplayOption defaultDisplayOption = this.supportDisplayOptionList.get(getNearGridOption(this.maxGridOption, point));
        if (defaultDisplayOption == null) {
            defaultDisplayOption = getDefaultDisplayOption();
        }
        return defaultDisplayOption;
    }

    private final Point getNearGridOption(Point point, Point point2) {
        Point point3 = new Point(Math.min(point.x, point2.x), Math.min(point.y, point2.y));
        LogTagBuildersKt.info(this, "getNearGridOption, " + point2 + " -> " + point3);
        return point3;
    }

    public static /* synthetic */ float getTextSize$default(AbsIconStyleFactory absIconStyleFactory, Point point, IconDisplayOption iconDisplayOption, int i6, Object obj) {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: getTextSize");
        }
        if ((i6 & 1) != 0) {
            point = new Point();
        }
        if ((i6 & 2) != 0) {
            iconDisplayOption = null;
        }
        return absIconStyleFactory.getTextSize(point, iconDisplayOption);
    }

    private final int getVerticalIconSize(IconDisplayOption iconDisplayOption) {
        return (int) (iconDisplayOption.getIconSize() * (getWindowBounds().isLandscape() ? getWindowBounds().getWidth() : getWindowBounds().getHeight()));
    }

    public static /* synthetic */ void setDisplayOptionList$default(AbsIconStyleFactory absIconStyleFactory, HashMap map, int i6, int i10, Object obj) {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: setDisplayOptionList");
        }
        if ((i10 & 2) != 0) {
            i6 = absIconStyleFactory.densityDpi;
        }
        absIconStyleFactory.setDisplayOptionList(map, i6);
    }

    public abstract IconDisplayOption getDefaultDisplayOption();

    public final int getDensityDpi() {
        return this.densityDpi;
    }

    public boolean getExcludeNavigationArea() {
        return true;
    }

    @Override // com.honeyspace.ui.common.iconview.style.IconStyleFactory
    public IconStyle getHorizontalIconStyle(Point point, int i6) {
        k.m(point, "grid");
        IconDisplayOption nearDisplayOption = getNearDisplayOption(point);
        return new IconStyle(getHorizontalIconSize(nearDisplayOption), false, getTextOrientation(this.context), 0, 0, getDrawablePadding(nearDisplayOption), getTextSize$default(this, null, nearDisplayOption, 1, null), false, 0.0f, 0.0f, 0.0f, 0, null, false, false, 32666, null);
    }

    @Override // com.honeyspace.ui.common.iconview.style.IconStyleFactory
    public IconStyle getIconStyle(Point point, int i6) {
        k.m(point, "grid");
        IconDisplayOption nearDisplayOption = getNearDisplayOption(point);
        return new IconStyle(getIconSize(this.context, nearDisplayOption, point), false, getTextOrientation(this.context), 0, 0, getDrawablePadding(nearDisplayOption), getTextSize$default(this, null, nearDisplayOption, 1, null), false, 0.0f, 0.0f, 0.0f, 0, null, false, false, 32666, null);
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public int getTextOrientation(Context context) {
        k.m(context, "context");
        return 0;
    }

    public final float getTextSize(Point point, IconDisplayOption iconDisplayOption) {
        k.m(point, "grid");
        if (iconDisplayOption == null) {
            iconDisplayOption = getNearDisplayOption(point);
        }
        return getWindowBounds().isLandscape() ? iconDisplayOption.getIconTextSizeLand() : iconDisplayOption.getIconTextSize();
    }

    @Override // com.honeyspace.ui.common.iconview.style.IconStyleFactory
    public IconStyle getVerticalIconStyle(Point point, int i6) {
        k.m(point, "grid");
        IconDisplayOption nearDisplayOption = getNearDisplayOption(point);
        return new IconStyle(getVerticalIconSize(nearDisplayOption), false, getTextOrientation(this.context), 0, 0, getDrawablePadding(nearDisplayOption), getTextSize$default(this, null, nearDisplayOption, 1, null), false, 0.0f, 0.0f, 0.0f, 0, null, false, false, 32666, null);
    }

    public final WindowBounds getWindowBounds() {
        return (WindowBounds) this.windowBounds$delegate.getValue();
    }

    public final int largeSizePx() {
        return Math.max(getWindowBounds().getWidth(), getWindowBounds().getHeight());
    }

    public abstract void setDisplayOptionList(HashMap<Point, IconDisplayOption> map, int i6);
}

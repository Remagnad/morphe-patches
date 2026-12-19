package com.honeyspace.ui.common.iconview.style;

import android.content.Context;
import android.graphics.Point;
import android.support.v4.media.e;
import androidx.fragment.app.y;
import com.honeyspace.common.log.LogTagBuildersKt;
import gi.k;
import java.util.HashMap;
import java.util.List;
import kotlin.jvm.internal.f;
import uh.a;

/* JADX INFO: loaded from: classes2.dex */
public final class TabletIconStyleFactory extends AbsIconStyleFactory {
    public static final Companion Companion = new Companion(null);
    private static final Point defaultGrid = new Point(8, 5);
    private static final List<Point> gridList = a.P(new Point(6, 5), new Point(8, 5), new Point(10, 5));
    private IconDisplayOption defaultOption;
    private ZoomLevel level;
    private final String tag;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    public static abstract class ZoomLevel {

        public static final class LEVEL1 extends ZoomLevel {
            public static final LEVEL1 INSTANCE = new LEVEL1();

            private LEVEL1() {
                super(null);
            }
        }

        public static final class LEVEL2 extends ZoomLevel {
            public static final LEVEL2 INSTANCE = new LEVEL2();

            private LEVEL2() {
                super(null);
            }
        }

        public static final class LEVEL3 extends ZoomLevel {
            public static final LEVEL3 INSTANCE = new LEVEL3();

            private LEVEL3() {
                super(null);
            }
        }

        public static final class LEVEL4 extends ZoomLevel {
            public static final LEVEL4 INSTANCE = new LEVEL4();

            private LEVEL4() {
                super(null);
            }
        }

        public static final class LEVEL5 extends ZoomLevel {
            public static final LEVEL5 INSTANCE = new LEVEL5();

            private LEVEL5() {
                super(null);
            }
        }

        private ZoomLevel() {
        }

        public /* synthetic */ ZoomLevel(f fVar) {
            this();
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public TabletIconStyleFactory(Context context) {
        super(context);
        k.m(context, "context");
        this.tag = "TabletIconStyleFactory";
        int densityDpi = getDensityDpi();
        int iLargeSizePx = largeSizePx();
        ZoomLevel zoomLevel = this.level;
        if (zoomLevel == null) {
            k.Z("level");
            throw null;
        }
        StringBuilder sbS = e.s("init densityDpi=", densityDpi, ", LargeSizePx = ", iLargeSizePx, ", ZoomLevel=");
        sbS.append(zoomLevel);
        LogTagBuildersKt.info(this, sbS.toString());
    }

    private final IconDisplayOption createIconDisplayOptionByLevel(Point point, ZoomLevel zoomLevel) {
        float f10;
        float f11;
        float f12;
        if (i4.e.w(5, 5, point) ? true : i4.e.w(6, 5, point)) {
            if (k.d(zoomLevel, ZoomLevel.LEVEL1.INSTANCE)) {
                f12 = 0.052f;
            } else if (k.d(zoomLevel, ZoomLevel.LEVEL2.INSTANCE)) {
                f12 = 0.054f;
            } else if (k.d(zoomLevel, ZoomLevel.LEVEL3.INSTANCE)) {
                f12 = 0.055f;
            } else if (k.d(zoomLevel, ZoomLevel.LEVEL4.INSTANCE)) {
                f12 = 0.056f;
            } else {
                if (!k.d(zoomLevel, ZoomLevel.LEVEL5.INSTANCE)) {
                    throw new y();
                }
                f12 = 0.058f;
            }
            return new IconDisplayOption(f12, 0.047f, 0.004f, 0.004f, 13.8f, 13.8f);
        }
        if (i4.e.w(8, 5, point)) {
            if (k.d(zoomLevel, ZoomLevel.LEVEL1.INSTANCE)) {
                f11 = 0.045f;
            } else if (k.d(zoomLevel, ZoomLevel.LEVEL2.INSTANCE)) {
                f11 = 0.047f;
            } else if (k.d(zoomLevel, ZoomLevel.LEVEL3.INSTANCE)) {
                f11 = 0.049f;
            } else if (k.d(zoomLevel, ZoomLevel.LEVEL4.INSTANCE)) {
                f11 = 0.051f;
            } else {
                if (!k.d(zoomLevel, ZoomLevel.LEVEL5.INSTANCE)) {
                    throw new y();
                }
                f11 = 0.053f;
            }
            return new IconDisplayOption(f11, 0.044f, 0.004f, 0.004f, 13.8f, 13.8f);
        }
        if (!i4.e.w(10, 5, point)) {
            return createIconDisplayOptionByLevel(defaultGrid, zoomLevel);
        }
        if (k.d(zoomLevel, ZoomLevel.LEVEL1.INSTANCE)) {
            f10 = 0.04f;
        } else if (k.d(zoomLevel, ZoomLevel.LEVEL2.INSTANCE)) {
            f10 = 0.042f;
        } else if (k.d(zoomLevel, ZoomLevel.LEVEL3.INSTANCE)) {
            f10 = 0.044f;
        } else if (k.d(zoomLevel, ZoomLevel.LEVEL4.INSTANCE)) {
            f10 = 0.046f;
        } else {
            if (!k.d(zoomLevel, ZoomLevel.LEVEL5.INSTANCE)) {
                throw new y();
            }
            f10 = 0.048f;
        }
        return new IconDisplayOption(f10, 0.039f, 0.009f, 0.009f, 12.8f, 12.8f);
    }

    private final void setIconDisplayOption(HashMap<Point, IconDisplayOption> map, ZoomLevel zoomLevel) {
        for (Point point : gridList) {
            map.put(point, createIconDisplayOptionByLevel(point, zoomLevel));
        }
    }

    @Override // com.honeyspace.ui.common.iconview.style.AbsIconStyleFactory
    public IconDisplayOption getDefaultDisplayOption() {
        IconDisplayOption iconDisplayOption = this.defaultOption;
        if (iconDisplayOption != null) {
            return iconDisplayOption;
        }
        k.Z("defaultOption");
        throw null;
    }

    @Override // com.honeyspace.ui.common.iconview.style.AbsIconStyleFactory
    public boolean getExcludeNavigationArea() {
        return !getWindowBounds().isLandscape();
    }

    @Override // com.honeyspace.ui.common.iconview.style.AbsIconStyleFactory, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final boolean isLargeTablet() {
        return largeSizePx() >= 2960;
    }

    /* JADX WARN: Code duplicated, block: B:23:0x0042  */
    /* JADX WARN: Code duplicated, block: B:40:0x0066  */
    /* JADX WARN: Code duplicated, block: B:41:0x0069  */
    /* JADX WARN: Code duplicated, block: B:42:0x006c  */
    /* JADX WARN: Code duplicated, block: B:43:0x006f  */
    /* JADX WARN: Code duplicated, block: B:44:0x0072  */
    @Override // com.honeyspace.ui.common.iconview.style.AbsIconStyleFactory
    public void setDisplayOptionList(HashMap<Point, IconDisplayOption> map, int i6) {
        ZoomLevel zoomLevel;
        ZoomLevel zoomLevel2;
        k.m(map, "map");
        if (isLargeTablet()) {
            if (i6 == 240) {
                zoomLevel2 = ZoomLevel.LEVEL3.INSTANCE;
            } else if (i6 == 260 || i6 == 280) {
                zoomLevel2 = ZoomLevel.LEVEL1.INSTANCE;
            } else if (i6 == 300 || i6 == 320) {
                zoomLevel2 = ZoomLevel.LEVEL2.INSTANCE;
            } else if (i6 == 360) {
                zoomLevel2 = ZoomLevel.LEVEL3.INSTANCE;
            } else if (i6 == 380 || i6 == 400) {
                zoomLevel2 = ZoomLevel.LEVEL4.INSTANCE;
            } else {
                zoomLevel2 = (i6 == 440 || i6 == 460) ? ZoomLevel.LEVEL5.INSTANCE : ZoomLevel.LEVEL2.INSTANCE;
            }
            this.level = zoomLevel2;
        } else {
            if (i6 == 213) {
                zoomLevel = ZoomLevel.LEVEL1.INSTANCE;
            } else if (i6 == 240) {
                zoomLevel = ZoomLevel.LEVEL2.INSTANCE;
            } else if (i6 == 280) {
                zoomLevel = ZoomLevel.LEVEL3.INSTANCE;
            } else if (i6 == 300) {
                zoomLevel = ZoomLevel.LEVEL1.INSTANCE;
            } else if (i6 == 320) {
                zoomLevel = ZoomLevel.LEVEL4.INSTANCE;
            } else if (i6 == 340) {
                zoomLevel = ZoomLevel.LEVEL2.INSTANCE;
            } else if (i6 == 360) {
                zoomLevel = ZoomLevel.LEVEL5.INSTANCE;
            } else if (i6 == 380) {
                zoomLevel = ZoomLevel.LEVEL3.INSTANCE;
            } else if (i6 == 420) {
                zoomLevel = ZoomLevel.LEVEL4.INSTANCE;
            } else if (i6 != 480) {
                zoomLevel = ZoomLevel.LEVEL2.INSTANCE;
            } else {
                zoomLevel = ZoomLevel.LEVEL5.INSTANCE;
            }
            this.level = zoomLevel;
        }
        ZoomLevel zoomLevel3 = this.level;
        if (zoomLevel3 == null) {
            k.Z("level");
            throw null;
        }
        setIconDisplayOption(map, zoomLevel3);
        IconDisplayOption iconDisplayOption = map.get(defaultGrid);
        k.j(iconDisplayOption);
        this.defaultOption = iconDisplayOption;
    }
}

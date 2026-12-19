package com.honeyspace.ui.common.iconview.style;

import android.content.Context;
import android.graphics.Point;
import android.support.v4.media.e;
import com.android.systemui.unfold.compat.ScreenSizeFoldProviderKt;
import com.honeyspace.common.log.LogTagBuildersKt;
import gi.k;
import java.util.HashMap;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class PhoneIconStyleFactory extends AbsIconStyleFactory {
    public static final Companion Companion = new Companion(null);
    private static final int DEFAULT_DPI = 480;
    private int adjustedDpi;
    private IconDisplayOption defaultOption;
    private final String tag;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public PhoneIconStyleFactory(Context context) {
        super(context);
        k.m(context, "context");
        this.tag = "PhoneIconStyleFactory";
        LogTagBuildersKt.info(this, "init densityDpi=" + getDensityDpi() + ", adjustedDpi=" + this.adjustedDpi);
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

    @Override // com.honeyspace.ui.common.iconview.style.AbsIconStyleFactory, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    @Override // com.honeyspace.ui.common.iconview.style.AbsIconStyleFactory
    public int getTextOrientation(Context context) {
        k.m(context, "context");
        return context.getResources().getConfiguration().orientation == 2 ? 1 : 0;
    }

    @Override // com.honeyspace.ui.common.iconview.style.AbsIconStyleFactory
    public void setDisplayOptionList(HashMap<Point, IconDisplayOption> map, int i6) {
        k.m(map, "map");
        this.adjustedDpi = i6;
        switch (i6) {
            case 280:
            case 420:
            case 560:
                Point pointJ = e.j(map, new Point(4, 4), new IconDisplayOption(0.08f, 0.05f, 0.0016f, 0.0f, 12.3f, 12.5f, 8, null), 4, 5);
                IconDisplayOption iconDisplayOption = map.get(new Point(4, 4));
                k.j(iconDisplayOption);
                map.put(pointJ, iconDisplayOption);
                map.put(e.j(map, e.j(map, new Point(4, 6), new IconDisplayOption(0.078f, 0.047f, 0.0015f, 0.0f, 12.3f, 12.5f, 8, null), 5, 5), new IconDisplayOption(0.0702f, 0.05f, 0.0015f, 0.0f, 12.3f, 12.5f, 8, null), 5, 6), new IconDisplayOption(0.0702f, 0.047f, 0.0015f, 0.0f, 12.3f, 12.5f, 8, null));
                break;
            case 300:
            case 450:
            case ScreenSizeFoldProviderKt.INNER_SCREEN_SMALLEST_SCREEN_WIDTH_THRESHOLD_DP /* 600 */:
                Point pointJ2 = e.j(map, new Point(4, 4), new IconDisplayOption(0.0805f, 0.05f, 0.0016f, 0.0f, 0.0f, 12.5f, 24, null), 4, 5);
                IconDisplayOption iconDisplayOption2 = map.get(new Point(4, 4));
                k.j(iconDisplayOption2);
                map.put(pointJ2, iconDisplayOption2);
                map.put(e.j(map, e.j(map, new Point(4, 6), new IconDisplayOption(0.0788f, 0.047f, 0.0015f, 0.0f, 0.0f, 12.5f, 24, null), 5, 5), new IconDisplayOption(0.0718f, 0.05f, 0.0015f, 0.0f, 0.0f, 12.5f, 24, null), 5, 6), new IconDisplayOption(0.0718f, 0.047f, 0.0015f, 0.0f, 0.0f, 12.5f, 24, null));
                break;
            case 320:
            case DEFAULT_DPI /* 480 */:
            case 640:
                Point pointJ3 = e.j(map, new Point(4, 4), new IconDisplayOption(0.084f, 0.053f, 0.0016f, 0.0f, 0.0f, 0.0f, 56, null), 4, 5);
                IconDisplayOption iconDisplayOption3 = map.get(new Point(4, 4));
                k.j(iconDisplayOption3);
                map.put(pointJ3, iconDisplayOption3);
                map.put(e.j(map, e.j(map, new Point(4, 6), new IconDisplayOption(0.0806f, 0.05f, 0.0015f, 0.0f, 0.0f, 0.0f, 56, null), 5, 5), new IconDisplayOption(0.0718f, 0.053f, 0.0015f, 0.0f, 0.0f, 0.0f, 56, null), 5, 6), new IconDisplayOption(0.0718f, 0.05f, 0.0015f, 0.0f, 0.0f, 0.0f, 56, null));
                break;
            case 340:
            case 510:
            case 680:
                Point pointJ4 = e.j(map, new Point(4, 4), new IconDisplayOption(0.084f, 0.053f, 0.0016f, 0.0f, 0.0f, 0.0f, 56, null), 4, 5);
                IconDisplayOption iconDisplayOption4 = map.get(new Point(4, 4));
                k.j(iconDisplayOption4);
                map.put(pointJ4, iconDisplayOption4);
                map.put(e.j(map, e.j(map, new Point(4, 6), new IconDisplayOption(0.0821f, 0.05f, 0.0015f, 0.0f, 0.0f, 0.0f, 56, null), 5, 5), new IconDisplayOption(0.0722f, 0.053f, 0.0015f, 0.0f, 0.0f, 0.0f, 56, null), 5, 6), new IconDisplayOption(0.0722f, 0.05f, 0.0015f, 0.0f, 0.0f, 0.0f, 56, null));
                break;
            case 360:
            case 540:
            case 720:
                Point pointJ5 = e.j(map, new Point(3, 3), new IconDisplayOption(0.094f, 0.07f, 0.003f, 0.0f, 12.0f, 12.5f, 8, null), 3, 4);
                IconDisplayOption iconDisplayOption5 = map.get(new Point(3, 3));
                k.j(iconDisplayOption5);
                map.put(pointJ5, iconDisplayOption5);
                Point point = new Point(3, 5);
                IconDisplayOption iconDisplayOption6 = map.get(new Point(3, 3));
                k.j(iconDisplayOption6);
                map.put(point, iconDisplayOption6);
                Point pointJ6 = e.j(map, new Point(4, 4), new IconDisplayOption(0.084f, 0.056f, 0.0016f, 0.0f, 11.2f, 0.0f, 40, null), 4, 5);
                IconDisplayOption iconDisplayOption7 = map.get(new Point(4, 4));
                k.j(iconDisplayOption7);
                map.put(pointJ6, iconDisplayOption7);
                map.put(e.j(map, e.j(map, new Point(4, 6), new IconDisplayOption(0.0821f, 0.053f, 0.0015f, 0.0f, 11.2f, 0.0f, 40, null), 5, 5), new IconDisplayOption(0.0722f, 0.056f, 0.0015f, 0.0f, 11.2f, 0.0f, 40, null), 5, 6), new IconDisplayOption(0.0722f, 0.053f, 0.0015f, 0.0f, 11.2f, 0.0f, 40, null));
                break;
            default:
                this.adjustedDpi = DEFAULT_DPI;
                setDisplayOptionList(map, DEFAULT_DPI);
                break;
        }
        IconDisplayOption iconDisplayOption8 = map.get(new Point(4, 6));
        k.j(iconDisplayOption8);
        this.defaultOption = iconDisplayOption8;
    }
}

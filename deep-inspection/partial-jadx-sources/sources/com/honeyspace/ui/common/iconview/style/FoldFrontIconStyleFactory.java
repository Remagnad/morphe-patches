package com.honeyspace.ui.common.iconview.style;

import android.content.Context;
import android.graphics.Point;
import android.support.v4.media.e;
import com.honeyspace.common.log.LogTagBuildersKt;
import gi.k;
import java.util.HashMap;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class FoldFrontIconStyleFactory extends AbsIconStyleFactory {
    public static final Companion Companion = new Companion(null);
    private static final int DEFAULT_DPI = 420;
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
    public FoldFrontIconStyleFactory(Context context) {
        super(context);
        k.m(context, "context");
        this.tag = "FoldFrontIconStyleFactory";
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
        if (i6 == 360) {
            Point pointJ = e.j(map, new Point(3, 4), new IconDisplayOption(0.083f, 0.043f, 0.0015f, 0.0f, 12.3f, 12.0f, 8, null), 3, 5);
            IconDisplayOption iconDisplayOption = map.get(new Point(3, 4));
            k.j(iconDisplayOption);
            map.put(pointJ, iconDisplayOption);
            map.put(e.j(map, e.j(map, e.j(map, new Point(4, 5), new IconDisplayOption(0.071f, 0.042f, 0.0015f, 0.0f, 12.3f, 0.0f, 40, null), 4, 6), new IconDisplayOption(0.071f, 0.035f, 0.0015f, 0.0f, 12.3f, 0.0f, 40, null), 5, 5), new IconDisplayOption(0.06f, 0.042f, 0.0015f, 0.0f, 12.3f, 0.0f, 40, null), 5, 6), new IconDisplayOption(0.06f, 0.035f, 0.0015f, 0.0f, 12.3f, 0.0f, 40, null));
        } else if (i6 != DEFAULT_DPI) {
            this.adjustedDpi = DEFAULT_DPI;
            setDisplayOptionList(map, DEFAULT_DPI);
        } else {
            Point pointJ2 = e.j(map, new Point(3, 4), new IconDisplayOption(0.083f, 0.044f, 0.0015f, 0.0f, 0.0f, 12.0f, 24, null), 3, 5);
            IconDisplayOption iconDisplayOption2 = map.get(new Point(3, 4));
            k.j(iconDisplayOption2);
            map.put(pointJ2, iconDisplayOption2);
            map.put(e.j(map, e.j(map, e.j(map, new Point(4, 5), new IconDisplayOption(0.071f, 0.043f, 0.0015f, 0.0f, 0.0f, 0.0f, 56, null), 4, 6), new IconDisplayOption(0.071f, 0.036f, 0.0015f, 0.0f, 0.0f, 0.0f, 56, null), 5, 5), new IconDisplayOption(0.06f, 0.043f, 0.0015f, 0.0f, 0.0f, 0.0f, 56, null), 5, 6), new IconDisplayOption(0.06f, 0.036f, 0.0015f, 0.0f, 0.0f, 0.0f, 56, null));
        }
        IconDisplayOption iconDisplayOption3 = map.get(new Point(4, 5));
        k.j(iconDisplayOption3);
        this.defaultOption = iconDisplayOption3;
    }
}

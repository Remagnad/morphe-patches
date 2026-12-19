package com.honeyspace.ui.common.iconview.style;

import android.content.Context;
import android.graphics.Point;
import android.support.v4.media.e;
import com.honeyspace.common.log.LogTagBuildersKt;
import gi.k;
import java.util.HashMap;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public class FoldMainIconStyleFactory extends AbsIconStyleFactory {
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
    public FoldMainIconStyleFactory(Context context) {
        super(context);
        k.m(context, "context");
        this.tag = "FoldMainIconStyleFactory";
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

    @Override // com.honeyspace.ui.common.iconview.style.AbsIconStyleFactory
    public boolean getExcludeNavigationArea() {
        return !getWindowBounds().isLandscape();
    }

    @Override // com.honeyspace.ui.common.iconview.style.AbsIconStyleFactory, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    /* JADX WARN: Code duplicated, block: B:21:0x003f  */
    /* JADX WARN: Code duplicated, block: B:22:0x0143  */
    /* JADX WARN: Code duplicated, block: B:23:0x022f  */
    @Override // com.honeyspace.ui.common.iconview.style.AbsIconStyleFactory
    public void setDisplayOptionList(HashMap<Point, IconDisplayOption> map, int i6) {
        k.m(map, "map");
        this.adjustedDpi = i6;
        if (i6 == 280) {
            Point pointJ = e.j(map, e.j(map, new Point(4, 5), new IconDisplayOption(0.079f, 0.063f, 0.0027f, 0.0027f, 13.6f, 11.2f), 4, 6), new IconDisplayOption(0.074f, 0.052f, 0.0027f, 0.0027f, 13.6f, 11.2f), 5, 5);
            IconDisplayOption iconDisplayOption = map.get(new Point(4, 5));
            k.j(iconDisplayOption);
            map.put(pointJ, iconDisplayOption);
            Point point = new Point(5, 6);
            IconDisplayOption iconDisplayOption2 = map.get(new Point(4, 6));
            k.j(iconDisplayOption2);
            map.put(point, iconDisplayOption2);
            Point point2 = new Point(6, 5);
            IconDisplayOption iconDisplayOption3 = map.get(new Point(4, 5));
            k.j(iconDisplayOption3);
            map.put(point2, iconDisplayOption3);
            Point point3 = new Point(6, 6);
            IconDisplayOption iconDisplayOption4 = map.get(new Point(4, 6));
            k.j(iconDisplayOption4);
            map.put(point3, iconDisplayOption4);
            Point pointJ2 = e.j(map, new Point(8, 5), new IconDisplayOption(0.066f, 0.052f, 0.0027f, 0.0027f, 12.0f, 11.2f), 8, 6);
            IconDisplayOption iconDisplayOption5 = map.get(new Point(8, 5));
            k.j(iconDisplayOption5);
            map.put(pointJ2, iconDisplayOption5);
            Point pointJ3 = e.j(map, new Point(10, 5), new IconDisplayOption(0.059f, 0.052f, 0.0027f, 0.0027f, 12.0f, 11.2f), 10, 6);
            IconDisplayOption iconDisplayOption6 = map.get(new Point(10, 5));
            k.j(iconDisplayOption6);
            map.put(pointJ3, iconDisplayOption6);
        } else if (i6 == 320) {
            Point pointJ4 = e.j(map, e.j(map, new Point(4, 5), new IconDisplayOption(0.079f, 0.0667f, 0.0027f, 0.0027f, 12.0f, 12.4f), 4, 6), new IconDisplayOption(0.074f, 0.055f, 0.0027f, 0.0027f, 12.0f, 12.4f), 5, 5);
            IconDisplayOption iconDisplayOption7 = map.get(new Point(4, 5));
            k.j(iconDisplayOption7);
            map.put(pointJ4, iconDisplayOption7);
            Point point4 = new Point(5, 6);
            IconDisplayOption iconDisplayOption8 = map.get(new Point(4, 6));
            k.j(iconDisplayOption8);
            map.put(point4, iconDisplayOption8);
            Point point5 = new Point(6, 5);
            IconDisplayOption iconDisplayOption9 = map.get(new Point(4, 5));
            k.j(iconDisplayOption9);
            map.put(point5, iconDisplayOption9);
            Point point6 = new Point(6, 6);
            IconDisplayOption iconDisplayOption10 = map.get(new Point(4, 6));
            k.j(iconDisplayOption10);
            map.put(point6, iconDisplayOption10);
            Point pointJ5 = e.j(map, new Point(8, 5), new IconDisplayOption(0.066f, 0.055f, 0.0027f, 0.0027f, 11.5f, 12.4f), 8, 6);
            IconDisplayOption iconDisplayOption11 = map.get(new Point(8, 5));
            k.j(iconDisplayOption11);
            map.put(pointJ5, iconDisplayOption11);
            Point pointJ6 = e.j(map, new Point(10, 5), new IconDisplayOption(0.059f, 0.055f, 0.0027f, 0.0027f, 11.5f, 12.4f), 10, 6);
            IconDisplayOption iconDisplayOption12 = map.get(new Point(10, 5));
            k.j(iconDisplayOption12);
            map.put(pointJ6, iconDisplayOption12);
        } else if (i6 == 360) {
            Point pointJ7 = e.j(map, e.j(map, e.j(map, new Point(4, 4), new IconDisplayOption(0.093f, 0.07f, 0.0027f, 0.0035f, 17.0f, 12.0f), 4, 5), new IconDisplayOption(0.079f, 0.0667f, 0.0027f, 0.0027f, 14.5f, 13.6f), 4, 6), new IconDisplayOption(0.074f, 0.055f, 0.0027f, 0.0027f, 14.5f, 13.6f), 5, 5);
            IconDisplayOption iconDisplayOption13 = map.get(new Point(4, 5));
            k.j(iconDisplayOption13);
            map.put(pointJ7, iconDisplayOption13);
            Point point7 = new Point(5, 6);
            IconDisplayOption iconDisplayOption14 = map.get(new Point(4, 6));
            k.j(iconDisplayOption14);
            map.put(point7, iconDisplayOption14);
            Point point8 = new Point(6, 5);
            IconDisplayOption iconDisplayOption15 = map.get(new Point(4, 5));
            k.j(iconDisplayOption15);
            map.put(point8, iconDisplayOption15);
            Point point9 = new Point(6, 6);
            IconDisplayOption iconDisplayOption16 = map.get(new Point(4, 6));
            k.j(iconDisplayOption16);
            map.put(point9, iconDisplayOption16);
            Point pointJ8 = e.j(map, new Point(8, 5), new IconDisplayOption(0.066f, 0.055f, 0.0027f, 0.0027f, 13.0f, 13.6f), 8, 6);
            IconDisplayOption iconDisplayOption17 = map.get(new Point(8, 5));
            k.j(iconDisplayOption17);
            map.put(pointJ8, iconDisplayOption17);
            Point pointJ9 = e.j(map, new Point(10, 5), new IconDisplayOption(0.059f, 0.055f, 0.0027f, 0.0027f, 13.0f, 13.6f), 10, 6);
            IconDisplayOption iconDisplayOption18 = map.get(new Point(10, 5));
            k.j(iconDisplayOption18);
            map.put(pointJ9, iconDisplayOption18);
        } else if (i6 == DEFAULT_DPI) {
            Point pointJ10 = e.j(map, e.j(map, new Point(4, 5), new IconDisplayOption(0.079f, 0.063f, 0.0027f, 0.0027f, 13.6f, 11.2f), 4, 6), new IconDisplayOption(0.074f, 0.052f, 0.0027f, 0.0027f, 13.6f, 11.2f), 5, 5);
            IconDisplayOption iconDisplayOption19 = map.get(new Point(4, 5));
            k.j(iconDisplayOption19);
            map.put(pointJ10, iconDisplayOption19);
            Point point10 = new Point(5, 6);
            IconDisplayOption iconDisplayOption20 = map.get(new Point(4, 6));
            k.j(iconDisplayOption20);
            map.put(point10, iconDisplayOption20);
            Point point11 = new Point(6, 5);
            IconDisplayOption iconDisplayOption21 = map.get(new Point(4, 5));
            k.j(iconDisplayOption21);
            map.put(point11, iconDisplayOption21);
            Point point12 = new Point(6, 6);
            IconDisplayOption iconDisplayOption22 = map.get(new Point(4, 6));
            k.j(iconDisplayOption22);
            map.put(point12, iconDisplayOption22);
            Point pointJ11 = e.j(map, new Point(8, 5), new IconDisplayOption(0.066f, 0.052f, 0.0027f, 0.0027f, 12.0f, 11.2f), 8, 6);
            IconDisplayOption iconDisplayOption23 = map.get(new Point(8, 5));
            k.j(iconDisplayOption23);
            map.put(pointJ11, iconDisplayOption23);
            Point pointJ12 = e.j(map, new Point(10, 5), new IconDisplayOption(0.059f, 0.052f, 0.0027f, 0.0027f, 12.0f, 11.2f), 10, 6);
            IconDisplayOption iconDisplayOption24 = map.get(new Point(10, 5));
            k.j(iconDisplayOption24);
            map.put(pointJ12, iconDisplayOption24);
        } else if (i6 == 480) {
            Point pointJ13 = e.j(map, e.j(map, new Point(4, 5), new IconDisplayOption(0.079f, 0.0667f, 0.0027f, 0.0027f, 12.0f, 12.4f), 4, 6), new IconDisplayOption(0.074f, 0.055f, 0.0027f, 0.0027f, 12.0f, 12.4f), 5, 5);
            IconDisplayOption iconDisplayOption25 = map.get(new Point(4, 5));
            k.j(iconDisplayOption25);
            map.put(pointJ13, iconDisplayOption25);
            Point point13 = new Point(5, 6);
            IconDisplayOption iconDisplayOption26 = map.get(new Point(4, 6));
            k.j(iconDisplayOption26);
            map.put(point13, iconDisplayOption26);
            Point point14 = new Point(6, 5);
            IconDisplayOption iconDisplayOption27 = map.get(new Point(4, 5));
            k.j(iconDisplayOption27);
            map.put(point14, iconDisplayOption27);
            Point point15 = new Point(6, 6);
            IconDisplayOption iconDisplayOption110 = map.get(new Point(4, 6));
            k.j(iconDisplayOption110);
            map.put(point15, iconDisplayOption110);
            Point pointJ14 = e.j(map, new Point(8, 5), new IconDisplayOption(0.066f, 0.055f, 0.0027f, 0.0027f, 11.5f, 12.4f), 8, 6);
            IconDisplayOption iconDisplayOption111 = map.get(new Point(8, 5));
            k.j(iconDisplayOption111);
            map.put(pointJ14, iconDisplayOption111);
            Point pointJ15 = e.j(map, new Point(10, 5), new IconDisplayOption(0.059f, 0.055f, 0.0027f, 0.0027f, 11.5f, 12.4f), 10, 6);
            IconDisplayOption iconDisplayOption112 = map.get(new Point(10, 5));
            k.j(iconDisplayOption112);
            map.put(pointJ15, iconDisplayOption112);
        } else if (i6 == 540) {
            Point pointJ16 = e.j(map, e.j(map, e.j(map, new Point(4, 4), new IconDisplayOption(0.093f, 0.07f, 0.0027f, 0.0035f, 17.0f, 12.0f), 4, 5), new IconDisplayOption(0.079f, 0.0667f, 0.0027f, 0.0027f, 14.5f, 13.6f), 4, 6), new IconDisplayOption(0.074f, 0.055f, 0.0027f, 0.0027f, 14.5f, 13.6f), 5, 5);
            IconDisplayOption iconDisplayOption113 = map.get(new Point(4, 5));
            k.j(iconDisplayOption113);
            map.put(pointJ16, iconDisplayOption113);
            Point point16 = new Point(5, 6);
            IconDisplayOption iconDisplayOption114 = map.get(new Point(4, 6));
            k.j(iconDisplayOption114);
            map.put(point16, iconDisplayOption114);
            Point point17 = new Point(6, 5);
            IconDisplayOption iconDisplayOption115 = map.get(new Point(4, 5));
            k.j(iconDisplayOption115);
            map.put(point17, iconDisplayOption115);
            Point point18 = new Point(6, 6);
            IconDisplayOption iconDisplayOption116 = map.get(new Point(4, 6));
            k.j(iconDisplayOption116);
            map.put(point18, iconDisplayOption116);
            Point pointJ17 = e.j(map, new Point(8, 5), new IconDisplayOption(0.066f, 0.055f, 0.0027f, 0.0027f, 13.0f, 13.6f), 8, 6);
            IconDisplayOption iconDisplayOption117 = map.get(new Point(8, 5));
            k.j(iconDisplayOption117);
            map.put(pointJ17, iconDisplayOption117);
            Point pointJ18 = e.j(map, new Point(10, 5), new IconDisplayOption(0.059f, 0.055f, 0.0027f, 0.0027f, 13.0f, 13.6f), 10, 6);
            IconDisplayOption iconDisplayOption118 = map.get(new Point(10, 5));
            k.j(iconDisplayOption118);
            map.put(pointJ18, iconDisplayOption118);
        } else if (i6 == 560) {
            Point pointJ19 = e.j(map, e.j(map, new Point(4, 5), new IconDisplayOption(0.079f, 0.063f, 0.0027f, 0.0027f, 13.6f, 11.2f), 4, 6), new IconDisplayOption(0.074f, 0.052f, 0.0027f, 0.0027f, 13.6f, 11.2f), 5, 5);
            IconDisplayOption iconDisplayOption119 = map.get(new Point(4, 5));
            k.j(iconDisplayOption119);
            map.put(pointJ19, iconDisplayOption119);
            Point point19 = new Point(5, 6);
            IconDisplayOption iconDisplayOption28 = map.get(new Point(4, 6));
            k.j(iconDisplayOption28);
            map.put(point19, iconDisplayOption28);
            Point point110 = new Point(6, 5);
            IconDisplayOption iconDisplayOption29 = map.get(new Point(4, 5));
            k.j(iconDisplayOption29);
            map.put(point110, iconDisplayOption29);
            Point point111 = new Point(6, 6);
            IconDisplayOption iconDisplayOption210 = map.get(new Point(4, 6));
            k.j(iconDisplayOption210);
            map.put(point111, iconDisplayOption210);
            Point pointJ110 = e.j(map, new Point(8, 5), new IconDisplayOption(0.066f, 0.052f, 0.0027f, 0.0027f, 12.0f, 11.2f), 8, 6);
            IconDisplayOption iconDisplayOption211 = map.get(new Point(8, 5));
            k.j(iconDisplayOption211);
            map.put(pointJ110, iconDisplayOption211);
            Point pointJ111 = e.j(map, new Point(10, 5), new IconDisplayOption(0.059f, 0.052f, 0.0027f, 0.0027f, 12.0f, 11.2f), 10, 6);
            IconDisplayOption iconDisplayOption212 = map.get(new Point(10, 5));
            k.j(iconDisplayOption212);
            map.put(pointJ111, iconDisplayOption212);
        } else if (i6 == 640) {
            Point pointJ112 = e.j(map, e.j(map, new Point(4, 5), new IconDisplayOption(0.079f, 0.0667f, 0.0027f, 0.0027f, 12.0f, 12.4f), 4, 6), new IconDisplayOption(0.074f, 0.055f, 0.0027f, 0.0027f, 12.0f, 12.4f), 5, 5);
            IconDisplayOption iconDisplayOption213 = map.get(new Point(4, 5));
            k.j(iconDisplayOption213);
            map.put(pointJ112, iconDisplayOption213);
            Point point112 = new Point(5, 6);
            IconDisplayOption iconDisplayOption214 = map.get(new Point(4, 6));
            k.j(iconDisplayOption214);
            map.put(point112, iconDisplayOption214);
            Point point113 = new Point(6, 5);
            IconDisplayOption iconDisplayOption215 = map.get(new Point(4, 5));
            k.j(iconDisplayOption215);
            map.put(point113, iconDisplayOption215);
            Point point114 = new Point(6, 6);
            IconDisplayOption iconDisplayOption1110 = map.get(new Point(4, 6));
            k.j(iconDisplayOption1110);
            map.put(point114, iconDisplayOption1110);
            Point pointJ113 = e.j(map, new Point(8, 5), new IconDisplayOption(0.066f, 0.055f, 0.0027f, 0.0027f, 11.5f, 12.4f), 8, 6);
            IconDisplayOption iconDisplayOption1111 = map.get(new Point(8, 5));
            k.j(iconDisplayOption1111);
            map.put(pointJ113, iconDisplayOption1111);
            Point pointJ114 = e.j(map, new Point(10, 5), new IconDisplayOption(0.059f, 0.055f, 0.0027f, 0.0027f, 11.5f, 12.4f), 10, 6);
            IconDisplayOption iconDisplayOption1112 = map.get(new Point(10, 5));
            k.j(iconDisplayOption1112);
            map.put(pointJ114, iconDisplayOption1112);
        } else if (i6 != 720) {
            this.adjustedDpi = DEFAULT_DPI;
            setDisplayOptionList(map, DEFAULT_DPI);
        } else {
            Point pointJ115 = e.j(map, e.j(map, e.j(map, new Point(4, 4), new IconDisplayOption(0.093f, 0.07f, 0.0027f, 0.0035f, 17.0f, 12.0f), 4, 5), new IconDisplayOption(0.079f, 0.0667f, 0.0027f, 0.0027f, 14.5f, 13.6f), 4, 6), new IconDisplayOption(0.074f, 0.055f, 0.0027f, 0.0027f, 14.5f, 13.6f), 5, 5);
            IconDisplayOption iconDisplayOption1113 = map.get(new Point(4, 5));
            k.j(iconDisplayOption1113);
            map.put(pointJ115, iconDisplayOption1113);
            Point point115 = new Point(5, 6);
            IconDisplayOption iconDisplayOption1114 = map.get(new Point(4, 6));
            k.j(iconDisplayOption1114);
            map.put(point115, iconDisplayOption1114);
            Point point116 = new Point(6, 5);
            IconDisplayOption iconDisplayOption1115 = map.get(new Point(4, 5));
            k.j(iconDisplayOption1115);
            map.put(point116, iconDisplayOption1115);
            Point point117 = new Point(6, 6);
            IconDisplayOption iconDisplayOption1116 = map.get(new Point(4, 6));
            k.j(iconDisplayOption1116);
            map.put(point117, iconDisplayOption1116);
            Point pointJ116 = e.j(map, new Point(8, 5), new IconDisplayOption(0.066f, 0.055f, 0.0027f, 0.0027f, 13.0f, 13.6f), 8, 6);
            IconDisplayOption iconDisplayOption1117 = map.get(new Point(8, 5));
            k.j(iconDisplayOption1117);
            map.put(pointJ116, iconDisplayOption1117);
            Point pointJ117 = e.j(map, new Point(10, 5), new IconDisplayOption(0.059f, 0.055f, 0.0027f, 0.0027f, 13.0f, 13.6f), 10, 6);
            IconDisplayOption iconDisplayOption1118 = map.get(new Point(10, 5));
            k.j(iconDisplayOption1118);
            map.put(pointJ117, iconDisplayOption1118);
        }
        IconDisplayOption iconDisplayOption30 = map.get(new Point(6, 5));
        k.j(iconDisplayOption30);
        this.defaultOption = iconDisplayOption30;
    }
}

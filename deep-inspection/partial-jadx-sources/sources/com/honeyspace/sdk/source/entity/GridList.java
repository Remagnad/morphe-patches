package com.honeyspace.sdk.source.entity;

import android.graphics.Point;
import android.os.SemSystemProperties;
import dn.n;
import gi.k;
import java.util.Iterator;
import java.util.List;
import uh.a;

/* JADX INFO: loaded from: classes.dex */
public final class GridList {
    private static final List<String> LEGACY_DEFAULT_GRID_SUPPORTING_TABLET_MODEL;
    private static final boolean SUPPORT_KEEP_LEGACY_GRID_LIST;
    private static final List<Point> foldableCoverGridList;
    private static final List<Point> foldableMainAppsGridList;
    private static final List<Point> foldableMainHomeGridList;
    private static final List<Point> largeTabletGridList;
    private static final List<Point> mediumTabletGridList;
    private static final List<Point> phoneFolderGridList;
    private static final List<Point> phoneGridList;
    private static final List<Point> smallTabletGridList;
    private static final List<Point> tabletFolderGridList;
    public static final GridList INSTANCE = new GridList();
    private static final String buildFlavor = SemSystemProperties.get("ro.build.flavor");
    private static final String productName = SemSystemProperties.get("ro.product.name");

    /* JADX WARN: Code duplicated, block: B:11:0x005f  */
    static {
        Object next;
        boolean z2;
        List<String> listP = a.P("gta3", "gta4", "gta8xx", "gtactivexl", "gts4lv", "gts6", "gts7");
        LEGACY_DEFAULT_GRID_SUPPORTING_TABLET_MODEL = listP;
        Iterator<T> it = listP.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
            String str = (String) next;
            String str2 = productName;
            k.l(str2, "productName");
            if (n.h0(str2, str, false)) {
                z2 = true;
            } else {
                String str3 = buildFlavor;
                k.l(str3, "buildFlavor");
                if (n.h0(str3, str, false)) {
                    z2 = true;
                } else {
                    z2 = false;
                }
            }
        } while (!z2);
        boolean z3 = ((String) next) != null;
        SUPPORT_KEEP_LEGACY_GRID_LIST = z3;
        phoneGridList = a.P(new Point(4, 5), new Point(4, 6), new Point(5, 5), new Point(5, 6));
        smallTabletGridList = z3 ? a.P(new Point(5, 5), new Point(6, 5), new Point(8, 5)) : a.P(new Point(6, 5), new Point(8, 5));
        mediumTabletGridList = z3 ? a.P(new Point(5, 5), new Point(6, 5), new Point(8, 5), new Point(10, 5)) : a.P(new Point(6, 5), new Point(8, 5), new Point(10, 5));
        largeTabletGridList = a.P(new Point(6, 5), new Point(8, 5), new Point(10, 5));
        foldableMainHomeGridList = a.P(new Point(4, 5), new Point(4, 6), new Point(5, 5), new Point(5, 6), new Point(6, 5));
        foldableMainAppsGridList = a.P(new Point(4, 5), new Point(4, 6), new Point(5, 5), new Point(5, 6), new Point(6, 5), new Point(6, 6));
        foldableCoverGridList = a.P(new Point(3, 5), new Point(4, 5), new Point(4, 6), new Point(5, 5), new Point(5, 6));
        phoneFolderGridList = a.P(new Point(3, 4), new Point(4, 4));
        tabletFolderGridList = a.O(new Point(5, 3));
    }

    private GridList() {
    }

    public final List<Point> getFoldableCoverGridList() {
        return foldableCoverGridList;
    }

    public final List<Point> getFoldableMainAppsGridList() {
        return foldableMainAppsGridList;
    }

    public final List<Point> getFoldableMainHomeGridList() {
        return foldableMainHomeGridList;
    }

    public final List<Point> getLargeTabletGridList() {
        return largeTabletGridList;
    }

    public final List<Point> getMediumTabletGridList() {
        return mediumTabletGridList;
    }

    public final List<Point> getPhoneFolderGridList() {
        return phoneFolderGridList;
    }

    public final List<Point> getPhoneGridList() {
        return phoneGridList;
    }

    public final List<Point> getSmallTabletGridList() {
        return smallTabletGridList;
    }

    public final List<Point> getTabletFolderGridList() {
        return tabletFolderGridList;
    }
}

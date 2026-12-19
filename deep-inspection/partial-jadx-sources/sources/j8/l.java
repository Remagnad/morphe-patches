package j8;

import android.content.Context;
import android.graphics.Point;
import android.util.DisplayMetrics;
import android.view.Display;
import android.view.WindowManager;
import com.honeyspace.common.Rune;
import com.honeyspace.sdk.source.entity.GridList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public abstract class l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static List f15033a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static List f15034b;

    public static List a(Context context) {
        gi.k.m(context, "context");
        Rune.Companion companion = Rune.Companion;
        if (companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
            List<Point> foldableMainAppsGridList = GridList.INSTANCE.getFoldableMainAppsGridList();
            gi.k.m(foldableMainAppsGridList, "<set-?>");
            f15034b = foldableMainAppsGridList;
        } else if (companion.getSUPPORT_TABLET_TYPE()) {
            double dC = c(context);
            if (dC < 10.0d) {
                List<Point> smallTabletGridList = GridList.INSTANCE.getSmallTabletGridList();
                gi.k.m(smallTabletGridList, "<set-?>");
                f15034b = smallTabletGridList;
            } else {
                if (dC >= 10.0d && dC < 14.0d) {
                    List<Point> mediumTabletGridList = GridList.INSTANCE.getMediumTabletGridList();
                    gi.k.m(mediumTabletGridList, "<set-?>");
                    f15034b = mediumTabletGridList;
                } else {
                    if (dC >= 14.0d) {
                        List<Point> largeTabletGridList = GridList.INSTANCE.getLargeTabletGridList();
                        gi.k.m(largeTabletGridList, "<set-?>");
                        f15034b = largeTabletGridList;
                    }
                }
            }
        } else {
            List<Point> phoneGridList = GridList.INSTANCE.getPhoneGridList();
            gi.k.m(phoneGridList, "<set-?>");
            f15034b = phoneGridList;
        }
        List list = f15034b;
        if (list != null) {
            return list;
        }
        gi.k.Z("appsSupportedGridList");
        throw null;
    }

    public static List b(Context context) {
        gi.k.m(context, "context");
        Rune.Companion companion = Rune.Companion;
        if (companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
            List<Point> foldableMainHomeGridList = GridList.INSTANCE.getFoldableMainHomeGridList();
            gi.k.m(foldableMainHomeGridList, "<set-?>");
            f15033a = foldableMainHomeGridList;
        } else if (companion.getSUPPORT_TABLET_TYPE()) {
            double dC = c(context);
            if (dC < 10.0d) {
                List<Point> smallTabletGridList = GridList.INSTANCE.getSmallTabletGridList();
                gi.k.m(smallTabletGridList, "<set-?>");
                f15033a = smallTabletGridList;
            } else {
                if (dC >= 10.0d && dC < 14.0d) {
                    List<Point> mediumTabletGridList = GridList.INSTANCE.getMediumTabletGridList();
                    gi.k.m(mediumTabletGridList, "<set-?>");
                    f15033a = mediumTabletGridList;
                } else {
                    if (dC >= 14.0d) {
                        List<Point> largeTabletGridList = GridList.INSTANCE.getLargeTabletGridList();
                        gi.k.m(largeTabletGridList, "<set-?>");
                        f15033a = largeTabletGridList;
                    }
                }
            }
        } else {
            List<Point> phoneGridList = GridList.INSTANCE.getPhoneGridList();
            gi.k.m(phoneGridList, "<set-?>");
            f15033a = phoneGridList;
        }
        List list = f15033a;
        if (list != null) {
            return list;
        }
        gi.k.Z("homeSupportedGridList");
        throw null;
    }

    public static double c(Context context) {
        double dPow;
        double dPow2;
        gi.k.m(context, "context");
        Object systemService = context.getSystemService("window");
        gi.k.k(systemService, "null cannot be cast to non-null type android.view.WindowManager");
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
}

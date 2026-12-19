package com.honeyspace.gesture.utils;

import android.graphics.Rect;
import android.graphics.RectF;
import android.view.View;
import cn.n;
import com.honeyspace.ui.common.util.CoordinateSystem;
import com.honeyspace.ui.common.util.SplitBounds;
import com.honeyspace.ui.common.util.SplitBoundsKt;
import gi.k;
import java.util.ArrayList;
import java.util.List;
import nm.m;
import uh.a;

/* JADX INFO: loaded from: classes.dex */
public final class LaunchTaskHelperKt {
    public static final Rect getAbsoluteRect(RectF rectF, View view, View view2) {
        k.m(rectF, "<this>");
        k.m(view, "targetView");
        k.m(view2, "rootView");
        return CoordinateSystem.Companion.getDescendantRectRelativeToSelf(view, new float[]{rectF.left, rectF.top, rectF.right, rectF.bottom}, view2);
    }

    public static final List<RectF> sortToGroupTaskBy(List<? extends RectF> list, SplitBounds splitBounds) {
        k.m(list, "<this>");
        k.m(splitBounds, "splitBounds");
        if (SplitBoundsKt.hasPosition(splitBounds.getCellPosition(), 24)) {
            return splitBounds.getAppsStackedVertically() ? a.P(list.get(1), list.get(2), list.get(0)) : a.P(list.get(2), list.get(1), list.get(0));
        }
        if (SplitBoundsKt.hasPosition(splitBounds.getCellPosition(), 48)) {
            return a.P(list.get(0), list.get(2), list.get(1));
        }
        if (SplitBoundsKt.hasPosition(splitBounds.getCellPosition(), 96)) {
            return splitBounds.getAppsStackedVertically() ? a.P(list.get(0), list.get(2), list.get(1)) : a.P(list.get(0), list.get(1), list.get(2));
        }
        return SplitBoundsKt.hasPosition(splitBounds.getCellPosition(), 72) ? a.P(list.get(0), list.get(1), list.get(2)) : m.W0(list);
    }

    public static final List<Rect> toRect(List<? extends RectF> list) {
        k.m(list, "<this>");
        ArrayList arrayList = new ArrayList(n.u0(list, 10));
        for (RectF rectF : list) {
            Rect rect = new Rect();
            rectF.roundOut(rect);
            arrayList.add(rect);
        }
        return arrayList;
    }
}

package com.honeyspace.transition.utils;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Rect;
import android.graphics.Region;
import android.graphics.RegionIterator;
import com.samsung.android.sdk.cover.ScoverState;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class GraphicsUtils {
    public static final GraphicsUtils INSTANCE = new GraphicsUtils();

    private GraphicsUtils() {
    }

    public final int getArea(Region region) {
        RegionIterator regionIterator = new RegionIterator(region);
        Rect rect = new Rect();
        int iHeight = 0;
        while (regionIterator.next(rect)) {
            iHeight += rect.height() * rect.width();
        }
        return iHeight;
    }

    public final int getAttrColor(Context context, int i6) throws Exception {
        k.m(context, "context");
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(new int[]{i6});
        try {
            int color = typedArrayObtainStyledAttributes.getColor(0, 0);
            uh.a.j(typedArrayObtainStyledAttributes, null);
            return color;
        } catch (Throwable th2) {
            try {
                throw th2;
            } catch (Throwable th3) {
                uh.a.j(typedArrayObtainStyledAttributes, th2);
                throw th3;
            }
        }
    }

    public final int getColorAlphaBound(int i6, int i10) {
        return (16777215 & i6) | (Math.max(Math.min(i10, ScoverState.TYPE_NFC_SMART_COVER), 0) << 24);
    }
}

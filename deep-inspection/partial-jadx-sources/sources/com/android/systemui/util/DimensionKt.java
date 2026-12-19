package com.android.systemui.util;

import android.content.Context;
import android.content.res.Resources;
import android.util.DisplayMetrics;
import android.util.TypedValue;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class DimensionKt {
    public static final float dpToPx(Number number, Context context) {
        k.m(number, "<this>");
        k.m(context, "context");
        Resources resources = context.getResources();
        k.l(resources, "context.resources");
        return dpToPx(number, resources);
    }

    public static final float dpToPx(Number number, Resources resources) {
        k.m(number, "<this>");
        k.m(resources, "resources");
        DisplayMetrics displayMetrics = resources.getDisplayMetrics();
        k.l(displayMetrics, "resources.displayMetrics");
        return dpToPx(number, displayMetrics);
    }

    public static final float dpToPx(Number number, DisplayMetrics displayMetrics) {
        k.m(number, "<this>");
        k.m(displayMetrics, "displayMetrics");
        return TypedValue.applyDimension(1, number.floatValue(), displayMetrics);
    }
}

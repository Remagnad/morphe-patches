package com.honeyspace.sdk;

import android.graphics.Point;
import com.honeyspace.sdk.source.entity.IconStyle;

/* JADX INFO: loaded from: classes.dex */
public interface IconStyleCreator {
    IconStyle getHorizontalIconStyle(Point point);

    IconStyle getIconStyle(Point point);

    IconStyle getVerticalIconStyle(Point point);
}

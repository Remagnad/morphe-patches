package com.honeyspace.ui.common.iconview.style;

import android.graphics.Point;
import com.honeyspace.sdk.source.entity.IconStyle;

/* JADX INFO: loaded from: classes2.dex */
public interface IconStyleFactory {
    IconStyle getHorizontalIconStyle(Point point, int i6);

    IconStyle getIconStyle(Point point, int i6);

    IconStyle getVerticalIconStyle(Point point, int i6);
}

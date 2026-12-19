package com.honeyspace.ui.common.suggestedapps;

import android.content.Context;
import android.graphics.Point;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.ui.common.R;
import com.honeyspace.ui.common.iconview.style.FoldFrontIconStyleFactory;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class FoldFrontLayoutInfo extends LayoutInfo {
    private int containerHeight;
    private IconStyle iconStyleInfo;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public FoldFrontLayoutInfo(Context context, WindowBounds windowBounds) {
        super(context, windowBounds);
        k.m(context, "context");
        k.m(windowBounds, "windowBounds");
        this.iconStyleInfo = new FoldFrontIconStyleFactory(context).getIconStyle(new Point(4, 5), 0);
        this.containerHeight = getValue(R.fraction.container_height_fold_front, getAvailableHeight());
    }

    @Override // com.honeyspace.ui.common.suggestedapps.LayoutInfo
    public int getContainerHeight() {
        return this.containerHeight;
    }

    @Override // com.honeyspace.ui.common.suggestedapps.LayoutInfo
    public IconStyle getIconStyleInfo() {
        return this.iconStyleInfo;
    }

    @Override // com.honeyspace.ui.common.suggestedapps.LayoutInfo
    public void setContainerHeight(int i6) {
        this.containerHeight = i6;
    }

    @Override // com.honeyspace.ui.common.suggestedapps.LayoutInfo
    public void setIconStyleInfo(IconStyle iconStyle) {
        k.m(iconStyle, "<set-?>");
        this.iconStyleInfo = iconStyle;
    }
}

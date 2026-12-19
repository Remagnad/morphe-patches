package com.honeyspace.ui.common.suggestedapps;

import android.content.Context;
import android.graphics.Point;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.ui.common.R;
import com.honeyspace.ui.common.iconview.style.FoldMainIconStyleFactory;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class FoldMainLayoutInfo extends LayoutInfo {
    private int containerHeight;
    private int containerPaddingEnd;
    private int containerPaddingStart;
    private IconStyle iconStyleInfo;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public FoldMainLayoutInfo(Context context, WindowBounds windowBounds, boolean z2) {
        super(context, windowBounds);
        k.m(context, "context");
        k.m(windowBounds, "windowBounds");
        this.iconStyleInfo = new FoldMainIconStyleFactory(context).getIconStyle(z2 ? new Point(4, 4) : new Point(6, 5), 0);
        this.containerHeight = getValue(R.fraction.container_height_fold_main, getAvailableHeight());
        int i6 = R.fraction.container_padding_width_fold_main;
        this.containerPaddingStart = getLeftInset() + getValue(i6, getAvailableWidth());
        this.containerPaddingEnd = getRightInset() + getValue(i6, getAvailableWidth());
    }

    @Override // com.honeyspace.ui.common.suggestedapps.LayoutInfo
    public int getContainerHeight() {
        return this.containerHeight;
    }

    @Override // com.honeyspace.ui.common.suggestedapps.LayoutInfo
    public int getContainerPaddingEnd() {
        return this.containerPaddingEnd;
    }

    @Override // com.honeyspace.ui.common.suggestedapps.LayoutInfo
    public int getContainerPaddingStart() {
        return this.containerPaddingStart;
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
    public void setContainerPaddingEnd(int i6) {
        this.containerPaddingEnd = i6;
    }

    @Override // com.honeyspace.ui.common.suggestedapps.LayoutInfo
    public void setContainerPaddingStart(int i6) {
        this.containerPaddingStart = i6;
    }

    @Override // com.honeyspace.ui.common.suggestedapps.LayoutInfo
    public void setIconStyleInfo(IconStyle iconStyle) {
        k.m(iconStyle, "<set-?>");
        this.iconStyleInfo = iconStyle;
    }
}

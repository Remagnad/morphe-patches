package com.honeyspace.ui.common.model;

import android.content.Context;
import com.honeyspace.ui.common.R;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class TabletLayoutInfo extends LayoutInfo {
    private int hintPageWidth;
    private int hintPageWidthPadding;
    private int multiselectPanelButtonImageSize;
    private int multiselectPanelButtonTextMarginStart;
    private int multiselectPanelHeight;
    private int multiselectPanelHorizontalMargin;
    private int multiselectPanelTextSize;
    private int multiselectPanelTopMargin;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public TabletLayoutInfo(Context context, int i6, int i10) {
        super(context, i6, i10);
        k.m(context, "context");
        int value = getValue(R.fraction.multi_select_panel_total_layout_height_ratio_tablet, i10);
        int value2 = getValue(R.dimen.max_multi_select_panel_total_layout_height_ratio);
        this.multiselectPanelHeight = value > value2 ? value2 : value;
        this.multiselectPanelButtonImageSize = getValue(R.fraction.multi_select_panel_button_sw_ratio_tablet, Math.min(i6, i10));
        this.multiselectPanelTopMargin = getValue(R.fraction.multi_select_panel_top_margin_ratio_tablet, i10);
        this.multiselectPanelHorizontalMargin = getValue(R.fraction.multi_select_panel_horizontal_margin_ratio_tablet, i6);
        this.hintPageWidth = getValue(R.fraction.hint_page_width_gap_fraction_ratio, i6);
        this.hintPageWidthPadding = context.getResources().getDimensionPixelSize(R.dimen.hint_page_width_padding);
        this.multiselectPanelButtonTextMarginStart = getValue(R.fraction.multi_select_panel_textview_start_margin_ratio, i6);
        this.multiselectPanelTextSize = context.getResources().getDimensionPixelSize(R.dimen.multi_select_panel_text_size_tablet);
    }

    @Override // com.honeyspace.ui.common.model.LayoutInfo
    public int getHintPageWidth() {
        return this.hintPageWidth;
    }

    @Override // com.honeyspace.ui.common.model.LayoutInfo
    public int getHintPageWidthPadding() {
        return this.hintPageWidthPadding;
    }

    @Override // com.honeyspace.ui.common.model.LayoutInfo
    public int getMultiselectPanelButtonImageSize() {
        return this.multiselectPanelButtonImageSize;
    }

    @Override // com.honeyspace.ui.common.model.LayoutInfo
    public int getMultiselectPanelButtonTextMarginStart() {
        return this.multiselectPanelButtonTextMarginStart;
    }

    @Override // com.honeyspace.ui.common.model.LayoutInfo
    public int getMultiselectPanelHeight() {
        return this.multiselectPanelHeight;
    }

    @Override // com.honeyspace.ui.common.model.LayoutInfo
    public int getMultiselectPanelHorizontalMargin() {
        return this.multiselectPanelHorizontalMargin;
    }

    @Override // com.honeyspace.ui.common.model.LayoutInfo
    public int getMultiselectPanelTextSize() {
        return this.multiselectPanelTextSize;
    }

    @Override // com.honeyspace.ui.common.model.LayoutInfo
    public int getMultiselectPanelTopMargin() {
        return this.multiselectPanelTopMargin;
    }

    public void setHintPageWidth(int i6) {
        this.hintPageWidth = i6;
    }

    public void setHintPageWidthPadding(int i6) {
        this.hintPageWidthPadding = i6;
    }

    public void setMultiselectPanelButtonImageSize(int i6) {
        this.multiselectPanelButtonImageSize = i6;
    }

    public void setMultiselectPanelButtonTextMarginStart(int i6) {
        this.multiselectPanelButtonTextMarginStart = i6;
    }

    public void setMultiselectPanelHeight(int i6) {
        this.multiselectPanelHeight = i6;
    }

    public void setMultiselectPanelHorizontalMargin(int i6) {
        this.multiselectPanelHorizontalMargin = i6;
    }

    public void setMultiselectPanelTextSize(int i6) {
        this.multiselectPanelTextSize = i6;
    }

    public void setMultiselectPanelTopMargin(int i6) {
        this.multiselectPanelTopMargin = i6;
    }
}

package com.honeyspace.ui.common.model;

import android.content.Context;
import com.honeyspace.ui.common.R;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class FoldMainLayoutInfo extends LayoutInfo {
    private final int multiselectPanelButtonImageSize;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public FoldMainLayoutInfo(Context context, int i6, int i10) {
        super(context, i6, i10);
        k.m(context, "context");
        this.multiselectPanelButtonImageSize = getValue(R.fraction.multi_select_panel_button_sw_ratio_fold_main, Math.min(i6, i10));
    }

    @Override // com.honeyspace.ui.common.model.LayoutInfo
    public int getMultiselectPanelButtonImageSize() {
        return this.multiselectPanelButtonImageSize;
    }
}

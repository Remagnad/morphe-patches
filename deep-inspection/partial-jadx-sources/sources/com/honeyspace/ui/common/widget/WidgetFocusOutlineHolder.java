package com.honeyspace.ui.common.widget;

import android.content.Context;
import com.honeyspace.common.di.HoneySpaceScoped;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.transition.SearchableView;
import com.honeyspace.ui.common.CellLayout;
import gi.k;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes2.dex */
@HoneySpaceScoped
public final class WidgetFocusOutlineHolder implements LogTag {
    private CellLayout cellLayout;
    private final String tag = "WidgetFocusOutlineHolder";
    private WidgetFocusOutlineFrame widgetFocusOutlineFrame;

    @Inject
    public WidgetFocusOutlineHolder() {
    }

    public final void clearWidgetFocusOutlineIfExists() {
        CellLayout cellLayout;
        WidgetFocusOutlineFrame widgetFocusOutlineFrame = this.widgetFocusOutlineFrame;
        if (widgetFocusOutlineFrame != null && (cellLayout = this.cellLayout) != null) {
            cellLayout.removeView(widgetFocusOutlineFrame);
        }
        this.widgetFocusOutlineFrame = null;
        this.cellLayout = null;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final void showWidgetFocusOutline(SpannableView spannableView, CellLayout cellLayout) {
        k.m(spannableView, "spannableView");
        k.m(cellLayout, "cellLayout");
        clearWidgetFocusOutlineIfExists();
        if (cellLayout.indexOfChild(spannableView.getView()) < 0 || !(spannableView instanceof SearchableView)) {
            LogTagBuildersKt.warn(this, "showWidgetFocusOutline - SpannableView is invalid child of CellLayout");
            return;
        }
        this.cellLayout = cellLayout;
        Context context = cellLayout.getContext();
        k.l(context, "cellLayout.context");
        WidgetFocusOutlineFrame widgetFocusOutlineFrame = new WidgetFocusOutlineFrame(context, cellLayout.getCellX(), cellLayout.getCellY(), cellLayout.getCellWidth(), cellLayout.getCellHeight(), cellLayout.isRtl());
        cellLayout.addView(widgetFocusOutlineFrame);
        widgetFocusOutlineFrame.setTargetSpannableView$uicommon_release(spannableView);
        this.widgetFocusOutlineFrame = widgetFocusOutlineFrame;
    }
}

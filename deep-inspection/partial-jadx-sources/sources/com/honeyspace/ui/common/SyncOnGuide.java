package com.honeyspace.ui.common;

import android.content.Context;
import android.graphics.Rect;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.common.utils.ViewExtensionKt;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class SyncOnGuide {
    public static final Companion Companion = new Companion(null);
    public static final int GUIDE_NEEDED_SCREEN_COUNT = 1;
    private View fullSyncDragGuideView;
    private String prefKey;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(kotlin.jvm.internal.f fVar) {
            this();
        }
    }

    private final void addView(ViewGroup viewGroup) {
        View view = this.fullSyncDragGuideView;
        if (view != null) {
            ViewExtensionKt.removeFromParent(view);
            viewGroup.addView(view);
        }
    }

    private final void createAndAddView(ViewGroup viewGroup) {
        if (this.fullSyncDragGuideView == null) {
            this.fullSyncDragGuideView = LayoutInflater.from(viewGroup.getContext()).inflate(R.layout.sync_on_guide_layout, viewGroup, false);
        }
        addView(viewGroup);
    }

    private final FrameLayout.LayoutParams setViewMargin(int i6, int i10, int i11, int i12) {
        View view = this.fullSyncDragGuideView;
        if (view == null) {
            return null;
        }
        ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
        k.k(layoutParams, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams");
        FrameLayout.LayoutParams layoutParams2 = (FrameLayout.LayoutParams) layoutParams;
        layoutParams2.width = i6;
        layoutParams2.height = i10;
        layoutParams2.topMargin = i11;
        layoutParams2.setMarginEnd(i12);
        return layoutParams2;
    }

    public final void changeSyncOnGuideVisibility(int i6) {
        View view = this.fullSyncDragGuideView;
        if (view == null) {
            return;
        }
        view.setVisibility(i6);
    }

    public final void createView(ViewGroup viewGroup, String str) {
        k.m(str, "key");
        if (viewGroup != null) {
            this.prefKey = str;
            createAndAddView(viewGroup);
        }
    }

    public final boolean onNewPageAdded(Context context, CoverSyncHelper coverSyncHelper, int i6) {
        String str;
        k.m(context, "context");
        k.m(coverSyncHelper, "coverSyncHelper");
        if (this.fullSyncDragGuideView == null || i6 == 1 || (str = this.prefKey) == null) {
            return false;
        }
        coverSyncHelper.setSyncOnGuideCount(context, str, 3);
        changeSyncOnGuideVisibility(8);
        removeViewFromParent();
        return true;
    }

    public final void removeViewFromParent() {
        View view = this.fullSyncDragGuideView;
        if (view != null) {
            ViewExtensionKt.removeFromParent(view);
        }
        this.fullSyncDragGuideView = null;
    }

    public final void updateView(int i6, int i10, Rect rect, int i11, int i12) {
        k.m(rect, "padding");
        int i13 = i6 - rect.left;
        int i14 = rect.right;
        setViewMargin(((i13 - i14) - i11) / 2, (i10 - rect.top) - rect.bottom, i12, i14);
    }
}

package com.honeyspace.ui.common.quickoption;

import android.graphics.Rect;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewOutlineProvider;
import com.honeyspace.ui.common.R;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public class QuickOptionBackground {
    public void addToParentView(ViewGroup viewGroup, int i6, int i10) {
        k.m(viewGroup, "parent");
        View viewInflate = LayoutInflater.from(viewGroup.getContext()).inflate(R.layout.quickoption_blur_bg, viewGroup, false);
        k.l(viewInflate, "from(parent.context)\n   …n_blur_bg, parent, false)");
        viewInflate.setLayoutParams(new ViewGroup.LayoutParams(-1, -1));
        viewGroup.addView(viewInflate);
    }

    public void adjustCornerRadius(ViewOutlineProvider viewOutlineProvider) {
        k.m(viewOutlineProvider, "outlineProvider");
    }

    public void applyBackground(Rect rect, boolean z2) {
        k.m(rect, "rect");
    }
}

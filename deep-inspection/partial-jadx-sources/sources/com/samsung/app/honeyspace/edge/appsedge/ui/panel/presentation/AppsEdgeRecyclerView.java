package com.samsung.app.honeyspace.edge.appsedge.ui.panel.presentation;

import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import androidx.recyclerview.widget.RecyclerView;
import com.sec.android.app.launcher.R;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class AppsEdgeRecyclerView extends RecyclerView {
    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public AppsEdgeRecyclerView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, 0);
        k.m(context, "context");
        k.m(attributeSet, "attributeSet");
    }

    public final View e(int i6) {
        View childAt = getChildAt(i6);
        ViewGroup viewGroup = childAt instanceof ViewGroup ? (ViewGroup) childAt : null;
        View viewFindViewById = viewGroup != null ? viewGroup.findViewById(R.id.container) : null;
        ViewGroup viewGroup2 = viewFindViewById instanceof ViewGroup ? (ViewGroup) viewFindViewById : null;
        if (viewGroup2 != null) {
            return viewGroup2.getChildAt(0);
        }
        return null;
    }
}

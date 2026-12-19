package com.honeyspace.ui.honeypots.history.presentation;

import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import android.widget.FrameLayout;
import androidx.recyclerview.widget.RecyclerView;
import gi.k;
import k9.a;

/* JADX INFO: loaded from: classes2.dex */
public final class HistoryRecyclerView extends RecyclerView {
    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public HistoryRecyclerView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
    }

    @Override // android.view.View
    public void setEnabled(boolean z2) {
        super.setEnabled(z2);
        for (View view : a.B(this)) {
            FrameLayout frameLayout = view instanceof FrameLayout ? (FrameLayout) view : null;
            if (frameLayout != null) {
                if ((getChildCount() > 0 ? this : null) != null) {
                    a.A(frameLayout, 0).setEnabled(z2);
                }
            }
        }
    }
}

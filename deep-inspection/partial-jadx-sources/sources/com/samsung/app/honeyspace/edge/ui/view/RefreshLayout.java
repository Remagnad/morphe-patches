package com.samsung.app.honeyspace.edge.ui.view;

import android.content.Context;
import android.util.ArraySet;
import android.util.AttributeSet;
import android.view.View;
import p3.n;

/* JADX INFO: loaded from: classes2.dex */
public class RefreshLayout extends n {
    public View T;
    public final ArraySet U;

    public RefreshLayout(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.U = new ArraySet();
    }

    public void setListViewId(int i6) {
        this.U.add(Integer.valueOf(i6));
    }
}

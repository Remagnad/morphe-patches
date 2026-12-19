package com.samsung.app.honeyspace.edge.fromrecent.presentation;

import android.content.Context;
import androidx.recyclerview.widget.GridLayoutManager;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class GridLayoutManagerWrapper extends GridLayoutManager {
    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public GridLayoutManagerWrapper(Context context) {
        super(60);
        k.m(context, "context");
    }

    @Override // androidx.recyclerview.widget.GridLayoutManager, androidx.recyclerview.widget.LinearLayoutManager, androidx.recyclerview.widget.x1
    public final boolean I0() {
        return false;
    }
}

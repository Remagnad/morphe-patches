package com.honeyspace.ui.common;

import android.view.View;
import android.view.ViewGroup;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes2.dex */
public final class FastRecyclerViewKeyListener$sortedChildren$2 extends k implements um.c {
    public static final FastRecyclerViewKeyListener$sortedChildren$2 INSTANCE = new FastRecyclerViewKeyListener$sortedChildren$2();

    public FastRecyclerViewKeyListener$sortedChildren$2() {
        super(1);
    }

    @Override // um.c
    public final Comparable<?> invoke(View view) {
        gi.k.m(view, "it");
        ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
        gi.k.k(layoutParams, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams");
        return Integer.valueOf(((CellLayout.LayoutParams) layoutParams).getY());
    }
}

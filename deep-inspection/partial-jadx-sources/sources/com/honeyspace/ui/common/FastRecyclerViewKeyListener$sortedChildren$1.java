package com.honeyspace.ui.common;

import android.view.View;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes2.dex */
public final class FastRecyclerViewKeyListener$sortedChildren$1 extends k implements um.c {
    public static final FastRecyclerViewKeyListener$sortedChildren$1 INSTANCE = new FastRecyclerViewKeyListener$sortedChildren$1();

    public FastRecyclerViewKeyListener$sortedChildren$1() {
        super(1);
    }

    @Override // um.c
    public final Boolean invoke(View view) {
        gi.k.m(view, "it");
        return Boolean.valueOf(view.getLayoutParams() instanceof CellLayout.LayoutParams);
    }
}

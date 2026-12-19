package com.honeyspace.ui.common;

import android.view.View;
import android.view.ViewGroup;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes2.dex */
public final class FastRecyclerViewKeyListener$onKeyPressDown$maxY$1 extends k implements um.c {
    public static final FastRecyclerViewKeyListener$onKeyPressDown$maxY$1 INSTANCE = new FastRecyclerViewKeyListener$onKeyPressDown$maxY$1();

    public FastRecyclerViewKeyListener$onKeyPressDown$maxY$1() {
        super(1);
    }

    @Override // um.c
    public final ViewGroup.LayoutParams invoke(View view) {
        gi.k.m(view, "it");
        return view.getLayoutParams();
    }
}

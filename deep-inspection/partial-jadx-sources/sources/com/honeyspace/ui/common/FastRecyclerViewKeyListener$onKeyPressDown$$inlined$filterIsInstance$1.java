package com.honeyspace.ui.common;

import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes2.dex */
public final class FastRecyclerViewKeyListener$onKeyPressDown$$inlined$filterIsInstance$1 extends k implements um.c {
    public static final FastRecyclerViewKeyListener$onKeyPressDown$$inlined$filterIsInstance$1 INSTANCE = new FastRecyclerViewKeyListener$onKeyPressDown$$inlined$filterIsInstance$1();

    public FastRecyclerViewKeyListener$onKeyPressDown$$inlined$filterIsInstance$1() {
        super(1);
    }

    @Override // um.c
    public final Boolean invoke(Object obj) {
        return Boolean.valueOf(obj instanceof CellLayout.LayoutParams);
    }
}

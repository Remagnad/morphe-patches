package com.honeyspace.ui.common.util;

import com.honeyspace.ui.common.CellLayout;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes2.dex */
public final class FocusHelper$handleNextPageFirstItem$$inlined$filterIsInstance$1 extends k implements um.c {
    public static final FocusHelper$handleNextPageFirstItem$$inlined$filterIsInstance$1 INSTANCE = new FocusHelper$handleNextPageFirstItem$$inlined$filterIsInstance$1();

    public FocusHelper$handleNextPageFirstItem$$inlined$filterIsInstance$1() {
        super(1);
    }

    @Override // um.c
    public final Boolean invoke(Object obj) {
        return Boolean.valueOf(obj instanceof CellLayout);
    }
}

package com.honeyspace.ui.common.quickoption;

import android.content.Context;
import android.view.inputmethod.InputMethodManager;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes2.dex */
public final class QuickOptionPanelWindow$inputMethodManager$2 extends k implements um.a {
    final /* synthetic */ Context $context;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public QuickOptionPanelWindow$inputMethodManager$2(Context context) {
        super(0);
        this.$context = context;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final InputMethodManager mo181invoke() {
        Object systemService = this.$context.getSystemService("input_method");
        gi.k.k(systemService, "null cannot be cast to non-null type android.view.inputmethod.InputMethodManager");
        return (InputMethodManager) systemService;
    }
}

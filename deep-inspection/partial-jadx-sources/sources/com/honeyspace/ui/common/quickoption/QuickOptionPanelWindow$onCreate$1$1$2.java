package com.honeyspace.ui.common.quickoption;

import kotlin.jvm.internal.k;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class QuickOptionPanelWindow$onCreate$1$1$2 extends k implements um.a {
    final /* synthetic */ QuickOptionPanelWindow this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public QuickOptionPanelWindow$onCreate$1$1$2(QuickOptionPanelWindow quickOptionPanelWindow) {
        super(0);
        this.this$0 = quickOptionPanelWindow;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public /* bridge */ /* synthetic */ Object mo181invoke() {
        m173invoke();
        return n.f17980a;
    }

    /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
    public final void m173invoke() {
        this.this$0.updatePanelOnSoftKeyBoard();
    }
}

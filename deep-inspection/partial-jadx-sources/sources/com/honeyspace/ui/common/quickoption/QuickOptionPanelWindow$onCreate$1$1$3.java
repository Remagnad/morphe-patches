package com.honeyspace.ui.common.quickoption;

import android.service.notification.StatusBarNotification;
import kotlin.jvm.internal.k;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class QuickOptionPanelWindow$onCreate$1$1$3 extends k implements um.c {
    final /* synthetic */ QuickOptionPopup $this_with;
    final /* synthetic */ QuickOptionPanelWindow this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public QuickOptionPanelWindow$onCreate$1$1$3(QuickOptionPopup quickOptionPopup, QuickOptionPanelWindow quickOptionPanelWindow) {
        super(1);
        this.$this_with = quickOptionPopup;
        this.this$0 = quickOptionPanelWindow;
    }

    @Override // um.c
    public /* bridge */ /* synthetic */ Object invoke(Object obj) {
        invoke((StatusBarNotification) obj);
        return n.f17980a;
    }

    public final void invoke(StatusBarNotification statusBarNotification) {
        gi.k.m(statusBarNotification, "it");
        this.$this_with.showNextNotification(statusBarNotification, this.this$0.getInfo().getHoneyPot());
    }
}

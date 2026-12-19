package com.honeyspace.ui.common.quickoption;

import android.service.notification.StatusBarNotification;
import kotlin.jvm.internal.k;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class NotificationManager$_updateQuickOptionPopup$1 extends k implements um.c {
    public static final NotificationManager$_updateQuickOptionPopup$1 INSTANCE = new NotificationManager$_updateQuickOptionPopup$1();

    public NotificationManager$_updateQuickOptionPopup$1() {
        super(1);
    }

    public final void invoke(StatusBarNotification statusBarNotification) {
        gi.k.m(statusBarNotification, "it");
    }

    @Override // um.c
    public /* bridge */ /* synthetic */ Object invoke(Object obj) {
        invoke((StatusBarNotification) obj);
        return n.f17980a;
    }
}

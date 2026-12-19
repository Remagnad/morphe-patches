package com.honeyspace.ui.common.quickoption;

import androidx.databinding.DataBindingUtil;
import com.honeyspace.ui.common.databinding.QuickoptionNotificationBinding;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes2.dex */
public final class NotificationView$binding$2 extends k implements um.a {
    final /* synthetic */ NotificationView this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public NotificationView$binding$2(NotificationView notificationView) {
        super(0);
        this.this$0 = notificationView;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final QuickoptionNotificationBinding mo181invoke() {
        return (QuickoptionNotificationBinding) DataBindingUtil.getBinding(this.this$0);
    }
}

package com.honeyspace.ui.common.quickoption;

import android.widget.TextView;
import com.honeyspace.ui.common.databinding.QuickoptionNotificationBinding;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes2.dex */
public final class NotificationView$content$2 extends k implements um.a {
    final /* synthetic */ NotificationView this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public NotificationView$content$2(NotificationView notificationView) {
        super(0);
        this.this$0 = notificationView;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final TextView mo181invoke() {
        QuickoptionNotificationBinding binding = this.this$0.getBinding();
        TextView textView = binding != null ? binding.content : null;
        gi.k.j(textView);
        return textView;
    }
}

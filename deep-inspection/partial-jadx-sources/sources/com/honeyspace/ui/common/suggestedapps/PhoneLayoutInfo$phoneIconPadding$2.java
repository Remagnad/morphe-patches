package com.honeyspace.ui.common.suggestedapps;

import android.graphics.Point;
import com.honeyspace.ui.common.R;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class PhoneLayoutInfo$phoneIconPadding$2 extends k implements a {
    final /* synthetic */ PhoneLayoutInfo this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public PhoneLayoutInfo$phoneIconPadding$2(PhoneLayoutInfo phoneLayoutInfo) {
        super(0);
        this.this$0 = phoneLayoutInfo;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Point mo181invoke() {
        PhoneLayoutInfo phoneLayoutInfo = this.this$0;
        int value = phoneLayoutInfo.getValue(R.fraction.icon_padding_x, phoneLayoutInfo.getAvailableWidth()) / 2;
        PhoneLayoutInfo phoneLayoutInfo2 = this.this$0;
        return new Point(value, phoneLayoutInfo2.getValue(R.fraction.icon_padding_y, phoneLayoutInfo2.getAvailableHeight()) / 2);
    }
}

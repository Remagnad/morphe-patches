package com.honeyspace.gesture.recentinteraction;

import android.content.Context;
import android.hardware.display.DisplayManager;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes.dex */
public final class LeashSizeCalculator$windowContext$2 extends k implements a {
    final /* synthetic */ LeashSizeCalculator this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public LeashSizeCalculator$windowContext$2(LeashSizeCalculator leashSizeCalculator) {
        super(0);
        this.this$0 = leashSizeCalculator;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Context mo181invoke() {
        return this.this$0.context.createWindowContext(((DisplayManager) this.this$0.context.getSystemService(DisplayManager.class)).getDisplay(0), 2, null);
    }
}

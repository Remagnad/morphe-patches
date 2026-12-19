package com.honeyspace.recents.data;

import android.hardware.display.DisplayManager;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes.dex */
public final class DisplayInfo$displayManager$2 extends k implements a {
    final /* synthetic */ DisplayInfo this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public DisplayInfo$displayManager$2(DisplayInfo displayInfo) {
        super(0);
        this.this$0 = displayInfo;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final DisplayManager mo181invoke() {
        return (DisplayManager) this.this$0.context.getSystemService(DisplayManager.class);
    }
}

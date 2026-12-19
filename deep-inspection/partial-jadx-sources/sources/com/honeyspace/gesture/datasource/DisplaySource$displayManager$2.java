package com.honeyspace.gesture.datasource;

import android.hardware.display.DisplayManager;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes.dex */
public final class DisplaySource$displayManager$2 extends k implements um.a {
    final /* synthetic */ DisplaySource this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public DisplaySource$displayManager$2(DisplaySource displaySource) {
        super(0);
        this.this$0 = displaySource;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final DisplayManager mo181invoke() {
        return (DisplayManager) this.this$0.context.getSystemService(DisplayManager.class);
    }
}

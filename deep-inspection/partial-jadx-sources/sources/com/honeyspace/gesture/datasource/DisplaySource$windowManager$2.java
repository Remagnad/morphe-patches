package com.honeyspace.gesture.datasource;

import android.view.WindowManager;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes.dex */
public final class DisplaySource$windowManager$2 extends k implements um.a {
    final /* synthetic */ DisplaySource this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public DisplaySource$windowManager$2(DisplaySource displaySource) {
        super(0);
        this.this$0 = displaySource;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final WindowManager mo181invoke() {
        return (WindowManager) this.this$0.getWindowContext().getSystemService(WindowManager.class);
    }
}

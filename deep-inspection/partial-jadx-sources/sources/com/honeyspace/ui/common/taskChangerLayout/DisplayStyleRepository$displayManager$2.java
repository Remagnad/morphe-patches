package com.honeyspace.ui.common.taskChangerLayout;

import android.hardware.display.DisplayManager;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class DisplayStyleRepository$displayManager$2 extends k implements a {
    final /* synthetic */ DisplayStyleRepository this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public DisplayStyleRepository$displayManager$2(DisplayStyleRepository displayStyleRepository) {
        super(0);
        this.this$0 = displayStyleRepository;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final DisplayManager mo181invoke() {
        return (DisplayManager) this.this$0.applicationContext.getSystemService(DisplayManager.class);
    }
}

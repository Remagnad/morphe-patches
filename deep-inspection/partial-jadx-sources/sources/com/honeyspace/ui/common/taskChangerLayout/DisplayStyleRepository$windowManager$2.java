package com.honeyspace.ui.common.taskChangerLayout;

import android.view.WindowManager;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class DisplayStyleRepository$windowManager$2 extends k implements a {
    final /* synthetic */ DisplayStyleRepository this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public DisplayStyleRepository$windowManager$2(DisplayStyleRepository displayStyleRepository) {
        super(0);
        this.this$0 = displayStyleRepository;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final WindowManager mo181invoke() {
        return (WindowManager) this.this$0.getWindowContext().getSystemService(WindowManager.class);
    }
}

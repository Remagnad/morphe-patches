package com.honeyspace.gesture.datasource;

import android.content.Context;
import android.view.WindowManager;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes.dex */
public final class ExtraDisplaySource$windowManager$2 extends k implements um.a {
    final /* synthetic */ ExtraDisplaySource this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ExtraDisplaySource$windowManager$2(ExtraDisplaySource extraDisplaySource) {
        super(0);
        this.this$0 = extraDisplaySource;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final WindowManager mo181invoke() {
        Context windowContext = this.this$0.getWindowContext();
        if (windowContext != null) {
            return (WindowManager) windowContext.getSystemService(WindowManager.class);
        }
        return null;
    }
}

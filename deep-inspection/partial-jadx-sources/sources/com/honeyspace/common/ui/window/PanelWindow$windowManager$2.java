package com.honeyspace.common.ui.window;

import android.support.v4.media.e;
import android.view.WindowManager;
import kotlin.jvm.internal.a0;
import kotlin.jvm.internal.k;
import n0.g;
import o0.c;

/* JADX INFO: loaded from: classes.dex */
public final class PanelWindow$windowManager$2 extends k implements um.a {
    final /* synthetic */ PanelWindow this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public PanelWindow$windowManager$2(PanelWindow panelWindow) {
        super(0);
        this.this$0 = panelWindow;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final WindowManager mo181invoke() {
        PanelWindow panelWindow = this.this$0;
        Object obj = g.f17990a;
        Object objB = c.b(panelWindow, WindowManager.class);
        if (objB != null) {
            return (WindowManager) objB;
        }
        throw new IllegalStateException(e.r("Cannot find system service ", a0.a(WindowManager.class).b(), ".").toString());
    }
}

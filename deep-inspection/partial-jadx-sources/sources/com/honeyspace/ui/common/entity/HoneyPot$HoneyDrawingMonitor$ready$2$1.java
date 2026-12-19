package com.honeyspace.ui.common.entity;

import com.honeyspace.common.log.LogTagBuildersKt;
import kotlin.jvm.internal.k;
import mm.n;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class HoneyPot$HoneyDrawingMonitor$ready$2$1 extends k implements a {
    final /* synthetic */ HoneyPot this$0;
    final /* synthetic */ HoneyPot.HoneyDrawingMonitor this$1;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public HoneyPot$HoneyDrawingMonitor$ready$2$1(HoneyPot honeyPot, HoneyPot.HoneyDrawingMonitor honeyDrawingMonitor) {
        super(0);
        this.this$0 = honeyPot;
        this.this$1 = honeyDrawingMonitor;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public /* bridge */ /* synthetic */ Object mo181invoke() {
        m155invoke();
        return n.f17980a;
    }

    /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
    public final void m155invoke() {
        LogTagBuildersKt.info(this.this$0, "HoneyDrawingMonitor.ready() draw is called. ");
        this.this$1.selfDrawn = true;
        this.this$1.finishSelfDrawing();
        this.this$1.viewDrawingMonitor.unRegister();
    }
}

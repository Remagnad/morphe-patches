package com.honeyspace.transition.delegate;

import android.graphics.RectF;
import kotlin.jvm.internal.k;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public final class TopTasksDrawManager$anim$1$1 extends k implements um.c {
    final /* synthetic */ TopTasksDrawManager this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public TopTasksDrawManager$anim$1$1(TopTasksDrawManager topTasksDrawManager) {
        super(1);
        this.this$0 = topTasksDrawManager;
    }

    @Override // um.c
    public /* bridge */ /* synthetic */ Object invoke(Object obj) {
        invoke((RectF) obj);
        return n.f17980a;
    }

    public final void invoke(RectF rectF) {
        gi.k.m(rectF, "it");
        this.this$0.currentUpdater.invoke(rectF);
    }
}

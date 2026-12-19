package com.honeyspace.gesture.recentsanimation;

import android.graphics.RectF;
import kotlin.jvm.internal.k;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public final class LeashController$drawPositionAnim$1$1 extends k implements um.c {
    final /* synthetic */ LeashController this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public LeashController$drawPositionAnim$1$1(LeashController leashController) {
        super(1);
        this.this$0 = leashController;
    }

    @Override // um.c
    public /* bridge */ /* synthetic */ Object invoke(Object obj) {
        invoke((RectF) obj);
        return n.f17980a;
    }

    public final void invoke(RectF rectF) {
        gi.k.m(rectF, "rect");
        LeashController leashController = this.this$0;
        LeashInfo leashInfo = new LeashInfo(leashController.get_leashInfo());
        leashInfo.setDrawPosition(rectF);
        leashController.updateLeashInfo(leashInfo);
    }
}

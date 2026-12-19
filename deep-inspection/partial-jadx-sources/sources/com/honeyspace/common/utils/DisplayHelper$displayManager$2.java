package com.honeyspace.common.utils;

import android.content.Context;
import android.hardware.display.DisplayManager;
import android.support.v4.media.e;
import kotlin.jvm.internal.a0;
import kotlin.jvm.internal.k;
import n0.g;
import o0.c;

/* JADX INFO: loaded from: classes.dex */
public final class DisplayHelper$displayManager$2 extends k implements um.a {
    final /* synthetic */ DisplayHelper this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public DisplayHelper$displayManager$2(DisplayHelper displayHelper) {
        super(0);
        this.this$0 = displayHelper;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final DisplayManager mo181invoke() {
        Context context = this.this$0.getContext();
        Object obj = g.f17990a;
        Object objB = c.b(context, DisplayManager.class);
        if (objB != null) {
            return (DisplayManager) objB;
        }
        throw new IllegalStateException(e.r("Cannot find system service ", a0.a(DisplayManager.class).b(), ".").toString());
    }
}

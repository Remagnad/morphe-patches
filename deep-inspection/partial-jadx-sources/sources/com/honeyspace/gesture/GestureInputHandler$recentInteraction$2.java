package com.honeyspace.gesture;

import com.honeyspace.gesture.recentinteraction.RecentInteraction;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes.dex */
public final class GestureInputHandler$recentInteraction$2 extends k implements a {
    final /* synthetic */ GestureInputHandler this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public GestureInputHandler$recentInteraction$2(GestureInputHandler gestureInputHandler) {
        super(0);
        this.this$0 = gestureInputHandler;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final RecentInteraction mo181invoke() {
        return this.this$0.getRecentInteractionProvider().get();
    }
}

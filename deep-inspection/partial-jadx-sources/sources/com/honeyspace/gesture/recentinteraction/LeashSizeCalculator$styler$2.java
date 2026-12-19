package com.honeyspace.gesture.recentinteraction;

import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.ui.common.taskChangerLayout.RecentStyler;
import com.honeyspace.ui.common.taskChangerLayout.RecentStylerEntryPoint;
import dagger.hilt.EntryPoints;
import kotlin.jvm.internal.k;
import kotlinx.coroutines.CoroutineScope;
import um.a;

/* JADX INFO: loaded from: classes.dex */
public final class LeashSizeCalculator$styler$2 extends k implements a {
    final /* synthetic */ CoroutineScope $sessionScope;
    final /* synthetic */ LeashSizeCalculator this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public LeashSizeCalculator$styler$2(LeashSizeCalculator leashSizeCalculator, CoroutineScope coroutineScope) {
        super(0);
        this.this$0 = leashSizeCalculator;
        this.$sessionScope = coroutineScope;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final RecentStyler mo181invoke() {
        RecentStyler recentStyler = ((RecentStylerEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(this.this$0.context), RecentStylerEntryPoint.class)).getRecentStyler();
        recentStyler.setRecentStyleData(recentStyler.getGesture(), this.$sessionScope, this.this$0.getWindowContext());
        return recentStyler;
    }
}

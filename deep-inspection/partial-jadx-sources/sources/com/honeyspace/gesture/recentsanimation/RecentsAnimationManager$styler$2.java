package com.honeyspace.gesture.recentsanimation;

import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.ui.common.taskChangerLayout.RecentStyler;
import com.honeyspace.ui.common.taskChangerLayout.RecentStylerEntryPoint;
import dagger.hilt.EntryPoints;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes.dex */
public final class RecentsAnimationManager$styler$2 extends k implements um.a {
    final /* synthetic */ RecentsAnimationManager this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public RecentsAnimationManager$styler$2(RecentsAnimationManager recentsAnimationManager) {
        super(0);
        this.this$0 = recentsAnimationManager;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final RecentStyler mo181invoke() {
        return ((RecentStylerEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(this.this$0.getContext()), RecentStylerEntryPoint.class)).getRecentStyler();
    }
}

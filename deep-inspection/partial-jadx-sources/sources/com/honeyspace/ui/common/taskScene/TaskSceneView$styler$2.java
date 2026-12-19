package com.honeyspace.ui.common.taskScene;

import android.content.Context;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.ui.common.taskChangerLayout.RecentStyler;
import com.honeyspace.ui.common.taskChangerLayout.RecentStylerEntryPoint;
import dagger.hilt.EntryPoints;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class TaskSceneView$styler$2 extends k implements a {
    final /* synthetic */ TaskSceneView this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public TaskSceneView$styler$2(TaskSceneView taskSceneView) {
        super(0);
        this.this$0 = taskSceneView;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final RecentStyler mo181invoke() {
        Context context = this.this$0.getContext();
        gi.k.l(context, "context");
        return ((RecentStylerEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context), RecentStylerEntryPoint.class)).getRecentStyler();
    }
}

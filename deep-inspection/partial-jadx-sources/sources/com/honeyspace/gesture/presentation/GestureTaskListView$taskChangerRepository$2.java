package com.honeyspace.gesture.presentation;

import android.content.Context;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.ui.common.taskChangerLayout.TaskChangerRepository;
import com.honeyspace.ui.common.taskChangerLayout.TaskChangerRepositoryEntryPoint;
import dagger.hilt.EntryPoints;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes.dex */
public final class GestureTaskListView$taskChangerRepository$2 extends k implements um.a {
    final /* synthetic */ Context $context;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public GestureTaskListView$taskChangerRepository$2(Context context) {
        super(0);
        this.$context = context;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final TaskChangerRepository mo181invoke() {
        return ((TaskChangerRepositoryEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(this.$context), TaskChangerRepositoryEntryPoint.class)).getTaskChangerRepository();
    }
}

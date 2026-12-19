package com.honeyspace.ui.common.taskbar;

import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.common.utils.ContextExtensionKt;
import dagger.hilt.EntryPoints;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class TaskbarControllerImpl$windowBounds$2 extends k implements a {
    final /* synthetic */ TaskbarControllerImpl this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public TaskbarControllerImpl$windowBounds$2(TaskbarControllerImpl taskbarControllerImpl) {
        super(0);
        this.this$0 = taskbarControllerImpl;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final WindowBounds mo181invoke() {
        return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(this.this$0.applicationContext), SingletonEntryPoint.class)).getHoneySpaceUtility().getWindowBound(this.this$0.windowContext);
    }
}

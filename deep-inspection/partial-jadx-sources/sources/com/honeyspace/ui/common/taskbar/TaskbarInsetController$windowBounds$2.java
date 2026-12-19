package com.honeyspace.ui.common.taskbar;

import android.content.Context;
import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.common.utils.HoneySpaceUtility;
import dagger.hilt.EntryPoints;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class TaskbarInsetController$windowBounds$2 extends k implements a {
    final /* synthetic */ TaskbarInsetController this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public TaskbarInsetController$windowBounds$2(TaskbarInsetController taskbarInsetController) {
        super(0);
        this.this$0 = taskbarInsetController;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final WindowBounds mo181invoke() {
        Context context = this.this$0.context;
        if (context == null) {
            gi.k.Z("context");
            throw null;
        }
        HoneySpaceUtility honeySpaceUtility = ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context), SingletonEntryPoint.class)).getHoneySpaceUtility();
        Context context2 = this.this$0.context;
        if (context2 != null) {
            return honeySpaceUtility.getWindowBound(context2);
        }
        gi.k.Z("context");
        throw null;
    }
}

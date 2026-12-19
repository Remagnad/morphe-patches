package com.honeyspace.ui.common.taskbar;

import android.content.res.Configuration;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.Honey;
import kotlin.jvm.internal.k;
import mm.n;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class TaskbarControllerImpl$componentCallback$1$onConfigurationChanged$1 extends k implements a {
    final /* synthetic */ Configuration $newConfig;
    final /* synthetic */ TaskbarControllerImpl this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public TaskbarControllerImpl$componentCallback$1$onConfigurationChanged$1(TaskbarControllerImpl taskbarControllerImpl, Configuration configuration) {
        super(0);
        this.this$0 = taskbarControllerImpl;
        this.$newConfig = configuration;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final n mo181invoke() {
        LogTagBuildersKt.info(this.this$0, "onConfigurationChanged " + this.$newConfig.orientation);
        this.this$0.config = this.$newConfig;
        Honey honey = this.this$0.taskbarPot;
        if (honey == null) {
            return null;
        }
        TaskbarControllerImpl taskbarControllerImpl = this.this$0;
        Configuration configuration = this.$newConfig;
        taskbarControllerImpl.getWindowBounds().update(taskbarControllerImpl.windowContext);
        taskbarControllerImpl.taskbarVisibilityController.configurationChanged(configuration);
        ((TaskbarConfigurationHandler) honey).configurationChanged(configuration);
        return n.f17980a;
    }
}

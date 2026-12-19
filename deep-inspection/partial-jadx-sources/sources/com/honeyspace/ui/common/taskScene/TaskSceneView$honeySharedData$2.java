package com.honeyspace.ui.common.taskScene;

import android.content.Context;
import android.view.Display;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneyGeneratedComponentManagerEntryPoint;
import com.honeyspace.common.di.HoneySpaceComponent;
import com.honeyspace.common.di.HoneySpaceComponentEntryPoint;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.sdk.HoneySharedData;
import dagger.hilt.EntryPoints;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class TaskSceneView$honeySharedData$2 extends k implements a {
    final /* synthetic */ TaskSceneView this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public TaskSceneView$honeySharedData$2(TaskSceneView taskSceneView) {
        super(0);
        this.this$0 = taskSceneView;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final HoneySharedData mo181invoke() {
        Context context = this.this$0.getContext();
        gi.k.l(context, "context");
        HoneyGeneratedComponentManager<HoneySpaceComponent> honeySpaceComponent = ((HoneyGeneratedComponentManagerEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context), HoneyGeneratedComponentManagerEntryPoint.class)).getHoneySpaceComponent();
        Display display = this.this$0.getContext().getDisplay();
        return ((HoneySpaceComponentEntryPoint) EntryPoints.get(honeySpaceComponent.generatedComponent(display != null ? display.getDisplayId() : 0), HoneySpaceComponentEntryPoint.class)).getHoneySharedData();
    }
}

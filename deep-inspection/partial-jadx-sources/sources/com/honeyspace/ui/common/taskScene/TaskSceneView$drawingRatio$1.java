package com.honeyspace.ui.common.taskScene;

import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class TaskSceneView$drawingRatio$1 extends k implements a {
    final /* synthetic */ TaskSceneView this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public TaskSceneView$drawingRatio$1(TaskSceneView taskSceneView) {
        super(0);
        this.this$0 = taskSceneView;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Float mo181invoke() {
        return Float.valueOf((this.this$0.getScaleX() * this.this$0.getMeasuredWidth()) / (this.this$0.getScaleY() * this.this$0.getMeasuredHeight()));
    }
}

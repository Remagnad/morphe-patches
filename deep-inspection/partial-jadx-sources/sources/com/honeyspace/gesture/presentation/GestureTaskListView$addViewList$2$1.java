package com.honeyspace.gesture.presentation;

import com.honeyspace.ui.common.taskScene.GestureSlimTaskSceneView;
import com.honeyspace.ui.common.taskScene.GestureTaskSceneView;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes.dex */
public final class GestureTaskListView$addViewList$2$1 extends k implements um.a {
    final /* synthetic */ GestureTaskListView this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public GestureTaskListView$addViewList$2$1(GestureTaskListView gestureTaskListView) {
        super(0);
        this.this$0 = gestureTaskListView;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final GestureTaskSceneView mo181invoke() {
        return new GestureSlimTaskSceneView(this.this$0.getWindowContext());
    }
}

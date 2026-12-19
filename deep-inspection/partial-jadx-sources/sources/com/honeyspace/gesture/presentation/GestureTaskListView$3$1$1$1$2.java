package com.honeyspace.gesture.presentation;

import android.graphics.PointF;
import android.view.View;
import com.honeyspace.ui.common.taskScene.TaskSceneView;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes.dex */
public final class GestureTaskListView$3$1$1$1$2 extends k implements um.a {
    final /* synthetic */ View $child;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public GestureTaskListView$3$1$1$1$2(View view) {
        super(0);
        this.$child = view;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final PointF mo181invoke() {
        return new PointF(((TaskSceneView) this.$child).getScaleX(), ((TaskSceneView) this.$child).getScaleY());
    }
}

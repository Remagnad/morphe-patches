package com.honeyspace.gesture.presentation;

import android.view.View;
import com.honeyspace.common.utils.ViewExtensionKt;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes.dex */
public final class GestureTaskListView$3$1$1$1$1 extends k implements um.a {
    final /* synthetic */ View $child;
    final /* synthetic */ GestureTaskListView this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public GestureTaskListView$3$1$1$1$1(View view, GestureTaskListView gestureTaskListView) {
        super(0);
        this.$child = view;
        this.this$0 = gestureTaskListView;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Float mo181invoke() {
        View view = this.$child;
        gi.k.l(view, "child");
        float measuredRatio = ViewExtensionKt.getMeasuredRatio(view);
        GestureTaskListView gestureTaskListView = this.this$0;
        View view2 = this.$child;
        gi.k.l(view2, "child");
        return Float.valueOf(gestureTaskListView.getScaleRatio(view2) * measuredRatio);
    }
}

package com.honeyspace.gesture.presentation;

import mm.n;

/* JADX INFO: loaded from: classes.dex */
public /* synthetic */ class GestureTaskListView$scrollScaleUpAnimationHelper$1 extends kotlin.jvm.internal.a implements um.f {
    public GestureTaskListView$scrollScaleUpAnimationHelper$1(Object obj) {
        super(3, obj, GestureTaskListView.class, "updateLeashWithRunningTaskView", "updateLeashWithRunningTaskView(FFFZ)V", 0);
    }

    @Override // um.f
    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
        invoke(((Number) obj).floatValue(), ((Number) obj2).floatValue(), ((Number) obj3).floatValue());
        return n.f17980a;
    }

    public final void invoke(float f10, float f11, float f12) {
        GestureTaskListView.updateLeashWithRunningTaskView$default((GestureTaskListView) this.receiver, f10, f11, f12, false, 8, null);
    }
}

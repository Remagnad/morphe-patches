package com.honeyspace.ui.common.taskScene;

import android.graphics.RectF;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class GestureTaskSceneView$getShrinkCornerRadius$sceneRadiusFactor$1 extends k implements a {
    final /* synthetic */ RectF $sceneCoordinate;
    final /* synthetic */ GestureTaskSceneView this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public GestureTaskSceneView$getShrinkCornerRadius$sceneRadiusFactor$1(GestureTaskSceneView gestureTaskSceneView, RectF rectF) {
        super(0);
        this.this$0 = gestureTaskSceneView;
        this.$sceneCoordinate = rectF;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Float mo181invoke() {
        float scaleX = this.this$0.getScaleX() * this.this$0.getMeasuredWidth();
        float fWidth = this.$sceneCoordinate.width();
        if (!(fWidth == 0.0f)) {
            scaleX /= fWidth;
        }
        return Float.valueOf(scaleX);
    }
}

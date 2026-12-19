package com.honeyspace.ui.common.taskScene;

import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class GestureTaskSceneView$getShrinkCornerRadius$1$1 extends k implements a {
    final /* synthetic */ float $sceneRadius;
    final /* synthetic */ a $sceneRadiusFactor;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public GestureTaskSceneView$getShrinkCornerRadius$1$1(float f10, a aVar) {
        super(0);
        this.$sceneRadius = f10;
        this.$sceneRadiusFactor = aVar;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Float mo181invoke() {
        return Float.valueOf(((Number) this.$sceneRadiusFactor.mo181invoke()).floatValue() * this.$sceneRadius);
    }
}

package com.honeyspace.ui.common.taskScene;

import android.graphics.RectF;
import gi.k;
import java.util.List;
import uh.a;

/* JADX INFO: loaded from: classes2.dex */
public final class RightType extends SceneType {
    public static final RightType INSTANCE = new RightType();

    private RightType() {
    }

    @Override // com.honeyspace.ui.common.taskScene.SceneType
    public List<float[]> getFullCornerRadii(float f10, float f11) {
        return a.P(new float[]{f10, f10, f11, f11, f11, f11, f11, f11}, new float[]{f11, f11, f10, f10, f10, f10, f11, f11}, new float[]{f11, f11, f11, f11, f11, f11, f10, f10});
    }

    @Override // com.honeyspace.ui.common.taskScene.SceneType
    public List<RectF> getSplitRegion(List<? extends RectF> list) {
        k.m(list, "splitBounds");
        return a.P(list.get(0), TaskSceneExtensionKt.unionRect(list.get(1), list.get(3)), list.get(2));
    }
}

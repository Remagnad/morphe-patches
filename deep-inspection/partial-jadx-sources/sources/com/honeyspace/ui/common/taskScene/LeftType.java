package com.honeyspace.ui.common.taskScene;

import android.graphics.RectF;
import gi.k;
import java.util.List;
import uh.a;

/* JADX INFO: loaded from: classes2.dex */
public final class LeftType extends SceneType {
    public static final LeftType INSTANCE = new LeftType();

    private LeftType() {
    }

    @Override // com.honeyspace.ui.common.taskScene.SceneType
    public List<float[]> getFullCornerRadii(float f10, float f11) {
        return a.P(new float[]{f10, f10, f11, f11, f11, f11, f10, f10}, new float[]{f11, f11, f10, f10, f11, f11, f11, f11}, new float[]{f11, f11, f11, f11, f10, f10, f11, f11});
    }

    @Override // com.honeyspace.ui.common.taskScene.SceneType
    public List<RectF> getSplitRegion(List<? extends RectF> list) {
        k.m(list, "splitBounds");
        return a.P(TaskSceneExtensionKt.unionRect(list.get(0), list.get(2)), list.get(1), list.get(3));
    }
}

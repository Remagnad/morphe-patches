package com.honeyspace.ui.common.taskScene;

import android.graphics.RectF;
import gi.k;
import java.util.List;
import uh.a;

/* JADX INFO: loaded from: classes2.dex */
public final class HorizontalType extends SceneType {
    public static final HorizontalType INSTANCE = new HorizontalType();

    private HorizontalType() {
    }

    @Override // com.honeyspace.ui.common.taskScene.SceneType
    public List<float[]> getFullCornerRadii(float f10, float f11) {
        return a.P(new float[]{f10, f10, f11, f11, f11, f11, f10, f10}, new float[]{f11, f11, f10, f10, f10, f10, f11, f11});
    }

    @Override // com.honeyspace.ui.common.taskScene.SceneType
    public List<RectF> getSplitRegion(List<? extends RectF> list) {
        k.m(list, "splitBounds");
        return a.P(list.get(0), list.get(1));
    }

    @Override // com.honeyspace.ui.common.taskScene.SceneType
    public List<RectF> getSplitWindowBounds(RectF rectF, SceneBoundInfo sceneBoundInfo, RectF rectF2, boolean z2) {
        k.m(rectF, "windowBound");
        k.m(sceneBoundInfo, "sceneBoundInfo");
        k.m(rectF2, "windowInsets");
        List<RectF> listSplitQuarter = TaskSceneExtensionKt.splitQuarter(rectF, sceneBoundInfo);
        RectF rectF3 = listSplitQuarter.get(2);
        float f10 = rectF2.left;
        float f11 = rectF2.bottom;
        RectF rectF4 = listSplitQuarter.get(3);
        float f12 = rectF2.bottom;
        return a.P(TaskSceneExtensionKt.insetOrExpand(listSplitQuarter.get(0), z2, rectF2.left, rectF2.top, 0.0f, rectF2.bottom), TaskSceneExtensionKt.insetOrExpand(listSplitQuarter.get(1), z2, 0.0f, rectF2.top, rectF2.right, rectF2.bottom), TaskSceneExtensionKt.insetOrExpand(rectF3, z2, f10, -f11, 0.0f, f11), TaskSceneExtensionKt.insetOrExpand(rectF4, z2, 0.0f, -f12, rectF2.right, f12));
    }
}

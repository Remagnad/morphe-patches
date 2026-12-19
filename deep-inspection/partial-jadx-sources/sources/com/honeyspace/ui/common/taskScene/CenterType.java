package com.honeyspace.ui.common.taskScene;

import android.graphics.RectF;
import gi.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class CenterType extends FitType {
    public static final CenterType INSTANCE = new CenterType();

    private CenterType() {
    }

    @Override // com.honeyspace.ui.common.taskScene.FitType
    public RectF getDestFullCropBounds(RectF rectF, float f10, float f11) {
        k.m(rectF, "splitRegion");
        return FitType.getFitBounds$default(this, rectF, f10, TaskSceneExtensionKt.isNarrowerThan(rectF, f10), f11, 0, 16, null);
    }

    @Override // com.honeyspace.ui.common.taskScene.FitType
    public RectF getDestShrinkCropBounds(RectF rectF, float f10, float f11) {
        k.m(rectF, "splitRegion");
        return FitType.getFitBounds$default(this, rectF, f10, TaskSceneExtensionKt.isNarrowerThan(rectF, f10), f11, 0, 16, null);
    }

    @Override // com.honeyspace.ui.common.taskScene.FitType
    public RectF getFitBounds(RectF rectF, float f10, a aVar, float f11, int i6) {
        k.m(rectF, "srcBound");
        k.m(aVar, "comparator");
        RectF rectFScaling = TaskSceneExtensionKt.scaling(TaskSceneExtensionKt.getFitSize(rectF, ((Boolean) aVar.mo181invoke()).booleanValue(), f10), f11);
        rectFScaling.offsetTo(rectF.left + ((rectF.width() - rectFScaling.width()) / 2.0f), rectF.top + ((rectF.height() - rectFScaling.height()) / 2.0f));
        return rectFScaling;
    }

    @Override // com.honeyspace.ui.common.taskScene.FitType
    public RectF getSrcFullCropBounds(RectF rectF, RectF rectF2, int i6) {
        k.m(rectF, "thumbnailSize");
        k.m(rectF2, "splitRegion");
        return rectF;
    }

    @Override // com.honeyspace.ui.common.taskScene.FitType
    public RectF getSrcShrinkCropBounds(RectF rectF, float f10, int i6) {
        k.m(rectF, "thumbnailBound");
        return rectF;
    }
}

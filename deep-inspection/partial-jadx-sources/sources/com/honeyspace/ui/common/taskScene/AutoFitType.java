package com.honeyspace.ui.common.taskScene;

import android.graphics.PointF;
import android.graphics.RectF;
import gi.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class AutoFitType extends FitType {
    public static final AutoFitType INSTANCE = new AutoFitType();

    private AutoFitType() {
    }

    @Override // com.honeyspace.ui.common.taskScene.FitType
    public RectF getFitBounds(RectF rectF, float f10, a aVar, float f11, int i6) {
        k.m(rectF, "srcBound");
        k.m(aVar, "comparator");
        RectF fitSize = TaskSceneExtensionKt.getFitSize(rectF, ((Boolean) aVar.mo181invoke()).booleanValue(), f10);
        PointF startOffset = FitTypeKt.getStartOffset(i6, rectF, fitSize);
        fitSize.offset(rectF.left + startOffset.x, rectF.top + startOffset.y);
        return fitSize;
    }
}

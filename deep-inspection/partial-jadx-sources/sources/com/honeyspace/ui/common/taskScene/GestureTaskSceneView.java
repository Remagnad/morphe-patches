package com.honeyspace.ui.common.taskScene;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Insets;
import android.graphics.Matrix;
import android.graphics.PointF;
import android.graphics.RectF;
import android.util.AttributeSet;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.ui.common.taskChangerLayout.RecentStyler;
import gi.k;
import java.util.List;
import mm.f;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public class GestureTaskSceneView extends TaskSceneView {
    private final String tag;

    public GestureTaskSceneView(Context context) {
        super(context);
        this.tag = "GestureTaskSceneView";
        WindowBounds windowBounds = getStyler().getGesture().getValue().getWindowBounds();
        Insets insetsIgnoreCutout = windowBounds.getInsetsIgnoreCutout();
        float f10 = insetsIgnoreCutout.top + insetsIgnoreCutout.bottom;
        setPivotX(TaskSceneExtensionKt.divide(windowBounds.getBounds().width(), (insetsIgnoreCutout.left + insetsIgnoreCutout.right) / insetsIgnoreCutout.left, 2.0f));
        setPivotY(TaskSceneExtensionKt.divide(windowBounds.getBounds().height(), f10 / insetsIgnoreCutout.top, 2.0f));
    }

    @Override // com.honeyspace.ui.common.taskScene.TaskSceneView
    public List<Float> getDestFullCropBoundsCompareRatio(List<? extends RectF> list, RectF rectF, RectF rectF2) {
        k.m(list, "thumbnailSize");
        k.m(rectF, "shrinkSceneSize");
        k.m(rectF2, "windowBound");
        return TaskSceneExtensionKt.getRatio(list);
    }

    @Override // com.honeyspace.ui.common.taskScene.TaskSceneView
    public List<Float> getDestShrinkCropBoundsCompareRatio(List<? extends RectF> list, RectF rectF, RectF rectF2) {
        k.m(list, "availThumbnailBounds");
        k.m(rectF, "windowBound");
        k.m(rectF2, "shrinkSceneSize");
        return TaskSceneExtensionKt.scaling(TaskSceneExtensionKt.getRatio(list), TaskSceneExtensionKt.getRatio(rectF) / TaskSceneExtensionKt.getRatio(rectF2));
    }

    @Override // com.honeyspace.ui.common.taskScene.TaskSceneView
    public f getProgressRange(PointF pointF, RectF rectF) {
        k.m(pointF, "sceneFullyScale");
        k.m(rectF, "sceneCoordinate");
        return new f(Float.valueOf(TaskSceneExtensionKt.getRatio(rectF)), Float.valueOf(ViewExtensionKt.getMeasuredRatio(this)));
    }

    @Override // com.honeyspace.ui.common.taskScene.TaskSceneView
    public RecentStyler.RecentStyleData getRecentStyleData() {
        return getStyler().getGesture().getValue();
    }

    @Override // com.honeyspace.ui.common.taskScene.TaskSceneView
    public a getShrinkCornerRadius(float f10, RectF rectF) {
        k.m(rectF, "sceneCoordinate");
        GestureTaskSceneView$getShrinkCornerRadius$sceneRadiusFactor$1 gestureTaskSceneView$getShrinkCornerRadius$sceneRadiusFactor$1 = new GestureTaskSceneView$getShrinkCornerRadius$sceneRadiusFactor$1(this, rectF);
        getRecentStyleData();
        return new GestureTaskSceneView$getShrinkCornerRadius$1$1(f10, gestureTaskSceneView$getShrinkCornerRadius$sceneRadiusFactor$1);
    }

    @Override // com.honeyspace.ui.common.taskScene.TaskSceneView
    public RectF getShrinkSceneBound(RectF rectF, RectF rectF2, RectF rectF3, PointF pointF) {
        k.m(rectF, "windowBound");
        k.m(rectF2, "windowInsets");
        k.m(rectF3, "sceneSize");
        k.m(pointF, "sceneScale");
        return TaskSceneExtensionKt.inset(rectF3, rectF2);
    }

    @Override // com.honeyspace.ui.common.taskScene.TaskSceneView, android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    @Override // com.honeyspace.ui.common.taskScene.TaskSceneView
    public boolean needStagePaints(SceneStateInfo sceneStateInfo) {
        k.m(sceneStateInfo, "sceneStateInfo");
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:12:0x0027  */
    @Override // com.honeyspace.ui.common.taskScene.TaskSceneView, android.view.View
    public void onDraw(Canvas canvas) {
        k.m(canvas, "canvas");
        PointF pointF = (PointF) getViewScaleEffect().mo181invoke();
        if (pointF.x == 0.0f) {
            pointF = new PointF(1.0f, 1.0f);
        } else {
            if (pointF.y == 0.0f) {
                pointF = new PointF(1.0f, 1.0f);
            }
        }
        Matrix recoverMatrix = getRecoverMatrix(pointF);
        SceneStateInfo sceneStateInfo = getSceneStateInfo();
        float fFloatValue = ((Number) getDrawingRatio().mo181invoke()).floatValue();
        TaskSceneExtensionKt.drawPathWithRadii(getBackgroundPaints(), canvas, TaskSceneExtensionKt.scaling(sceneStateInfo.getDestBgCropBounds(fFloatValue), pointF), sceneStateInfo.getCornerRadii(fFloatValue), recoverMatrix);
        TaskSceneExtensionKt.drawPathWithRadii(TaskSceneExtensionKt.setLocalMatrix(getForegroundPaints(), sceneStateInfo.getPositionMatrix(fFloatValue), getRotateMatrix()), canvas, TaskSceneExtensionKt.scaling(sceneStateInfo.getDestCropBounds(fFloatValue), pointF), sceneStateInfo.getCornerRadii(fFloatValue), recoverMatrix);
    }

    public GestureTaskSceneView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.tag = "GestureTaskSceneView";
        WindowBounds windowBounds = getStyler().getGesture().getValue().getWindowBounds();
        Insets insetsIgnoreCutout = windowBounds.getInsetsIgnoreCutout();
        float f10 = insetsIgnoreCutout.top + insetsIgnoreCutout.bottom;
        setPivotX(TaskSceneExtensionKt.divide(windowBounds.getBounds().width(), (insetsIgnoreCutout.left + insetsIgnoreCutout.right) / insetsIgnoreCutout.left, 2.0f));
        setPivotY(TaskSceneExtensionKt.divide(windowBounds.getBounds().height(), f10 / insetsIgnoreCutout.top, 2.0f));
    }

    public GestureTaskSceneView(Context context, AttributeSet attributeSet, int i6) {
        super(context, attributeSet, i6);
        this.tag = "GestureTaskSceneView";
        WindowBounds windowBounds = getStyler().getGesture().getValue().getWindowBounds();
        Insets insetsIgnoreCutout = windowBounds.getInsetsIgnoreCutout();
        float f10 = insetsIgnoreCutout.top + insetsIgnoreCutout.bottom;
        setPivotX(TaskSceneExtensionKt.divide(windowBounds.getBounds().width(), (insetsIgnoreCutout.left + insetsIgnoreCutout.right) / insetsIgnoreCutout.left, 2.0f));
        setPivotY(TaskSceneExtensionKt.divide(windowBounds.getBounds().height(), f10 / insetsIgnoreCutout.top, 2.0f));
    }
}

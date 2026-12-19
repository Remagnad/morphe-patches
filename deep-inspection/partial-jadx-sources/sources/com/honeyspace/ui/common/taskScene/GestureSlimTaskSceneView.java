package com.honeyspace.ui.common.taskScene;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.PointF;
import android.graphics.RectF;
import android.util.AttributeSet;
import com.honeyspace.ui.common.R;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class GestureSlimTaskSceneView extends GestureTaskSceneView {
    private int backgroundPaintColor;
    private final int slimBackgroundColor;

    public GestureSlimTaskSceneView(Context context) {
        super(context);
        int color = getResources().getColor(R.color.task_scene_slim_background_color, null);
        this.slimBackgroundColor = color;
        this.backgroundPaintColor = color;
    }

    private final void mergeDestShrinkBgCropBounds(List<? extends RectF> list) {
        RectF rectF = new RectF();
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            rectF.union((RectF) it.next());
        }
        Iterator<T> it2 = list.iterator();
        while (it2.hasNext()) {
            ((RectF) it2.next()).set(rectF);
        }
    }

    @Override // com.honeyspace.ui.common.taskScene.TaskSceneView
    public List<Integer> getBackgroundPaintColor(List<Integer> list, boolean z2, boolean z3) {
        k.m(list, "windowingModes");
        boolean zIsFreeFormStyle = TaskSceneExtensionKt.isFreeFormStyle(list, z2, z3);
        int color = getResources().getColor(R.color.task_scene_slim_background_color, null);
        Resources resources = getResources();
        k.l(resources, "resources");
        int iBackgroundColor = TaskSceneViewKt.backgroundColor(zIsFreeFormStyle, color, resources);
        this.backgroundPaintColor = iBackgroundColor;
        int size = list.size();
        ArrayList arrayList = new ArrayList(size);
        for (int i6 = 0; i6 < size; i6++) {
            arrayList.add(Integer.valueOf(iBackgroundColor));
        }
        return arrayList;
    }

    /* JADX WARN: Code duplicated, block: B:12:0x0027  */
    @Override // com.honeyspace.ui.common.taskScene.GestureTaskSceneView, com.honeyspace.ui.common.taskScene.TaskSceneView, android.view.View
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
        TaskSceneExtensionKt.drawPathWithRadii(TaskSceneExtensionKt.setColor(getBackgroundPaints(), sceneStateInfo.getColor(fFloatValue, this.slimBackgroundColor, this.backgroundPaintColor)), canvas, TaskSceneExtensionKt.scaling(sceneStateInfo.getDestBgCropBounds(fFloatValue), pointF), sceneStateInfo.getCornerRadii(fFloatValue), recoverMatrix);
        TaskSceneExtensionKt.drawPathWithRadii(TaskSceneExtensionKt.setLocalMatrix(TaskSceneExtensionKt.setAlpha(getForegroundPaints(), sceneStateInfo.getAlpha(fFloatValue)), sceneStateInfo.getPositionMatrix(fFloatValue), getRotateMatrix()), canvas, TaskSceneExtensionKt.scaling(sceneStateInfo.getDestCropBounds(fFloatValue), pointF), sceneStateInfo.getCornerRadii(fFloatValue), recoverMatrix);
    }

    @Override // com.honeyspace.ui.common.taskScene.TaskSceneView
    public void setSceneData(List<TaskSceneData> list, a aVar, a aVar2) {
        k.m(list, "thumbnailData");
        k.m(aVar, "drawingProgress");
        k.m(aVar2, "viewScaleEffect");
        super.setSceneData(list, aVar, aVar2);
        mergeDestShrinkBgCropBounds(getSceneStateInfo().getDestShrinkBgCropBounds());
    }

    public GestureSlimTaskSceneView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        int color = getResources().getColor(R.color.task_scene_slim_background_color, null);
        this.slimBackgroundColor = color;
        this.backgroundPaintColor = color;
    }

    public GestureSlimTaskSceneView(Context context, AttributeSet attributeSet, int i6) {
        super(context, attributeSet, i6);
        int color = getResources().getColor(R.color.task_scene_slim_background_color, null);
        this.slimBackgroundColor = color;
        this.backgroundPaintColor = color;
    }
}

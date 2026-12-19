package com.honeyspace.ui.common.taskScene;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.PointF;
import android.graphics.RectF;
import android.util.AttributeSet;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.ui.common.R;
import com.honeyspace.ui.common.taskChangerLayout.RecentStyler;
import com.honeyspace.ui.common.util.ColorMaker;
import gi.k;
import java.util.ArrayList;
import java.util.List;
import mm.f;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class SlimTaskSceneView extends TaskSceneView {
    public SlimTaskSceneView(Context context) {
        super(context);
    }

    private final SceneStateInfo createSceneStateInfo(WindowBounds windowBounds, a aVar, float f10, f fVar) {
        SceneBoundInfo sceneBoundInfo = new SceneBoundInfo(getSplitBounds().getSceneRatio(), getSplitBounds().getDividerRatio());
        Context context = getContext();
        k.l(context, "context");
        SceneBoundInfo sceneBoundInfoSwap = sceneBoundInfo.swap(TaskSceneExtensionKt.needSwapInfo(context, getSplitBounds().getAppsStackedVertically()));
        SceneType sceneType = getSceneType(TaskSceneExtensionKt.getWindowingMode(getTasks()), sceneBoundInfoSwap.getDividerRatio(), getSplitBounds().getAppsStackedVertically(), getSplitBounds().getCellPosition());
        RectF size = TaskSceneExtensionKt.setSize(new RectF(), getStyler().getRecent().getValue().getSceneCoordinate().width(), getStyler().getRecent().getValue().getSceneCoordinate().height());
        List<RectF> splitRegion = sceneType.getSplitRegion(TaskSceneExtensionKt.splitQuarter(size, TaskSceneExtensionKt.getShrinkSceneBoundInfo(TaskSceneExtensionKt.hasStage(TaskSceneExtensionKt.getWindowingMode(getTasks())), sceneBoundInfoSwap, sceneType, new RectF(windowBounds.getBounds()), TaskSceneExtensionKt.toRectF(windowBounds.getInsetsIgnoreCutout()))));
        List list = null;
        List list2 = null;
        List list3 = null;
        List list4 = null;
        List list5 = null;
        List list6 = null;
        ArrayList arrayListC = uh.a.c(size);
        ArrayList arrayListC2 = uh.a.c(size);
        RectF rectF = null;
        float[][] fArr = new float[1][];
        float[] fArr2 = new float[8];
        for (int i6 = 0; i6 < 8; i6++) {
            fArr2[i6] = f10;
        }
        fArr[0] = fArr2;
        return new SceneStateInfo(splitRegion, list, list2, list3, list4, list5, list6, arrayListC, arrayListC2, rectF, aVar, uh.a.c(fArr), 0.0f, ((Number) fVar.f17966e).floatValue(), ((Number) fVar.f17967h).floatValue(), 4734, null);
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
    }

    @Override // com.honeyspace.ui.common.taskScene.TaskSceneView
    public void setSceneData(List<TaskSceneData> list, a aVar, a aVar2) {
        k.m(list, "thumbnailData");
        k.m(aVar, "drawingProgress");
        k.m(aVar2, "viewScaleEffect");
        setDrawingRatio(aVar);
        RecentStyler.RecentStyleData recentStyleData = getRecentStyleData();
        setSceneStateInfo(createSceneStateInfo(recentStyleData.getWindowBounds(), getShrinkCornerRadius(recentStyleData.getSceneRadius(), recentStyleData.getSceneCoordinate()), recentStyleData.getDeviceRadius(), getProgressRange(recentStyleData.getSceneFullyScale(), recentStyleData.getSceneCoordinate())));
        List<Paint> backgroundPaints = getBackgroundPaints();
        backgroundPaints.clear();
        Paint paint = new Paint(1);
        paint.setColor(getResources().getColor(R.color.task_scene_slim_background_color, null));
        paint.setColorFilter(ColorMaker.Companion.makeColorTintColorFilter(getResources().getColor(R.color.task_scene_color_filter, null), getColorFilter()));
        backgroundPaints.addAll(uh.a.c(paint));
        setViewScaleEffect(aVar2);
        invalidate();
    }

    public SlimTaskSceneView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
    }

    public SlimTaskSceneView(Context context, AttributeSet attributeSet, int i6) {
        super(context, attributeSet, i6);
    }
}

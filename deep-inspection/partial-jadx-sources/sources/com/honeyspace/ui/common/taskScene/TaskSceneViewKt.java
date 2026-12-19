package com.honeyspace.ui.common.taskScene;

import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.Rect;
import android.graphics.RectF;
import cn.n;
import com.android.systemui.shared.recents.model.Task;
import com.android.systemui.shared.recents.model.ThumbnailData;
import com.android.systemui.surfaceeffects.turbulencenoise.TurbulenceNoiseAnimationConfig;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.ui.common.R;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class TaskSceneViewKt {
    public static final List<Integer> backgroundColor(List<Integer> list, List<Integer> list2, boolean z2, Resources resources, boolean z3) {
        k.m(list, "<this>");
        k.m(list2, ParserConstants.ATTR_COLOR);
        k.m(resources, "resources");
        boolean zIsFreeFormStyle = TaskSceneExtensionKt.isFreeFormStyle(list, z2, z3);
        ArrayList arrayList = new ArrayList(n.u0(list2, 10));
        Iterator<T> it = list2.iterator();
        while (it.hasNext()) {
            arrayList.add(Integer.valueOf(backgroundColor(zIsFreeFormStyle, ((Number) it.next()).intValue(), resources)));
        }
        return arrayList;
    }

    public static final List<Integer> getAppearance(List<? extends ThumbnailData> list) {
        k.m(list, "<this>");
        ArrayList arrayList = new ArrayList(n.u0(list, 10));
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            arrayList.add(Integer.valueOf(((ThumbnailData) it.next()).appearance));
        }
        return arrayList;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List<Integer> getColorBackground(List<? extends Task> list) {
        ArrayList arrayList = new ArrayList(n.u0(list, 10));
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            arrayList.add(Integer.valueOf(((Task) it.next()).colorBackground | TurbulenceNoiseAnimationConfig.DEFAULT_BACKGROUND_COLOR));
        }
        return arrayList;
    }

    public static final List<RectF> getDestFullBgCropBounds(RectF rectF, RectF rectF2, SceneBoundInfo sceneBoundInfo, SceneBoundInfo sceneBoundInfo2, boolean z2, SceneType sceneType) {
        k.m(rectF, "sceneSize");
        k.m(rectF2, "shrinkSceneBound");
        k.m(sceneBoundInfo, "shrinkSceneBoundInfo");
        k.m(sceneBoundInfo2, "fullSceneBoundInfo");
        k.m(sceneType, "sceneType");
        return sceneType.getSplitRegion(TaskSceneExtensionKt.splitQuarter((RectF) TaskSceneExtensionKt.getFirst(z2, rectF2, rectF), (SceneBoundInfo) TaskSceneExtensionKt.getFirst(z2, sceneBoundInfo, sceneBoundInfo2)));
    }

    public static final List<RectF> getDestFullCropBounds(RectF rectF, RectF rectF2, SceneBoundInfo sceneBoundInfo, SceneBoundInfo sceneBoundInfo2, List<Float> list, boolean z2, SceneType sceneType, List<? extends FitType> list2, List<Float> list3) {
        k.m(rectF, "sceneSize");
        k.m(rectF2, "shrinkSceneBound");
        k.m(sceneBoundInfo, "shrinkSceneBoundInfo");
        k.m(sceneBoundInfo2, "fullSceneBoundInfo");
        k.m(list, "compareRatio");
        k.m(sceneType, "sceneType");
        k.m(list2, "fitType");
        k.m(list3, "fitScale");
        return TaskSceneExtensionKt.getDestFullCropBounds(list2, sceneType.getSplitRegion(TaskSceneExtensionKt.splitQuarter((RectF) TaskSceneExtensionKt.getFirst(z2, rectF2, rectF), (SceneBoundInfo) TaskSceneExtensionKt.getFirst(z2, sceneBoundInfo, sceneBoundInfo2))), list, list3);
    }

    public static final List<RectF> getDestShrinkCropBounds(RectF rectF, SceneBoundInfo sceneBoundInfo, SceneType sceneType, List<Float> list, List<? extends FitType> list2, List<Float> list3) {
        k.m(rectF, "sceneSize");
        k.m(sceneBoundInfo, "shrinkSceneBoundInfo");
        k.m(sceneType, "sceneType");
        k.m(list, "compareRatio");
        k.m(list2, "fitType");
        k.m(list3, "fitScale");
        return TaskSceneExtensionKt.getDestShrinkCropBounds(list2, sceneType.getSplitRegion(TaskSceneExtensionKt.splitQuarter(rectF, sceneBoundInfo)), list, list3);
    }

    public static final List<RectF> getInsets(List<? extends ThumbnailData> list) {
        k.m(list, "<this>");
        ArrayList arrayList = new ArrayList(n.u0(list, 10));
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            Rect rect = ((ThumbnailData) it.next()).insets;
            k.l(rect, "it.insets");
            arrayList.add(new RectF(rect));
        }
        return arrayList;
    }

    public static final List<Integer> getRotation(List<? extends ThumbnailData> list) {
        k.m(list, "<this>");
        ArrayList arrayList = new ArrayList(n.u0(list, 10));
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            arrayList.add(Integer.valueOf(((ThumbnailData) it.next()).rotation));
        }
        return arrayList;
    }

    public static final List<Float> getScale(List<? extends ThumbnailData> list) {
        k.m(list, "<this>");
        ArrayList arrayList = new ArrayList(n.u0(list, 10));
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            arrayList.add(Float.valueOf(((ThumbnailData) it.next()).scale));
        }
        return arrayList;
    }

    public static final List<RectF> getSrcFullCropBounds(List<? extends RectF> list, List<? extends RectF> list2, List<? extends RectF> list3, boolean z2, SceneType sceneType, List<? extends FitType> list4, int i6) {
        k.m(list, "thumbnailSize");
        k.m(list2, "shrinkQuarterBounds");
        k.m(list3, "fullQuarterBounds");
        k.m(sceneType, "sceneType");
        k.m(list4, "fitType");
        return TaskSceneExtensionKt.getSrcFullCropBounds(list4, list, sceneType.getSplitRegion((List) TaskSceneExtensionKt.getFirst(z2, list2, list3)), i6);
    }

    public static /* synthetic */ List getSrcFullCropBounds$default(List list, List list2, List list3, boolean z2, SceneType sceneType, List list4, int i6, int i10, Object obj) {
        if ((i10 & 64) != 0) {
            i6 = 0;
        }
        return getSrcFullCropBounds(list, list2, list3, z2, sceneType, list4, i6);
    }

    public static final List<RectF> getSrcShrinkCropBounds(List<? extends RectF> list, List<Float> list2, List<? extends FitType> list3, int i6) {
        k.m(list, "availThumbnailBounds");
        k.m(list2, "compareRatio");
        k.m(list3, "fitType");
        return TaskSceneExtensionKt.getSrcShrinkCropBounds(list3, list, list2, i6);
    }

    public static /* synthetic */ List getSrcShrinkCropBounds$default(List list, List list2, List list3, int i6, int i10, Object obj) {
        if ((i10 & 8) != 0) {
            i6 = 0;
        }
        return getSrcShrinkCropBounds(list, list2, list3, i6);
    }

    public static final List<Bitmap> getThumbnail(List<? extends ThumbnailData> list) {
        k.m(list, "<this>");
        ArrayList arrayList = new ArrayList(n.u0(list, 10));
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            arrayList.add(((ThumbnailData) it.next()).thumbnail);
        }
        return arrayList;
    }

    public static final List<Integer> getWindowingMode(List<? extends ThumbnailData> list) {
        k.m(list, "<this>");
        ArrayList arrayList = new ArrayList(n.u0(list, 10));
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            arrayList.add(Integer.valueOf(((ThumbnailData) it.next()).windowingMode));
        }
        return arrayList;
    }

    public static final List<Boolean> isRealSnapshot(List<? extends ThumbnailData> list) {
        k.m(list, "<this>");
        ArrayList arrayList = new ArrayList(n.u0(list, 10));
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            arrayList.add(Boolean.valueOf(((ThumbnailData) it.next()).isRealSnapshot));
        }
        return arrayList;
    }

    public static final int backgroundColor(boolean z2, int i6, Resources resources) {
        k.m(resources, "resources");
        return z2 ? resources.getColor(R.color.task_scene_freeform_background_color, null) : i6;
    }
}

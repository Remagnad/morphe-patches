package com.honeyspace.ui.common.taskScene;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.PointF;
import android.graphics.RectF;
import android.util.AttributeSet;
import android.util.FloatProperty;
import android.util.Property;
import android.view.Display;
import android.view.View;
import cn.n;
import com.android.systemui.shared.recents.model.Task;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.R;
import com.honeyspace.ui.common.taskChangerLayout.RecentStyler;
import com.honeyspace.ui.common.util.ColorMaker;
import com.honeyspace.ui.common.util.PercentRatio;
import com.honeyspace.ui.common.util.SplitBounds;
import com.honeyspace.ui.common.util.SplitBoundsKt;
import gi.k;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import kotlin.jvm.internal.f;
import kotlinx.coroutines.flow.MutableStateFlow;
import mm.d;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public class TaskSceneView extends View implements LogTag {
    public static final int ROTATION_360 = 4;
    private final List<Integer> appearance;
    private final List<Paint> backgroundPaints;
    private float colorFilter;
    private a drawingRatio;
    private final List<Paint> foregroundPaints;
    private final d honeySharedData$delegate;
    private final List<Boolean> isCoverLauncherTask;
    private final List<Boolean> isRealSnapshot;
    private boolean isRunning;
    private final List<Matrix> rotateMatrix;
    private SceneStateInfo sceneStateInfo;
    private SplitBounds splitBounds;
    private Paint stagePaints;
    private final d styler$delegate;
    private final String tag;
    private final List<Task> tasks;
    private a viewScaleEffect;
    public static final Companion Companion = new Companion(null);
    private static final Property<TaskSceneView, Float> COLOR_FILTER = new FloatProperty<TaskSceneView>() { // from class: com.honeyspace.ui.common.taskScene.TaskSceneView$Companion$COLOR_FILTER$1
        @Override // android.util.Property
        public Float get(TaskSceneView taskSceneView) {
            k.m(taskSceneView, "object");
            return Float.valueOf(taskSceneView.getColorFilter());
        }

        @Override // android.util.FloatProperty
        public void setValue(TaskSceneView taskSceneView, float f10) {
            k.m(taskSceneView, "object");
            taskSceneView.setColorFilter(f10);
        }
    };

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public final Property<TaskSceneView, Float> getCOLOR_FILTER() {
            return TaskSceneView.COLOR_FILTER;
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.taskScene.TaskSceneView$getShrinkCornerRadius$1, reason: invalid class name */
    public static final class AnonymousClass1 extends kotlin.jvm.internal.k implements a {
        final /* synthetic */ float $sceneRadius;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(float f10) {
            super(0);
            this.$sceneRadius = f10;
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public final Float mo181invoke() {
            return Float.valueOf(this.$sceneRadius);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public TaskSceneView(Context context) {
        super(context);
        this.tag = "TaskSceneView";
        this.sceneStateInfo = new SceneStateInfo(null, null, null, null, null, null, null, null, null, null, null, null, 0.0f, 0.0f, 0.0f, 32767, null);
        this.drawingRatio = new TaskSceneView$drawingRatio$1(this);
        this.isRealSnapshot = new ArrayList();
        this.foregroundPaints = new ArrayList();
        this.backgroundPaints = new ArrayList();
        this.rotateMatrix = new ArrayList();
        this.appearance = new ArrayList();
        this.tasks = new ArrayList();
        this.splitBounds = new SplitBounds(0, 1, 0 == true ? 1 : 0);
        this.isRunning = true;
        this.isCoverLauncherTask = new ArrayList();
        this.viewScaleEffect = TaskSceneView$viewScaleEffect$1.INSTANCE;
        this.honeySharedData$delegate = k.G(new TaskSceneView$honeySharedData$2(this));
        this.styler$delegate = k.G(new TaskSceneView$styler$2(this));
    }

    private final SceneStateInfo createSceneStateInfo(List<TaskSceneData> list, RectF rectF, RectF rectF2, int i6, RectF rectF3, RectF rectF4, PointF pointF, SceneBoundInfo sceneBoundInfo, float f10, a aVar, mm.f fVar, mm.f fVar2, SceneType sceneType, List<? extends FitType> list2, List<Float> list3, boolean z2) {
        int iIntValue;
        List<RectF> bitmapSize = TaskSceneExtensionKt.getBitmapSize(TaskSceneDataKt.getThumbnail(list), TaskSceneExtensionKt.isOrthogonal(i6));
        boolean zHasStage = TaskSceneExtensionKt.hasStage(TaskSceneDataKt.getWindowingMode(list));
        LogTagBuildersKt.info(this, "hasStage = " + zHasStage);
        SceneBoundInfo fullSceneBoundInfo = TaskSceneExtensionKt.getFullSceneBoundInfo(zHasStage, sceneBoundInfo, sceneType, rectF, rectF2);
        SceneBoundInfo shrinkSceneBoundInfo = TaskSceneExtensionKt.getShrinkSceneBoundInfo(zHasStage, sceneBoundInfo, sceneType, rectF, rectF2);
        List<RectF> listInset = TaskSceneExtensionKt.inset(bitmapSize, TaskSceneExtensionKt.scale(TaskSceneExtensionKt.rotate(TaskSceneDataKt.getInsets(list), i6), TaskSceneDataKt.getScale(list)));
        List<RectF> listSplitQuarter = TaskSceneExtensionKt.splitQuarter(TaskSceneExtensionKt.inset(rectF, rectF2), shrinkSceneBoundInfo);
        List<RectF> listSplitQuarter2 = TaskSceneExtensionKt.splitQuarter(rectF, fullSceneBoundInfo);
        if (i6 != 1) {
            iIntValue = i6 != 3 ? 0 : ((Number) TaskSceneExtensionKt.getFirst(z2, 1, 3)).intValue();
        } else {
            iIntValue = ((Number) TaskSceneExtensionKt.getFirst(z2, 3, 1)).intValue();
        }
        List<RectF> srcShrinkCropBounds = TaskSceneViewKt.getSrcShrinkCropBounds(listInset, TaskSceneExtensionKt.getRatio(TaskSceneExtensionKt.scaleSize(sceneType.getSplitRegion(listSplitQuarter), pointF)), list2, iIntValue);
        List<RectF> srcFullCropBounds = TaskSceneViewKt.getSrcFullCropBounds(bitmapSize, listSplitQuarter, listSplitQuarter2, zHasStage, sceneType, list2, iIntValue);
        List<RectF> destShrinkCropBounds = TaskSceneViewKt.getDestShrinkCropBounds(rectF3, shrinkSceneBoundInfo, sceneType, getDestShrinkCropBoundsCompareRatio(listInset, rectF, rectF4), list2, list3);
        RectF shrinkSceneBound = getShrinkSceneBound(rectF, rectF2, rectF3, pointF);
        List<RectF> destFullCropBounds = TaskSceneViewKt.getDestFullCropBounds(rectF3, shrinkSceneBound, shrinkSceneBoundInfo, fullSceneBoundInfo, getDestFullCropBoundsCompareRatio(bitmapSize, rectF4, rectF), zHasStage, sceneType, list2, list3);
        List<RectF> splitRegion = sceneType.getSplitRegion(TaskSceneExtensionKt.splitQuarter(rectF3, shrinkSceneBoundInfo));
        List<RectF> launchDestBounds = TaskSceneExtensionKt.getLaunchDestBounds(zHasStage, listSplitQuarter, listSplitQuarter2, sceneType);
        List<RectF> launchClipInsets = TaskSceneExtensionKt.getLaunchClipInsets(bitmapSize, srcShrinkCropBounds);
        List<RectF> splitRegion2 = sceneType.getSplitRegion(TaskSceneExtensionKt.splitQuarter(rectF3, shrinkSceneBoundInfo));
        List<RectF> destFullBgCropBounds = TaskSceneViewKt.getDestFullBgCropBounds(rectF3, shrinkSceneBound, shrinkSceneBoundInfo, fullSceneBoundInfo, zHasStage, sceneType);
        RectF rectF5 = (RectF) TaskSceneExtensionKt.getFirst(zHasStage, rectF3, new RectF());
        List list4 = (List) TaskSceneExtensionKt.ifElse(zHasStage, new TaskSceneView$createSceneStateInfo$fullCornerRadii$1(sceneType, fVar), new TaskSceneView$createSceneStateInfo$fullCornerRadii$2(list, f10));
        Iterator<T> it = srcShrinkCropBounds.iterator();
        while (it.hasNext()) {
            ((RectF) it.next()).inset(1.0f, 1.0f);
        }
        Iterator<T> it2 = splitRegion2.iterator();
        while (it2.hasNext()) {
            ((RectF) it2.next()).inset(1.0f, 1.0f);
        }
        return new SceneStateInfo(splitRegion, launchDestBounds, launchClipInsets, srcShrinkCropBounds, srcFullCropBounds, destShrinkCropBounds, destFullCropBounds, splitRegion2, destFullBgCropBounds, rectF5, aVar, list4, f10, ((Number) fVar2.f17966e).floatValue(), ((Number) fVar2.f17967h).floatValue());
    }

    private final HoneySharedData getHoneySharedData() {
        return (HoneySharedData) this.honeySharedData$delegate.getValue();
    }

    private final boolean isNewDex() {
        MutableStateFlow state = HoneySharedDataKt.getState(getHoneySharedData(), "IsNewDex");
        return state != null && ((Boolean) state.getValue()).booleanValue();
    }

    public final void bind(List<? extends Task> list, SplitBounds splitBounds, boolean z2, List<Boolean> list2) {
        k.m(list, "tasks");
        k.m(splitBounds, "splitBounds");
        k.m(list2, "isCoverLauncherTask");
        List<Task> list3 = this.tasks;
        list3.clear();
        list3.addAll(list);
        this.splitBounds = splitBounds;
        this.isRunning = z2;
        List<Boolean> list4 = this.isCoverLauncherTask;
        list4.clear();
        list4.addAll(list2);
    }

    public final void clearPaints() {
        this.foregroundPaints.clear();
        this.backgroundPaints.clear();
        this.stagePaints = null;
    }

    public final List<Integer> getAppearance() {
        return this.appearance;
    }

    public List<Integer> getBackgroundPaintColor(List<Integer> list, boolean z2, boolean z3) {
        k.m(list, "windowingModes");
        List colorBackground = TaskSceneViewKt.getColorBackground(this.tasks);
        Resources resources = getResources();
        k.l(resources, "resources");
        return TaskSceneViewKt.backgroundColor(list, colorBackground, z2, resources, z3);
    }

    public final List<Paint> getBackgroundPaints() {
        return this.backgroundPaints;
    }

    public float getColorFilter() {
        return this.colorFilter;
    }

    public List<Float> getDestFullCropBoundsCompareRatio(List<? extends RectF> list, RectF rectF, RectF rectF2) {
        k.m(list, "thumbnailSize");
        k.m(rectF, "shrinkSceneSize");
        k.m(rectF2, "windowBound");
        return TaskSceneExtensionKt.scaling(TaskSceneExtensionKt.getRatio(list), TaskSceneExtensionKt.getRatio(rectF) / TaskSceneExtensionKt.getRatio(rectF2));
    }

    public List<Float> getDestShrinkCropBoundsCompareRatio(List<? extends RectF> list, RectF rectF, RectF rectF2) {
        k.m(list, "availThumbnailBounds");
        k.m(rectF, "windowBound");
        k.m(rectF2, "shrinkSceneSize");
        return TaskSceneExtensionKt.getRatio(list);
    }

    public final a getDrawingRatio() {
        return this.drawingRatio;
    }

    public final List<Paint> getForegroundPaints() {
        return this.foregroundPaints;
    }

    public mm.f getProgressRange(PointF pointF, RectF rectF) {
        k.m(pointF, "sceneFullyScale");
        k.m(rectF, "sceneCoordinate");
        return new mm.f(Float.valueOf(1.0f), Float.valueOf(pointF.x / pointF.y));
    }

    public RecentStyler.RecentStyleData getRecentStyleData() {
        return getStyler().getRecent().getValue();
    }

    public final Matrix getRecoverMatrix(PointF pointF) {
        k.m(pointF, "<this>");
        Matrix matrix = new Matrix();
        float f10 = 1;
        matrix.setScale(f10 / pointF.x, f10 / pointF.y);
        return matrix;
    }

    public final List<Matrix> getRotateMatrix() {
        return this.rotateMatrix;
    }

    public final SceneStateInfo getSceneStateInfo() {
        return this.sceneStateInfo;
    }

    public final SceneType getSceneType(List<Integer> list, PercentRatio percentRatio, boolean z2, int i6) {
        k.m(list, "windowingModes");
        k.m(percentRatio, "dividerRatio");
        LogTagBuildersKt.info(this, "windowingMode = " + list);
        int size = list.size();
        if (size == 1) {
            return SingleType.INSTANCE;
        }
        if (size == 2) {
            if (percentRatio.getVertical() == 0.0f) {
                if (!(percentRatio.getHorizontal() == 0.0f)) {
                    return HorizontalType.INSTANCE;
                }
            }
            return VerticalType.INSTANCE;
        }
        if (!z2 && SplitBoundsKt.hasPosition(i6, 32)) {
            return LeftType.INSTANCE;
        }
        if (z2 && SplitBoundsKt.hasPosition(i6, 64)) {
            return TopType.INSTANCE;
        }
        return (z2 || !SplitBoundsKt.hasPosition(i6, 8)) ? BottomType.INSTANCE : RightType.INSTANCE;
    }

    public a getShrinkCornerRadius(float f10, RectF rectF) {
        k.m(rectF, "sceneCoordinate");
        return new AnonymousClass1(f10);
    }

    public RectF getShrinkSceneBound(RectF rectF, RectF rectF2, RectF rectF3, PointF pointF) {
        k.m(rectF, "windowBound");
        k.m(rectF2, "windowInsets");
        k.m(rectF3, "sceneSize");
        k.m(pointF, "sceneScale");
        RectF rectFInset = TaskSceneExtensionKt.inset(rectF, rectF2);
        return TaskSceneExtensionKt.inset(rectF3, TaskSceneExtensionKt.scale(TaskSceneExtensionKt.scaling(rectF2, pointF), rectFInset.width() / rectF.width(), rectFInset.height() / rectF.height()));
    }

    public final SplitBounds getSplitBounds() {
        return this.splitBounds;
    }

    public final RecentStyler getStyler() {
        return (RecentStyler) this.styler$delegate.getValue();
    }

    @Override // android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final List<Task> getTasks() {
        return this.tasks;
    }

    public final a getViewScaleEffect() {
        return this.viewScaleEffect;
    }

    public final boolean hasTaskId(int i6) {
        List<Task> list = this.tasks;
        if ((list instanceof Collection) && list.isEmpty()) {
            return false;
        }
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            if (((Task) it.next()).key.f4893id == i6) {
                return true;
            }
        }
        return false;
    }

    public final List<Boolean> isRealSnapshot() {
        return this.isRealSnapshot;
    }

    public final boolean isRunningFreeForm() {
        return TaskSceneExtensionKt.isRunningFreeForm(TaskSceneExtensionKt.getWindowingMode(this.tasks), this.isRunning);
    }

    public final boolean isThumbnailLoaded() {
        return !this.foregroundPaints.isEmpty();
    }

    public boolean needStagePaints(SceneStateInfo sceneStateInfo) {
        k.m(sceneStateInfo, "sceneStateInfo");
        return sceneStateInfo.getDestStageCropBounds().isEmpty();
    }

    /* JADX WARN: Code duplicated, block: B:12:0x0025  */
    @Override // android.view.View
    public void onDraw(Canvas canvas) {
        k.m(canvas, "canvas");
        PointF pointF = (PointF) this.viewScaleEffect.mo181invoke();
        if (pointF.x == 0.0f) {
            pointF = new PointF(1.0f, 1.0f);
        } else {
            if (pointF.y == 0.0f) {
                pointF = new PointF(1.0f, 1.0f);
            }
        }
        Matrix recoverMatrix = getRecoverMatrix(pointF);
        SceneStateInfo sceneStateInfo = this.sceneStateInfo;
        float fFloatValue = ((Number) this.drawingRatio.mo181invoke()).floatValue();
        Paint paint = this.stagePaints;
        if (paint != null) {
            paint.setAlpha(sceneStateInfo.getAlpha(fFloatValue));
            TaskSceneExtensionKt.drawPath(paint, canvas, TaskSceneExtensionKt.scaling(sceneStateInfo.getDestStageCropBounds(), pointF), sceneStateInfo.getCornerRadius(fFloatValue), recoverMatrix);
        }
        TaskSceneExtensionKt.drawPathWithRadii(this.backgroundPaints, canvas, TaskSceneExtensionKt.scaling(sceneStateInfo.getDestBgCropBounds(fFloatValue), pointF), sceneStateInfo.getCornerRadii(fFloatValue), recoverMatrix);
        TaskSceneExtensionKt.drawPathWithRadii(TaskSceneExtensionKt.setLocalMatrix(this.foregroundPaints, sceneStateInfo.getPositionMatrix(fFloatValue), this.rotateMatrix), canvas, TaskSceneExtensionKt.scaling(sceneStateInfo.getDestCropBounds(fFloatValue), pointF), sceneStateInfo.getCornerRadii(fFloatValue), recoverMatrix);
    }

    public void setColorFilter(float f10) {
        this.colorFilter = f10;
        ColorFilter colorFilterMakeColorTintColorFilter = ColorMaker.Companion.makeColorTintColorFilter(getResources().getColor(R.color.task_scene_color_filter, null), f10);
        TaskSceneExtensionKt.setColorFilter(this.foregroundPaints, colorFilterMakeColorTintColorFilter);
        TaskSceneExtensionKt.setColorFilter(this.backgroundPaints, colorFilterMakeColorTintColorFilter);
        invalidate();
    }

    public final void setDrawingRatio(a aVar) {
        k.m(aVar, "<set-?>");
        this.drawingRatio = aVar;
    }

    public void setSceneData(List<TaskSceneData> list, a aVar, a aVar2) {
        k.m(list, "thumbnailData");
        k.m(aVar, "drawingProgress");
        k.m(aVar2, "viewScaleEffect");
        LogTagBuildersKt.info(this, "thumbnail.size = " + list.size() + ", task.size = " + this.tasks.size());
        if (TaskSceneExtensionKt.readyToCreateSceneType(TaskSceneDataKt.getThumbnail(list), this.tasks)) {
            List<TaskSceneData> listSortToThumbnailBy = TaskSceneExtensionKt.sortToThumbnailBy(list, this.splitBounds);
            this.drawingRatio = aVar;
            this.appearance.clear();
            this.appearance.addAll(TaskSceneDataKt.getAppearance(listSortToThumbnailBy));
            this.isRealSnapshot.clear();
            this.isRealSnapshot.addAll(TaskSceneDataKt.isRealSnapshot(listSortToThumbnailBy));
            Context context = getContext();
            k.l(context, "context");
            boolean zIsLargeDisplay = TaskSceneExtensionKt.isLargeDisplay(context);
            Display display = getContext().getDisplay();
            int deltaRotation = TaskSceneExtensionKt.getDeltaRotation(zIsLargeDisplay, display != null ? display.getRotation() : 0, TaskSceneDataKt.getRotation(listSortToThumbnailBy).get(0).intValue());
            SceneBoundInfo sceneBoundInfo = new SceneBoundInfo(this.splitBounds.getSceneRatio(), this.splitBounds.getDividerRatio());
            Context context2 = getContext();
            k.l(context2, "context");
            SceneBoundInfo sceneBoundInfoSwap = sceneBoundInfo.swap(TaskSceneExtensionKt.needSwapInfo(context2, this.splitBounds.getAppsStackedVertically()));
            boolean zIsNewDex = isNewDex();
            SceneType sceneType = getSceneType(TaskSceneDataKt.getWindowingMode(listSortToThumbnailBy), sceneBoundInfoSwap.getDividerRatio(), this.splitBounds.getAppsStackedVertically(), this.splitBounds.getCellPosition());
            int i6 = getResources().getConfiguration().orientation;
            List<FitType> fitType = TaskSceneExtensionKt.getFitType(listSortToThumbnailBy, this.isRunning, i6, zIsNewDex, this.isCoverLauncherTask);
            List<Float> fitScale = TaskSceneExtensionKt.getFitScale(listSortToThumbnailBy, ModelFeature.Companion.isTabletModel(), this.isRunning, i6, zIsNewDex);
            LogTagBuildersKt.info(this, "deltaRotation = " + deltaRotation + ", sceneType = " + sceneType + ", fitType = " + fitType + ", fitScale = " + fitScale + "\nsceneBoundInfo = " + sceneBoundInfoSwap);
            RecentStyler.RecentStyleData recentStyleData = getRecentStyleData();
            RectF rectF = new RectF(recentStyleData.getWindowBounds().getBounds());
            RectF rectF2 = TaskSceneExtensionKt.toRectF(recentStyleData.getWindowBounds().getInsetsIgnoreCutout());
            RectF size = TaskSceneExtensionKt.setSize(new RectF(), getMeasuredWidth(), getMeasuredHeight());
            RectF rectF3 = new RectF(recentStyleData.getSceneCoordinate());
            rectF3.offsetTo(0.0f, 0.0f);
            SceneStateInfo sceneStateInfoCreateSceneStateInfo = createSceneStateInfo(listSortToThumbnailBy, rectF, rectF2, deltaRotation, size, rectF3, recentStyleData.getSceneScale(), sceneBoundInfoSwap, recentStyleData.getDeviceRadius(), getShrinkCornerRadius(recentStyleData.getSceneRadius(), recentStyleData.getSceneCoordinate()), recentStyleData.getMwRadius(), getProgressRange(recentStyleData.getSceneFullyScale(), recentStyleData.getSceneCoordinate()), sceneType, fitType, fitScale, getResources().getConfiguration().getLayoutDirection() == 1);
            this.sceneStateInfo = sceneStateInfoCreateSceneStateInfo;
            LogTagBuildersKt.warn(this, "sceneStateInfo = " + sceneStateInfoCreateSceneStateInfo);
            List<Matrix> list2 = this.rotateMatrix;
            list2.clear();
            list2.addAll(TaskSceneExtensionKt.getRotateMatrix(deltaRotation, TaskSceneExtensionKt.getBitmapSize(TaskSceneDataKt.getThumbnail(listSortToThumbnailBy), false)));
            ColorFilter colorFilterMakeColorTintColorFilter = ColorMaker.Companion.makeColorTintColorFilter(getResources().getColor(R.color.task_scene_color_filter, null), getColorFilter());
            List<Paint> list3 = this.foregroundPaints;
            list3.clear();
            List<Bitmap> thumbnail = TaskSceneDataKt.getThumbnail(listSortToThumbnailBy);
            List<Task> list4 = this.tasks;
            ArrayList arrayList = new ArrayList(n.u0(list4, 10));
            Iterator<T> it = list4.iterator();
            while (it.hasNext()) {
                arrayList.add(Boolean.valueOf(((Task) it.next()).isLocked));
            }
            list3.addAll(TaskSceneExtensionKt.setColorFilter(TaskSceneExtensionKt.getForegroundPaints(thumbnail, arrayList), colorFilterMakeColorTintColorFilter));
            List<Paint> list5 = this.backgroundPaints;
            list5.clear();
            list5.addAll(TaskSceneExtensionKt.setColorFilter(TaskSceneExtensionKt.getBackgroundPaints(getBackgroundPaintColor(TaskSceneDataKt.getWindowingMode(listSortToThumbnailBy), this.isRunning, zIsNewDex)), colorFilterMakeColorTintColorFilter));
            Paint paint = new Paint(1);
            paint.setColor(getContext().getColor(R.color.split_divider_background));
            this.stagePaints = needStagePaints(this.sceneStateInfo) ? null : paint;
            this.viewScaleEffect = aVar2;
            invalidate();
        }
    }

    public final void setSceneStateInfo(SceneStateInfo sceneStateInfo) {
        k.m(sceneStateInfo, "<set-?>");
        this.sceneStateInfo = sceneStateInfo;
    }

    public final void setSplitBounds(SplitBounds splitBounds) {
        k.m(splitBounds, "<set-?>");
        this.splitBounds = splitBounds;
    }

    public final void setViewScaleEffect(a aVar) {
        k.m(aVar, "<set-?>");
        this.viewScaleEffect = aVar;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public TaskSceneView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.tag = "TaskSceneView";
        this.sceneStateInfo = new SceneStateInfo(null, null, null, null, null, null, null, null, null, null, null, null, 0.0f, 0.0f, 0.0f, 32767, null);
        this.drawingRatio = new TaskSceneView$drawingRatio$1(this);
        this.isRealSnapshot = new ArrayList();
        this.foregroundPaints = new ArrayList();
        this.backgroundPaints = new ArrayList();
        this.rotateMatrix = new ArrayList();
        this.appearance = new ArrayList();
        this.tasks = new ArrayList();
        this.splitBounds = new SplitBounds(0, 1, 0 == true ? 1 : 0);
        this.isRunning = true;
        this.isCoverLauncherTask = new ArrayList();
        this.viewScaleEffect = TaskSceneView$viewScaleEffect$1.INSTANCE;
        this.honeySharedData$delegate = k.G(new TaskSceneView$honeySharedData$2(this));
        this.styler$delegate = k.G(new TaskSceneView$styler$2(this));
    }

    /* JADX WARN: Multi-variable type inference failed */
    public TaskSceneView(Context context, AttributeSet attributeSet, int i6) {
        super(context, attributeSet, i6);
        this.tag = "TaskSceneView";
        this.sceneStateInfo = new SceneStateInfo(null, null, null, null, null, null, null, null, null, null, null, null, 0.0f, 0.0f, 0.0f, 32767, null);
        this.drawingRatio = new TaskSceneView$drawingRatio$1(this);
        this.isRealSnapshot = new ArrayList();
        this.foregroundPaints = new ArrayList();
        this.backgroundPaints = new ArrayList();
        this.rotateMatrix = new ArrayList();
        this.appearance = new ArrayList();
        this.tasks = new ArrayList();
        this.splitBounds = new SplitBounds(0, 1, 0 == true ? 1 : 0);
        this.isRunning = true;
        this.isCoverLauncherTask = new ArrayList();
        this.viewScaleEffect = TaskSceneView$viewScaleEffect$1.INSTANCE;
        this.honeySharedData$delegate = k.G(new TaskSceneView$honeySharedData$2(this));
        this.styler$delegate = k.G(new TaskSceneView$styler$2(this));
    }
}

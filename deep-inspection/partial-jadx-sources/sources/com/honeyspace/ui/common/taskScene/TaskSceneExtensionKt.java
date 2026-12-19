package com.honeyspace.ui.common.taskScene;

import android.content.Context;
import android.content.res.Configuration;
import android.graphics.Bitmap;
import android.graphics.BitmapShader;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Insets;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PointF;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import cn.n;
import com.android.systemui.shared.recents.model.Task;
import com.android.systemui.shared.recents.model.ThumbnailData;
import com.honeyspace.common.log.SALoggingUtils;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.taskbar.TaskbarConstants;
import com.honeyspace.ui.common.util.PercentRatio;
import com.honeyspace.ui.common.util.SplitBounds;
import com.honeyspace.ui.common.util.SplitBoundsKt;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.NoSuchElementException;
import kotlin.jvm.internal.k;
import mm.f;
import nm.m;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class TaskSceneExtensionKt {
    public static final int LEFT_BOTTOM = 3;
    public static final int LEFT_TOP = 0;
    public static final int RIGHT_BOTTOM = 2;
    public static final int RIGHT_TOP = 1;

    /* JADX INFO: renamed from: com.honeyspace.ui.common.taskScene.TaskSceneExtensionKt$isNarrowerThan$1, reason: invalid class name */
    public static final class AnonymousClass1 extends k implements a {
        public static final AnonymousClass1 INSTANCE = new AnonymousClass1();

        public AnonymousClass1() {
            super(0);
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public final Boolean mo181invoke() {
            return Boolean.FALSE;
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.taskScene.TaskSceneExtensionKt$isNarrowerThan$2, reason: invalid class name */
    public static final class AnonymousClass2 extends k implements a {
        final /* synthetic */ float $compare;
        final /* synthetic */ RectF $this_isNarrowerThan;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass2(RectF rectF, float f10) {
            super(0);
            this.$this_isNarrowerThan = rectF;
            this.$compare = f10;
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public final Boolean mo181invoke() {
            return Boolean.valueOf(TaskSceneExtensionKt.getRatio(this.$this_isNarrowerThan) < this.$compare);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.taskScene.TaskSceneExtensionKt$isWiderThan$1, reason: invalid class name and case insensitive filesystem */
    public static final class C03091 extends k implements a {
        public static final C03091 INSTANCE = new C03091();

        public C03091() {
            super(0);
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public final Boolean mo181invoke() {
            return Boolean.FALSE;
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.taskScene.TaskSceneExtensionKt$isWiderThan$2, reason: invalid class name and case insensitive filesystem */
    public static final class C03102 extends k implements a {
        final /* synthetic */ RectF $compare;
        final /* synthetic */ float $this_isWiderThan;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C03102(float f10, RectF rectF) {
            super(0);
            this.$this_isWiderThan = f10;
            this.$compare = rectF;
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public final Boolean mo181invoke() {
            return Boolean.valueOf(this.$this_isWiderThan > TaskSceneExtensionKt.getRatio(this.$compare));
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.taskScene.TaskSceneExtensionKt$isWiderThan$3, reason: invalid class name */
    public static final class AnonymousClass3 extends k implements a {
        public static final AnonymousClass3 INSTANCE = new AnonymousClass3();

        public AnonymousClass3() {
            super(0);
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public final Boolean mo181invoke() {
            return Boolean.FALSE;
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.taskScene.TaskSceneExtensionKt$isWiderThan$4, reason: invalid class name */
    public static final class AnonymousClass4 extends k implements a {
        final /* synthetic */ float $compare;
        final /* synthetic */ RectF $this_isWiderThan;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass4(RectF rectF, float f10) {
            super(0);
            this.$this_isWiderThan = rectF;
            this.$compare = f10;
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public final Boolean mo181invoke() {
            return Boolean.valueOf(TaskSceneExtensionKt.getRatio(this.$this_isWiderThan) > this.$compare);
        }
    }

    public static final RectF add(RectF rectF, RectF rectF2) {
        gi.k.m(rectF, "<this>");
        gi.k.m(rectF2, "rect");
        return new RectF(rectF.left + rectF2.left, rectF.top + rectF2.top, rectF.right + rectF2.right, rectF.bottom + rectF2.bottom);
    }

    public static final RectF between(RectF rectF, RectF rectF2) {
        gi.k.m(rectF, "<this>");
        gi.k.m(rectF2, "rect");
        RectF rectF3 = new RectF();
        RectF rectF4 = new RectF();
        if (rectF.contains(rectF2)) {
            rectF3.set(rectF);
            rectF4.set(rectF2);
        }
        if (rectF2.contains(rectF)) {
            rectF3.set(rectF2);
            rectF4.set(rectF);
        }
        return new RectF(rectF4.left - rectF3.left, rectF4.top - rectF3.top, rectF3.right - rectF4.right, rectF3.bottom - rectF4.bottom);
    }

    public static final float divide(float f10, int i6, float f11) {
        return i6 == 0 ? f10 / f11 : f10 / i6;
    }

    public static final void drawPath(Paint paint, Canvas canvas, RectF rectF, float f10, Matrix matrix) {
        gi.k.m(paint, "<this>");
        gi.k.m(canvas, "canvas");
        gi.k.m(rectF, "drawBound");
        gi.k.m(matrix, "recoverMatrix");
        Path path = new Path();
        path.addRoundRect(rectF, f10, f10, Path.Direction.CW);
        path.transform(matrix);
        canvas.drawPath(path, paint);
    }

    public static /* synthetic */ void drawPath$default(List list, Canvas canvas, List list2, float f10, Matrix matrix, int i6, Object obj) {
        if ((i6 & 8) != 0) {
            matrix = new Matrix();
        }
        drawPath((List<? extends Paint>) list, canvas, (List<? extends RectF>) list2, f10, matrix);
    }

    public static final void drawPathWithRadii(Paint paint, Canvas canvas, RectF rectF, float[] fArr, Matrix matrix) {
        gi.k.m(paint, "<this>");
        gi.k.m(canvas, "canvas");
        gi.k.m(rectF, "drawBound");
        gi.k.m(fArr, "cornerRadii");
        gi.k.m(matrix, "recoverMatrix");
        Path path = new Path();
        path.addRoundRect(rectF, fArr, Path.Direction.CW);
        path.transform(matrix);
        canvas.drawPath(path, paint);
    }

    public static /* synthetic */ void drawPathWithRadii$default(List list, Canvas canvas, List list2, List list3, Matrix matrix, int i6, Object obj) {
        if ((i6 & 8) != 0) {
            matrix = new Matrix();
        }
        drawPathWithRadii((List<? extends Paint>) list, canvas, (List<? extends RectF>) list2, (List<float[]>) list3, matrix);
    }

    public static final RectF expand(RectF rectF, float f10, float f11, float f12, float f13) {
        gi.k.m(rectF, "<this>");
        return new RectF(rectF.left - f10, rectF.top - f11, rectF.right + f12, rectF.bottom + f13);
    }

    public static final RectF expandInsets(RectF rectF, RectF rectF2) {
        gi.k.m(rectF, "<this>");
        gi.k.m(rectF2, "insets");
        return new RectF(rectF.left - rectF2.left, rectF.top - rectF2.top, rectF.right + rectF2.right, rectF.bottom + rectF2.bottom);
    }

    public static final List<Paint> getBackgroundPaints(List<Integer> list) {
        gi.k.m(list, "<this>");
        ArrayList arrayList = new ArrayList(n.u0(list, 10));
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            int iIntValue = ((Number) it.next()).intValue();
            Paint paint = new Paint(1);
            paint.setColor(iIntValue);
            arrayList.add(paint);
        }
        return arrayList;
    }

    /* JADX WARN: Code duplicated, block: B:13:0x0043  */
    public static final List<RectF> getBitmapSize(List<Bitmap> list, boolean z2) {
        RectF rectF;
        RectF rectF2;
        int width;
        int height;
        gi.k.m(list, "<this>");
        ArrayList arrayList = new ArrayList(n.u0(list, 10));
        for (Bitmap bitmap : list) {
            if (bitmap == null) {
                rectF = new RectF();
            } else {
                if (z2) {
                    rectF2 = new RectF();
                    width = bitmap.getHeight();
                    height = bitmap.getWidth();
                } else {
                    rectF2 = new RectF();
                    width = bitmap.getWidth();
                    height = bitmap.getHeight();
                }
                rectF = setSize(rectF2, width, height);
                if (rectF == null) {
                    rectF = new RectF();
                }
            }
            arrayList.add(rectF);
        }
        return arrayList;
    }

    public static final int getDeltaRotation(boolean z2, int i6, int i10) {
        if (z2) {
            return 0;
        }
        int i11 = i10 - i6;
        if (i11 < 0) {
            i11 += 4;
        }
        return i11;
    }

    public static final List<RectF> getDestFullCropBounds(List<? extends FitType> list, List<? extends RectF> list2, List<Float> list3, List<Float> list4) {
        gi.k.m(list, "<this>");
        gi.k.m(list2, "splitRegion");
        gi.k.m(list3, "compareRatio");
        gi.k.m(list4, "fitScale");
        ArrayList arrayList = new ArrayList(n.u0(list, 10));
        int i6 = 0;
        for (Object obj : list) {
            int i10 = i6 + 1;
            if (i6 < 0) {
                uh.a.k0();
                throw null;
            }
            arrayList.add(((FitType) obj).getDestFullCropBounds(list2.get(i6), list3.get(i6).floatValue(), list4.get(i6).floatValue()));
            i6 = i10;
        }
        return arrayList;
    }

    public static final List<RectF> getDestShrinkCropBounds(List<? extends FitType> list, List<? extends RectF> list2, List<Float> list3, List<Float> list4) {
        gi.k.m(list, "<this>");
        gi.k.m(list2, "splitRegion");
        gi.k.m(list3, "compareRatio");
        gi.k.m(list4, "fitScale");
        ArrayList arrayList = new ArrayList(n.u0(list, 10));
        int i6 = 0;
        for (Object obj : list) {
            int i10 = i6 + 1;
            if (i6 < 0) {
                uh.a.k0();
                throw null;
            }
            arrayList.add(((FitType) obj).getDestShrinkCropBounds(list2.get(i6), list3.get(i6).floatValue(), list4.get(i6).floatValue()));
            i6 = i10;
        }
        return arrayList;
    }

    public static final <T> T getFirst(boolean z2, T t10, T t11) {
        return z2 ? t10 : t11;
    }

    public static final List<Float> getFitScale(List<TaskSceneData> list, boolean z2, boolean z3, int i6, boolean z9) {
        gi.k.m(list, "<this>");
        ArrayList arrayList = new ArrayList(n.u0(list, 10));
        for (TaskSceneData taskSceneData : list) {
            arrayList.add(Float.valueOf(isFreeFormStyle(taskSceneData.getWindowingMode(), z3, z9) ? (z2 || i6 != 1) ? 0.8f : 0.86f : taskSceneData.getAppLocked() ? 0.781f : 1.0f));
        }
        return arrayList;
    }

    public static final RectF getFitSize(RectF rectF, boolean z2, float f10) {
        float fHeight;
        float fHeight2;
        gi.k.m(rectF, "<this>");
        if (!(f10 == 0.0f)) {
            if ((Float.isInfinite(f10) || Float.isNaN(f10)) ? false : true) {
                if (z2) {
                    fHeight = rectF.width();
                    fHeight2 = getRatio(rectF) > f10 ? rectF.height() : rectF.width() / f10;
                } else {
                    fHeight = getRatio(rectF) > f10 ? rectF.height() * f10 : rectF.width();
                    fHeight2 = rectF.height();
                }
                return setSize(new RectF(), fHeight, fHeight2);
            }
        }
        return new RectF();
    }

    public static final List<FitType> getFitType(List<TaskSceneData> list, boolean z2, int i6, boolean z3, List<Boolean> list2) {
        Object obj;
        gi.k.m(list, "<this>");
        gi.k.m(list2, "isCoverLauncherTask");
        Iterator<T> it = list.iterator();
        Iterator<T> it2 = list2.iterator();
        ArrayList arrayList = new ArrayList(Math.min(n.u0(list, 10), n.u0(list2, 10)));
        while (it.hasNext() && it2.hasNext()) {
            Object next = it.next();
            boolean zBooleanValue = ((Boolean) it2.next()).booleanValue();
            TaskSceneData taskSceneData = (TaskSceneData) next;
            if (isFreeFormStyle(taskSceneData.getWindowingMode(), z2, z3) || taskSceneData.getAppLocked()) {
                obj = CenterType.INSTANCE;
            } else {
                obj = (i6 == 1 && (isClosedMultiWindow(taskSceneData.getWindowingMode(), list.size()) || isClosedFreeForm(taskSceneData.getWindowingMode(), z2) || zBooleanValue)) ? WidthFitType.INSTANCE : AutoFitType.INSTANCE;
            }
            arrayList.add(obj);
        }
        return arrayList;
    }

    public static final List<Paint> getForegroundPaints(List<Bitmap> list, List<Boolean> list2) {
        gi.k.m(list, "<this>");
        gi.k.m(list2, TaskbarConstants.PLAYER_IS_LOCKED);
        ArrayList arrayList = new ArrayList(n.u0(list, 10));
        int i6 = 0;
        for (Object obj : list) {
            int i10 = i6 + 1;
            Paint paint = null;
            if (i6 < 0) {
                uh.a.k0();
                throw null;
            }
            Bitmap bitmap = (Bitmap) obj;
            if (bitmap != null) {
                bitmap.prepareToDraw();
                Paint paint2 = new Paint(1);
                Shader.TileMode tileMode = Shader.TileMode.CLAMP;
                paint2.setShader(new BitmapShader(bitmap, tileMode, tileMode));
                if (!list2.get(i6).booleanValue()) {
                    paint = paint2;
                }
            }
            arrayList.add(paint);
            i6 = i10;
        }
        return arrayList;
    }

    public static final SceneBoundInfo getFullSceneBoundInfo(boolean z2, SceneBoundInfo sceneBoundInfo, SceneType sceneType, RectF rectF, RectF rectF2) {
        gi.k.m(sceneBoundInfo, "rawSceneBoundInfo");
        gi.k.m(sceneType, "sceneType");
        gi.k.m(rectF, "windowBound");
        gi.k.m(rectF2, "windowInsets");
        return z2 ? getSceneBoundInfo(sceneType.getSplitWindowBounds(inset(rectF, rectF2), sceneBoundInfo, rectF2, false)) : sceneBoundInfo;
    }

    public static final List<RectF> getLaunchClipInsets(List<? extends RectF> list, List<? extends RectF> list2) {
        gi.k.m(list, "<this>");
        gi.k.m(list2, "srcCropBounds");
        ArrayList arrayList = new ArrayList(n.u0(list, 10));
        int i6 = 0;
        for (Object obj : list) {
            int i10 = i6 + 1;
            if (i6 < 0) {
                uh.a.k0();
                throw null;
            }
            RectF rectF = (RectF) obj;
            arrayList.add(new RectF(list2.get(i6).left - rectF.left, list2.get(i6).top - rectF.top, rectF.right - list2.get(i6).right, rectF.bottom - list2.get(i6).bottom));
            i6 = i10;
        }
        return arrayList;
    }

    public static final List<RectF> getLaunchDestBounds(boolean z2, List<? extends RectF> list, List<? extends RectF> list2, SceneType sceneType) {
        gi.k.m(list, "shrinkWindowSplitQuarterBounds");
        gi.k.m(list2, "fullWindowSplitQuarterBounds");
        gi.k.m(sceneType, "sceneType");
        return (List) getFirst(z2, sceneType.getSplitRegion(list), sceneType.getSplitRegion(list2));
    }

    public static final float getRatio(RectF rectF) {
        gi.k.m(rectF, "<this>");
        return rectF.width() / rectF.height();
    }

    public static final float getRectRatio(Rect rect) {
        gi.k.m(rect, "<this>");
        return rect.width() / rect.height();
    }

    public static final List<f> getRotateCoordination(int i6, List<? extends RectF> list) {
        gi.k.m(list, "size");
        ArrayList arrayList = new ArrayList(n.u0(list, 10));
        for (RectF rectF : list) {
            float fWidth = rectF.width();
            float fHeight = rectF.height();
            arrayList.add(new f(new float[]{0.0f, 0.0f, fWidth, 0.0f, fWidth, fHeight, 0.0f, fHeight}, i6 != 1 ? i6 != 3 ? new float[]{0.0f, 0.0f, fWidth, 0.0f, fWidth, fHeight, 0.0f, fHeight} : new float[]{0.0f, fWidth, 0.0f, 0.0f, fHeight, 0.0f, fHeight, fWidth} : new float[]{fHeight, 0.0f, fHeight, fWidth, 0.0f, fWidth, 0.0f, 0.0f}));
        }
        return arrayList;
    }

    public static final List<Matrix> getRotateMatrix(int i6, List<? extends RectF> list) {
        gi.k.m(list, "size");
        List<f> rotateCoordination = getRotateCoordination(i6, list);
        ArrayList arrayList = new ArrayList(n.u0(rotateCoordination, 10));
        for (f fVar : rotateCoordination) {
            Matrix matrix = new Matrix();
            matrix.setPolyToPoly((float[]) fVar.f17966e, 0, (float[]) fVar.f17967h, 0, 4);
            arrayList.add(matrix);
        }
        return arrayList;
    }

    public static final SceneBoundInfo getSceneBoundInfo(List<? extends RectF> list) {
        gi.k.m(list, "<this>");
        return new SceneBoundInfo(new PercentRatio(list.get(0).height() / (list.get(2).bottom - list.get(0).top), list.get(0).width() / (list.get(1).right - list.get(0).left)), new PercentRatio((list.get(2).top - list.get(0).bottom) / (list.get(2).bottom - list.get(0).top), (list.get(1).left - list.get(0).right) / (list.get(1).right - list.get(0).left)));
    }

    public static final SceneBoundInfo getShrinkSceneBoundInfo(boolean z2, SceneBoundInfo sceneBoundInfo, SceneType sceneType, RectF rectF, RectF rectF2) {
        gi.k.m(sceneBoundInfo, "rawSceneBoundInfo");
        gi.k.m(sceneType, "sceneType");
        gi.k.m(rectF, "windowBound");
        gi.k.m(rectF2, "windowInsets");
        return z2 ? sceneBoundInfo : getSceneBoundInfo(sceneType.getSplitWindowBounds(rectF, sceneBoundInfo, rectF2, true));
    }

    public static final List<RectF> getSrcFullCropBounds(List<? extends FitType> list, List<? extends RectF> list2, List<? extends RectF> list3, int i6) {
        gi.k.m(list, "<this>");
        gi.k.m(list2, "thumbnailSize");
        gi.k.m(list3, "splitRegion");
        ArrayList arrayList = new ArrayList(n.u0(list, 10));
        int i10 = 0;
        for (Object obj : list) {
            int i11 = i10 + 1;
            if (i10 < 0) {
                uh.a.k0();
                throw null;
            }
            arrayList.add(((FitType) obj).getSrcFullCropBounds(list2.get(i10), list3.get(i10), i6));
            i10 = i11;
        }
        return arrayList;
    }

    public static /* synthetic */ List getSrcFullCropBounds$default(List list, List list2, List list3, int i6, int i10, Object obj) {
        if ((i10 & 4) != 0) {
            i6 = 0;
        }
        return getSrcFullCropBounds(list, list2, list3, i6);
    }

    public static final List<RectF> getSrcShrinkCropBounds(List<? extends FitType> list, List<? extends RectF> list2, List<Float> list3, int i6) {
        gi.k.m(list, "<this>");
        gi.k.m(list2, "availThumbnailBounds");
        gi.k.m(list3, "compareRatio");
        ArrayList arrayList = new ArrayList(n.u0(list, 10));
        int i10 = 0;
        for (Object obj : list) {
            int i11 = i10 + 1;
            if (i10 < 0) {
                uh.a.k0();
                throw null;
            }
            arrayList.add(((FitType) obj).getSrcShrinkCropBounds(list2.get(i10), list3.get(i10).floatValue(), i6));
            i10 = i11;
        }
        return arrayList;
    }

    public static /* synthetic */ List getSrcShrinkCropBounds$default(List list, List list2, List list3, int i6, int i10, Object obj) {
        if ((i10 & 4) != 0) {
            i6 = 0;
        }
        return getSrcShrinkCropBounds(list, list2, list3, i6);
    }

    public static final TaskSceneData getTaskSceneData(ThumbnailData thumbnailData, Bitmap bitmap, boolean z2) {
        gi.k.m(thumbnailData, "<this>");
        int i6 = thumbnailData.orientation;
        int i10 = thumbnailData.rotation;
        Object first = getFirst(z2, new Rect(), thumbnailData.insets);
        gi.k.l(first, "isAppLocked.getFirst(Rect(), insets)");
        Rect rect = thumbnailData.letterboxInsets;
        gi.k.l(rect, "letterboxInsets");
        return new TaskSceneData(bitmap, i6, i10, (Rect) first, rect, thumbnailData.reducedResolution, thumbnailData.isRealSnapshot, thumbnailData.isTranslucent, thumbnailData.windowingMode, thumbnailData.appearance, ((Number) getFirst(z2, Float.valueOf(1.0f), Float.valueOf(thumbnailData.scale))).floatValue(), thumbnailData.snapshotId, z2);
    }

    public static final List<Integer> getWindowingMode(List<? extends Task> list) {
        gi.k.m(list, "<this>");
        ArrayList arrayList = new ArrayList(n.u0(list, 10));
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            arrayList.add(Integer.valueOf(((Task) it.next()).key.windowingMode));
        }
        return arrayList;
    }

    public static final boolean hasStage(List<Integer> list) {
        gi.k.m(list, "<this>");
        return SplitBounds.Companion.getSUPPORT_SPLIT_BACKGROUND() && (list.size() > 1 || isClosedMultiWindow(list));
    }

    public static final <T> T ifElse(boolean z2, a aVar, a aVar2) {
        gi.k.m(aVar, "t");
        gi.k.m(aVar2, "f");
        return z2 ? (T) aVar.mo181invoke() : (T) aVar2.mo181invoke();
    }

    public static final RectF inset(RectF rectF, float f10, float f11, float f12, float f13) {
        gi.k.m(rectF, "<this>");
        return new RectF(rectF.left + f10, rectF.top + f11, rectF.right - f12, rectF.bottom - f13);
    }

    public static final RectF insetOrExpand(RectF rectF, boolean z2, float f10, float f11, float f12, float f13) {
        gi.k.m(rectF, "<this>");
        return z2 ? inset(rectF, f10, f11, f12, f13) : expand(rectF, f10, f11, f12, f13);
    }

    public static final List<Rect> insets(List<Rect> list, List<Rect> list2) {
        gi.k.m(list, "<this>");
        gi.k.m(list2, "insets");
        if (list.isEmpty() || list2.isEmpty() || list.size() != list2.size()) {
            return list;
        }
        ArrayList arrayList = new ArrayList(n.u0(list, 10));
        int i6 = 0;
        for (Object obj : list) {
            int i10 = i6 + 1;
            if (i6 < 0) {
                uh.a.k0();
                throw null;
            }
            arrayList.add(insets((Rect) obj, list2.get(i6)));
            i6 = i10;
        }
        return arrayList;
    }

    public static final boolean isClosedFreeForm(int i6, boolean z2) {
        return i6 == 5 && !z2;
    }

    public static final boolean isClosedMultiWindow(int i6, int i10) {
        return i10 == 1 && i6 == 6;
    }

    public static final boolean isFreeFormStyle(int i6, boolean z2, boolean z3) {
        return isRunningFreeForm(i6, z2) || (isClosedFreeForm(i6, z2) && z3);
    }

    public static final boolean isLargeDisplay(Context context) {
        gi.k.m(context, "<this>");
        ModelFeature.Companion companion = ModelFeature.Companion;
        return companion.isTabletModel() || (companion.isFoldModel() && isUnFolded(context));
    }

    public static final a isNarrowerThan(RectF rectF, float f10) {
        gi.k.m(rectF, "<this>");
        float ratio = getRatio(rectF);
        if ((Float.isInfinite(ratio) || Float.isNaN(ratio)) ? false : true) {
            if ((Float.isInfinite(f10) || Float.isNaN(f10)) ? false : true) {
                return new AnonymousClass2(rectF, f10);
            }
        }
        return AnonymousClass1.INSTANCE;
    }

    public static final boolean isOrthogonal(int i6) {
        return i6 == 1 || i6 == 3;
    }

    public static final boolean isRunningFreeForm(int i6, boolean z2) {
        return i6 == 5 && z2;
    }

    public static final boolean isUnFolded(Context context) {
        gi.k.m(context, "<this>");
        Configuration configuration = context.getResources().getConfiguration();
        return (configuration != null ? configuration.semDisplayDeviceType : 0) == 0;
    }

    public static final a isWiderThan(RectF rectF, RectF rectF2) {
        gi.k.m(rectF, "<this>");
        gi.k.m(rectF2, "compare");
        return isWiderThan(rectF, getRatio(rectF2));
    }

    public static final RectF max(List<? extends RectF> list) {
        gi.k.m(list, "<this>");
        Iterator<T> it = list.iterator();
        if (!it.hasNext()) {
            throw new NoSuchElementException();
        }
        float fMax = ((RectF) it.next()).left;
        while (it.hasNext()) {
            fMax = Math.max(fMax, ((RectF) it.next()).left);
        }
        Iterator<T> it2 = list.iterator();
        if (!it2.hasNext()) {
            throw new NoSuchElementException();
        }
        float fMax2 = ((RectF) it2.next()).top;
        while (it2.hasNext()) {
            fMax2 = Math.max(fMax2, ((RectF) it2.next()).top);
        }
        Iterator<T> it3 = list.iterator();
        if (!it3.hasNext()) {
            throw new NoSuchElementException();
        }
        float fMax3 = ((RectF) it3.next()).right;
        while (it3.hasNext()) {
            fMax3 = Math.max(fMax3, ((RectF) it3.next()).right);
        }
        Iterator<T> it4 = list.iterator();
        if (!it4.hasNext()) {
            throw new NoSuchElementException();
        }
        float fMax4 = ((RectF) it4.next()).bottom;
        while (it4.hasNext()) {
            fMax4 = Math.max(fMax4, ((RectF) it4.next()).bottom);
        }
        return new RectF(fMax, fMax2, fMax3, fMax4);
    }

    public static final RectF moveTo(RectF rectF, RectF rectF2) {
        gi.k.m(rectF, "<this>");
        gi.k.m(rectF2, "newPosition");
        float f10 = rectF2.left;
        return new RectF(f10, rectF2.top, rectF.width() + f10, rectF.height() + rectF2.top);
    }

    public static final boolean needSwapInfo(Context context, boolean z2) {
        gi.k.m(context, "<this>");
        if (isLargeDisplay(context)) {
            return false;
        }
        boolean z3 = context.getResources().getConfiguration().orientation == 2;
        return !(z3 || z2) || (z3 && z2);
    }

    public static final boolean readyToCreateSceneType(List<Bitmap> list, List<? extends Task> list2) {
        gi.k.m(list, "<this>");
        gi.k.m(list2, "tasks");
        return !list.isEmpty() && (list2.isEmpty() ^ true) && list.size() == list2.size();
    }

    public static final RectF removeWindowInsets(RectF rectF, RectF rectF2, RectF rectF3) {
        gi.k.m(rectF, "<this>");
        gi.k.m(rectF2, "windowBounds");
        gi.k.m(rectF3, "insets");
        float f10 = rectF.left;
        if (f10 == rectF2.left) {
            f10 += rectF3.left;
        }
        float f11 = rectF.top;
        if (f11 == rectF2.top) {
            f11 += rectF3.top;
        }
        float f12 = rectF.right;
        if (f12 == rectF2.right) {
            f12 -= rectF3.right;
        }
        float f13 = rectF.bottom;
        if (f13 == rectF2.bottom) {
            f13 -= rectF3.bottom;
        }
        return new RectF(f10, f11, f12, f13);
    }

    public static final RectF rotate(RectF rectF, int i6) {
        RectF rectF2;
        gi.k.m(rectF, "<this>");
        if (i6 == 1) {
            rectF2 = new RectF(rectF.bottom, rectF.left, rectF.top, rectF.right);
        } else {
            if (i6 != 3) {
                return rectF;
            }
            rectF2 = new RectF(rectF.top, rectF.right, rectF.bottom, rectF.left);
        }
        return rectF2;
    }

    public static final RectF scale(RectF rectF, float f10, float f11) {
        gi.k.m(rectF, "<this>");
        return new RectF(rectF.left * f10, rectF.top * f11, rectF.right * f10, rectF.bottom * f11);
    }

    public static final RectF scaleRectSize(RectF rectF, PointF pointF) {
        gi.k.m(rectF, "<this>");
        gi.k.m(pointF, "scale");
        return scaling(setSize(new RectF(), rectF.width(), rectF.height()), pointF);
    }

    public static final List<RectF> scaleSize(List<? extends RectF> list, PointF pointF) {
        gi.k.m(list, "<this>");
        gi.k.m(pointF, "scale");
        ArrayList arrayList = new ArrayList(n.u0(list, 10));
        for (RectF rectF : list) {
            arrayList.add(scaling(setSize(new RectF(), rectF.width(), rectF.height()), pointF));
        }
        return arrayList;
    }

    public static final RectF scaling(RectF rectF, float f10) {
        gi.k.m(rectF, "<this>");
        return new RectF(rectF.left * f10, rectF.top * f10, rectF.right * f10, rectF.bottom * f10);
    }

    public static final List<Paint> setAlpha(List<? extends Paint> list, int i6) {
        gi.k.m(list, "<this>");
        ArrayList arrayList = new ArrayList(n.u0(list, 10));
        for (Paint paint : list) {
            if (paint != null) {
                paint.setAlpha(i6);
            } else {
                paint = null;
            }
            arrayList.add(paint);
        }
        return arrayList;
    }

    public static final List<Paint> setColor(List<? extends Paint> list, int i6) {
        gi.k.m(list, "<this>");
        ArrayList arrayList = new ArrayList(n.u0(list, 10));
        for (Paint paint : list) {
            if (paint != null) {
                paint.setColor(i6);
            } else {
                paint = null;
            }
            arrayList.add(paint);
        }
        return arrayList;
    }

    public static final List<Paint> setColorFilter(List<? extends Paint> list, ColorFilter colorFilter) {
        gi.k.m(list, "<this>");
        gi.k.m(colorFilter, "colorFilter");
        ArrayList arrayList = new ArrayList(n.u0(list, 10));
        for (Paint paint : list) {
            if (paint != null) {
                paint.setColorFilter(colorFilter);
            } else {
                paint = null;
            }
            arrayList.add(paint);
        }
        return arrayList;
    }

    public static final List<Paint> setLocalMatrix(List<? extends Paint> list, List<? extends Matrix> list2, List<? extends Matrix> list3) {
        gi.k.m(list, "<this>");
        gi.k.m(list2, SALoggingUtils.SA_POSITION);
        gi.k.m(list3, "rotate");
        ArrayList arrayList = new ArrayList(n.u0(list, 10));
        int i6 = 0;
        for (Object obj : list) {
            int i10 = i6 + 1;
            Paint paint = null;
            if (i6 < 0) {
                uh.a.k0();
                throw null;
            }
            Paint paint2 = (Paint) obj;
            if (paint2 != null) {
                Shader shader = paint2.getShader();
                if (shader != null) {
                    Matrix matrix = new Matrix(list3.get(i6));
                    matrix.postConcat(list2.get(i6));
                    shader.setLocalMatrix(matrix);
                }
                paint = paint2;
            }
            arrayList.add(paint);
            i6 = i10;
        }
        return arrayList;
    }

    public static final RectF setSize(RectF rectF, int i6, int i10) {
        gi.k.m(rectF, "<this>");
        rectF.set(0.0f, 0.0f, i6, i10);
        return rectF;
    }

    public static final List<TaskSceneData> sortToThumbnailBy(List<TaskSceneData> list, SplitBounds splitBounds) {
        gi.k.m(list, "<this>");
        gi.k.m(splitBounds, "splitBounds");
        if (list.size() < 3) {
            return list;
        }
        if (SplitBoundsKt.hasPosition(splitBounds.getCellPosition(), 24)) {
            return splitBounds.getAppsStackedVertically() ? uh.a.P(list.get(2), list.get(0), list.get(1)) : uh.a.P(list.get(2), list.get(1), list.get(0));
        }
        if (SplitBoundsKt.hasPosition(splitBounds.getCellPosition(), 48)) {
            return uh.a.P(list.get(0), list.get(2), list.get(1));
        }
        if (SplitBoundsKt.hasPosition(splitBounds.getCellPosition(), 96)) {
            return splitBounds.getAppsStackedVertically() ? uh.a.P(list.get(0), list.get(2), list.get(1)) : uh.a.P(list.get(0), list.get(1), list.get(2));
        }
        return SplitBoundsKt.hasPosition(splitBounds.getCellPosition(), 72) ? uh.a.P(list.get(0), list.get(1), list.get(2)) : m.W0(list);
    }

    public static final List<RectF> splitQuarter(RectF rectF, SceneBoundInfo sceneBoundInfo) {
        gi.k.m(rectF, "<this>");
        gi.k.m(sceneBoundInfo, "sceneBoundInfo");
        RectF rectF2 = new RectF((sceneBoundInfo.getSceneRatio().getHorizontal() * rectF.width()) + rectF.left, (sceneBoundInfo.getSceneRatio().getVertical() * rectF.height()) + rectF.top, ((sceneBoundInfo.getSceneRatio().getHorizontal() + (Float.isNaN(sceneBoundInfo.getDividerRatio().getHorizontal()) ? 0.0f : sceneBoundInfo.getDividerRatio().getHorizontal())) * rectF.width()) + rectF.left, ((sceneBoundInfo.getSceneRatio().getVertical() + (Float.isNaN(sceneBoundInfo.getDividerRatio().getVertical()) ? 0.0f : sceneBoundInfo.getDividerRatio().getVertical())) * rectF.height()) + rectF.top);
        return uh.a.P(new RectF(rectF.left, rectF.top, rectF2.left, rectF2.top), new RectF(rectF2.right, rectF.top, rectF.right, rectF2.top), new RectF(rectF.left, rectF2.bottom, rectF2.left, rectF.bottom), new RectF(rectF2.right, rectF2.bottom, rectF.right, rectF.bottom));
    }

    public static final RectF subtract(RectF rectF, RectF rectF2) {
        gi.k.m(rectF, "<this>");
        gi.k.m(rectF2, "rect");
        return new RectF(rectF.left - rectF2.left, rectF.top - rectF2.top, rectF.right - rectF2.right, rectF.bottom - rectF2.bottom);
    }

    public static final Rect toRect(Insets insets) {
        gi.k.m(insets, "<this>");
        return new Rect(insets.left, insets.top, insets.right, insets.bottom);
    }

    public static final RectF toRectF(Insets insets) {
        gi.k.m(insets, "<this>");
        return new RectF(insets.left, insets.top, insets.right, insets.bottom);
    }

    public static final RectF unionRect(RectF rectF, RectF rectF2) {
        gi.k.m(rectF, "<this>");
        gi.k.m(rectF2, "r");
        RectF rectF3 = new RectF(rectF);
        rectF3.union(rectF2);
        return rectF3;
    }

    public static final float divide(float f10, float f11, float f12) {
        if ((Float.isInfinite(f11) || Float.isNaN(f11)) ? false : true) {
            if (!(f11 == 0.0f)) {
                return f10 / f11;
            }
        }
        return f10 / f12;
    }

    public static final float getRatio(PointF pointF) {
        gi.k.m(pointF, "<this>");
        return pointF.x / pointF.y;
    }

    public static final List<Float> getRectRatio(List<Rect> list) {
        gi.k.m(list, "<this>");
        ArrayList arrayList = new ArrayList(n.u0(list, 10));
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            arrayList.add(Float.valueOf(getRectRatio((Rect) it.next())));
        }
        return arrayList;
    }

    public static final boolean isClosedMultiWindow(List<Integer> list) {
        gi.k.m(list, "<this>");
        if (list.isEmpty()) {
            return false;
        }
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            if (isClosedMultiWindow(((Number) it.next()).intValue(), list.size())) {
                return true;
            }
        }
        return false;
    }

    public static final boolean isFreeFormStyle(List<Integer> list, boolean z2, boolean z3) {
        gi.k.m(list, "<this>");
        if (list.isEmpty()) {
            return false;
        }
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            if (isFreeFormStyle(((Number) it.next()).intValue(), z2, z3)) {
                return true;
            }
        }
        return false;
    }

    public static final boolean isRunningFreeForm(List<Integer> list, boolean z2) {
        gi.k.m(list, "<this>");
        if (list.isEmpty()) {
            return false;
        }
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            if (isRunningFreeForm(((Number) it.next()).intValue(), z2)) {
                return true;
            }
        }
        return false;
    }

    public static final a isWiderThan(float f10, RectF rectF) {
        gi.k.m(rectF, "compare");
        if ((Float.isInfinite(f10) || Float.isNaN(f10)) ? false : true) {
            float ratio = getRatio(rectF);
            if ((Float.isInfinite(ratio) || Float.isNaN(ratio)) ? false : true) {
                return new C03102(f10, rectF);
            }
        }
        return C03091.INSTANCE;
    }

    public static final RectF setSize(RectF rectF, float f10, float f11) {
        gi.k.m(rectF, "<this>");
        rectF.set(0.0f, 0.0f, f10, f11);
        return rectF;
    }

    public static final Rect toRect(RectF rectF) {
        gi.k.m(rectF, "<this>");
        return new Rect((int) rectF.left, (int) rectF.top, (int) rectF.right, (int) rectF.bottom);
    }

    public static final List<RectF> toRectF(List<Rect> list) {
        gi.k.m(list, "<this>");
        ArrayList arrayList = new ArrayList(n.u0(list, 10));
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            arrayList.add(new RectF((Rect) it.next()));
        }
        return arrayList;
    }

    public static final float divide(int i6, float f10, float f11) {
        if ((Float.isInfinite(f10) || Float.isNaN(f10)) ? false : true) {
            if (!(f10 == 0.0f)) {
                return i6 / f10;
            }
        }
        return i6 / f11;
    }

    public static /* synthetic */ void drawPath$default(Paint paint, Canvas canvas, RectF rectF, float f10, Matrix matrix, int i6, Object obj) {
        if ((i6 & 8) != 0) {
            matrix = new Matrix();
        }
        drawPath(paint, canvas, rectF, f10, matrix);
    }

    public static /* synthetic */ void drawPathWithRadii$default(Paint paint, Canvas canvas, RectF rectF, float[] fArr, Matrix matrix, int i6, Object obj) {
        if ((i6 & 8) != 0) {
            matrix = new Matrix();
        }
        drawPathWithRadii(paint, canvas, rectF, fArr, matrix);
    }

    public static final List<Float> getRatio(List<? extends RectF> list) {
        gi.k.m(list, "<this>");
        ArrayList arrayList = new ArrayList(n.u0(list, 10));
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            arrayList.add(Float.valueOf(getRatio((RectF) it.next())));
        }
        return arrayList;
    }

    public static final List<RectF> rotate(List<? extends RectF> list, int i6) {
        gi.k.m(list, "<this>");
        ArrayList arrayList = new ArrayList(n.u0(list, 10));
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            arrayList.add(rotate((RectF) it.next(), i6));
        }
        return arrayList;
    }

    public static final List<Rect> toRect(List<? extends RectF> list) {
        gi.k.m(list, "<this>");
        ArrayList arrayList = new ArrayList(n.u0(list, 10));
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            arrayList.add(toRect((RectF) it.next()));
        }
        return arrayList;
    }

    public static final void drawPath(List<? extends Paint> list, Canvas canvas, List<? extends RectF> list2, float f10, Matrix matrix) {
        gi.k.m(list, "<this>");
        gi.k.m(canvas, "canvas");
        gi.k.m(list2, "drawBound");
        gi.k.m(matrix, "recoverMatrix");
        int i6 = 0;
        for (Object obj : list) {
            int i10 = i6 + 1;
            if (i6 < 0) {
                uh.a.k0();
                throw null;
            }
            Paint paint = (Paint) obj;
            if (paint != null) {
                drawPath(paint, canvas, list2.get(i6), f10, matrix);
            }
            i6 = i10;
        }
    }

    public static final void drawPathWithRadii(List<? extends Paint> list, Canvas canvas, List<? extends RectF> list2, List<float[]> list3, Matrix matrix) {
        gi.k.m(list, "<this>");
        gi.k.m(canvas, "canvas");
        gi.k.m(list2, "drawBound");
        gi.k.m(list3, "cornerRadii");
        gi.k.m(matrix, "recoverMatrix");
        int i6 = 0;
        for (Object obj : list) {
            int i10 = i6 + 1;
            if (i6 < 0) {
                uh.a.k0();
                throw null;
            }
            Paint paint = (Paint) obj;
            if (paint != null) {
                drawPathWithRadii(paint, canvas, list2.get(i6), list3.get(i6), matrix);
            }
            i6 = i10;
        }
    }

    public static final a isWiderThan(RectF rectF, float f10) {
        gi.k.m(rectF, "<this>");
        float ratio = getRatio(rectF);
        if ((Float.isInfinite(ratio) || Float.isNaN(ratio)) ? false : true) {
            if ((Float.isInfinite(f10) || Float.isNaN(f10)) ? false : true) {
                return new AnonymousClass4(rectF, f10);
            }
        }
        return AnonymousClass3.INSTANCE;
    }

    public static final RectF expandInsets(boolean z2, RectF rectF, RectF rectF2) {
        gi.k.m(rectF, "bound");
        gi.k.m(rectF2, "insets");
        if (z2) {
            return expandInsets(rectF, rectF2);
        }
        return new RectF(rectF);
    }

    public static final RectF inset(RectF rectF, RectF rectF2) {
        gi.k.m(rectF, "<this>");
        gi.k.m(rectF2, "rect");
        return new RectF(rectF.left + rectF2.left, rectF.top + rectF2.top, rectF.right - rectF2.right, rectF.bottom - rectF2.bottom);
    }

    public static final Rect insets(Rect rect, Rect rect2) {
        gi.k.m(rect, "<this>");
        gi.k.m(rect2, "insets");
        return new Rect(rect.left + rect2.left, rect.top + rect2.top, rect.right - rect2.right, rect.bottom - rect2.bottom);
    }

    public static final List<RectF> moveTo(List<? extends RectF> list, List<? extends RectF> list2) {
        gi.k.m(list, "<this>");
        gi.k.m(list2, "newDest");
        ArrayList arrayList = new ArrayList(n.u0(list, 10));
        int i6 = 0;
        for (Object obj : list) {
            int i10 = i6 + 1;
            if (i6 < 0) {
                uh.a.k0();
                throw null;
            }
            arrayList.add(moveTo((RectF) obj, list2.get(i6)));
            i6 = i10;
        }
        return arrayList;
    }

    public static final List<RectF> scale(List<? extends RectF> list, float f10) {
        gi.k.m(list, "<this>");
        ArrayList arrayList = new ArrayList(n.u0(list, 10));
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            arrayList.add(scaling((RectF) it.next(), f10));
        }
        return arrayList;
    }

    public static final RectF scaling(RectF rectF, PointF pointF) {
        gi.k.m(rectF, "<this>");
        gi.k.m(pointF, "scale");
        float f10 = rectF.left;
        float f11 = pointF.x;
        float f12 = rectF.top;
        float f13 = pointF.y;
        return new RectF(f10 * f11, f12 * f13, rectF.right * f11, rectF.bottom * f13);
    }

    public static final List<RectF> scale(List<? extends RectF> list, List<Float> list2) {
        gi.k.m(list, "<this>");
        gi.k.m(list2, "scale");
        ArrayList arrayList = new ArrayList(n.u0(list, 10));
        int i6 = 0;
        for (Object obj : list) {
            int i10 = i6 + 1;
            if (i6 < 0) {
                uh.a.k0();
                throw null;
            }
            arrayList.add(scaling((RectF) obj, list2.get(i6).floatValue()));
            i6 = i10;
        }
        return arrayList;
    }

    public static final RectF inset(RectF rectF, Insets insets) {
        gi.k.m(rectF, "<this>");
        gi.k.m(insets, "insets");
        return new RectF(rectF.left + insets.left, rectF.top + insets.top, rectF.right - insets.right, rectF.bottom - insets.bottom);
    }

    public static final Rect insets(Rect rect, Insets insets) {
        gi.k.m(rect, "<this>");
        gi.k.m(insets, "insets");
        return new Rect(rect.left + insets.left, rect.top + insets.top, rect.right - insets.right, rect.bottom - insets.bottom);
    }

    public static final Rect scaling(Rect rect, PointF pointF) {
        gi.k.m(rect, "<this>");
        gi.k.m(pointF, "scale");
        float f10 = rect.left;
        float f11 = pointF.x;
        float f12 = rect.top;
        float f13 = pointF.y;
        return new Rect((int) (f10 * f11), (int) (f12 * f13), (int) (rect.right * f11), (int) (rect.bottom * f13));
    }

    public static final List<RectF> between(List<? extends RectF> list, List<? extends RectF> list2) {
        gi.k.m(list, "<this>");
        gi.k.m(list2, "rect");
        ArrayList arrayList = new ArrayList(n.u0(list, 10));
        int i6 = 0;
        for (Object obj : list) {
            int i10 = i6 + 1;
            if (i6 < 0) {
                uh.a.k0();
                throw null;
            }
            arrayList.add(between((RectF) obj, list2.get(i6)));
            i6 = i10;
        }
        return arrayList;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static final List<RectF> inset(List<? extends RectF> list, List<? extends RectF> list2) {
        gi.k.m(list, "<this>");
        gi.k.m(list2, "insets");
        if (list.isEmpty() || list2.isEmpty() || list.size() != list2.size()) {
            return list;
        }
        ArrayList arrayList = new ArrayList(n.u0(list, 10));
        int i6 = 0;
        for (Object obj : list) {
            int i10 = i6 + 1;
            if (i6 < 0) {
                uh.a.k0();
                throw null;
            }
            arrayList.add(inset((RectF) obj, list2.get(i6)));
            i6 = i10;
        }
        return arrayList;
    }

    public static final Rect insets(Rect rect, int i6, int i10, int i11, int i12) {
        gi.k.m(rect, "<this>");
        return new Rect(rect.left + i6, rect.top + i10, rect.right - i11, rect.bottom - i12);
    }

    public static final List<RectF> scaling(List<? extends RectF> list, PointF pointF) {
        gi.k.m(list, "<this>");
        gi.k.m(pointF, "scale");
        ArrayList arrayList = new ArrayList(n.u0(list, 10));
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            arrayList.add(scaling((RectF) it.next(), pointF));
        }
        return arrayList;
    }

    public static final List<Float> scaling(List<Float> list, float f10) {
        gi.k.m(list, "<this>");
        ArrayList arrayList = new ArrayList(n.u0(list, 10));
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            arrayList.add(Float.valueOf(((Number) it.next()).floatValue() * f10));
        }
        return arrayList;
    }

    public static final RectF inset(boolean z2, RectF rectF, RectF rectF2) {
        gi.k.m(rectF, "bound");
        gi.k.m(rectF2, "insets");
        return z2 ? new RectF(rectF) : inset(rectF, rectF2);
    }
}

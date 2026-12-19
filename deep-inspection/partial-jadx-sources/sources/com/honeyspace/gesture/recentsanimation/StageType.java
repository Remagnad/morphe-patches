package com.honeyspace.gesture.recentsanimation;

import android.graphics.PointF;
import android.graphics.RectF;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.taskScene.TaskSceneExtensionKt;
import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class StageType {
    private static final int BOTTOM = 64;
    public static final Companion Companion = new Companion(null);
    private static final int LEFT = 8;
    private static final int LEFT_BOTTOM = 72;
    private static final int LEFT_TOP = 24;
    private static final int RIGHT = 32;
    private static final int RIGHT_BOTTOM = 96;
    private static final int RIGHT_TOP = 48;
    private static final boolean SUPPORT_SPLIT_BACKGROUND;
    private static final int TOP = 16;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        private final PointF getDrawPositionRatio(float f10, RectF rectF, RectF rectF2, RectF rectF3) {
            RectF rectFInset = TaskSceneExtensionKt.inset(rectF, TaskSceneExtensionKt.scaling(rectF2, f10));
            return new PointF(TaskSceneExtensionKt.divide(rectF3.width(), rectFInset.width(), 1.0f), TaskSceneExtensionKt.divide(rectF3.height(), rectFInset.height(), 1.0f));
        }

        private final RectF getTaskSize(float f10, RectF rectF, RectF rectF2, RectF rectF3, PointF pointF) {
            RectF rectFRemoveWindowInsets = TaskSceneExtensionKt.removeWindowInsets(rectF3, rectF, TaskSceneExtensionKt.scaling(rectF2, f10));
            return TaskSceneExtensionKt.setSize(new RectF(), rectFRemoveWindowInsets.width() * pointF.x, rectFRemoveWindowInsets.height() * pointF.y);
        }

        public final RectF getDestRectF(RectF rectF, RectF rectF2, RectF rectF3, RectF rectF4, RectF rectF5, int i6, float f10) {
            k.m(rectF, "windowBounds");
            k.m(rectF2, "windowInsets");
            k.m(rectF3, "stageInsets");
            k.m(rectF4, "startBounds");
            k.m(rectF5, "drawPosition");
            PointF drawPositionRatio = getDrawPositionRatio(f10, rectF, rectF2, rectF5);
            RectF taskSize = getTaskSize(f10, rectF, rectF2, rectF4, drawPositionRatio);
            RectF rectFInset = TaskSceneExtensionKt.inset(rectF5, TaskSceneExtensionKt.scaling(TaskSceneExtensionKt.scaling(rectF3, 1.0f - f10), drawPositionRatio));
            if (i6 != 32) {
                if (i6 == 48) {
                    float fWidth = rectFInset.right - taskSize.width();
                    float f11 = rectFInset.top;
                    return new RectF(fWidth, f11, rectFInset.right, taskSize.height() + f11);
                }
                if (i6 != 64) {
                    if (i6 == 72) {
                        return new RectF(rectFInset.left, rectFInset.bottom - taskSize.height(), taskSize.width() + rectFInset.left, rectFInset.bottom);
                    }
                    if (i6 != 96) {
                        float f12 = rectFInset.left;
                        return new RectF(f12, rectFInset.top, taskSize.width() + f12, taskSize.height() + rectFInset.top);
                    }
                }
            }
            return new RectF(rectFInset.right - taskSize.width(), rectFInset.bottom - taskSize.height(), rectFInset.right, rectFInset.bottom);
        }

        public final boolean getSUPPORT_SPLIT_BACKGROUND() {
            return StageType.SUPPORT_SPLIT_BACKGROUND;
        }
    }

    static {
        ModelFeature.Companion companion = ModelFeature.Companion;
        SUPPORT_SPLIT_BACKGROUND = companion.isTabletModel() || companion.isFoldModel();
    }
}

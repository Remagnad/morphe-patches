package com.honeyspace.ui.common.taskScene;

import android.graphics.RectF;
import gi.k;
import kotlin.jvm.internal.f;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public abstract class FitType {
    public static final float APP_LOCK_SCALE = 0.781f;
    public static final Companion Companion = new Companion(null);
    public static final float DEFAULT_FREEFORM_LIMIT_SCALE = 0.8f;
    public static final float PHONE_PORT_FREEFORM_LIMIT_SCALE = 0.86f;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    public static /* synthetic */ RectF getFitBounds$default(FitType fitType, RectF rectF, float f10, a aVar, float f11, int i6, int i10, Object obj) {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: getFitBounds");
        }
        if ((i10 & 8) != 0) {
            f11 = 1.0f;
        }
        float f12 = f11;
        if ((i10 & 16) != 0) {
            i6 = 0;
        }
        return fitType.getFitBounds(rectF, f10, aVar, f12, i6);
    }

    public static /* synthetic */ RectF getSrcFullCropBounds$default(FitType fitType, RectF rectF, RectF rectF2, int i6, int i10, Object obj) {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: getSrcFullCropBounds");
        }
        if ((i10 & 4) != 0) {
            i6 = 0;
        }
        return fitType.getSrcFullCropBounds(rectF, rectF2, i6);
    }

    public static /* synthetic */ RectF getSrcShrinkCropBounds$default(FitType fitType, RectF rectF, float f10, int i6, int i10, Object obj) {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: getSrcShrinkCropBounds");
        }
        if ((i10 & 4) != 0) {
            i6 = 0;
        }
        return fitType.getSrcShrinkCropBounds(rectF, f10, i6);
    }

    public RectF getDestFullCropBounds(RectF rectF, float f10, float f11) {
        k.m(rectF, "splitRegion");
        return getFitBounds$default(this, rectF, f10, TaskSceneExtensionKt.isWiderThan(rectF, f10), f11, 0, 16, null);
    }

    public RectF getDestShrinkCropBounds(RectF rectF, float f10, float f11) {
        k.m(rectF, "splitRegion");
        return getFitBounds$default(this, rectF, f10, TaskSceneExtensionKt.isWiderThan(rectF, f10), f11, 0, 16, null);
    }

    public abstract RectF getFitBounds(RectF rectF, float f10, a aVar, float f11, int i6);

    public RectF getSrcFullCropBounds(RectF rectF, RectF rectF2, int i6) {
        k.m(rectF, "thumbnailSize");
        k.m(rectF2, "splitRegion");
        return getFitBounds$default(this, rectF, TaskSceneExtensionKt.getRatio(rectF2), TaskSceneExtensionKt.isWiderThan(rectF2, rectF), 0.0f, i6, 8, null);
    }

    public RectF getSrcShrinkCropBounds(RectF rectF, float f10, int i6) {
        k.m(rectF, "thumbnailBound");
        return getFitBounds$default(this, rectF, f10, TaskSceneExtensionKt.isWiderThan(f10, rectF), 0.0f, i6, 8, null);
    }

    public String toString() {
        return getClass().getSimpleName();
    }
}

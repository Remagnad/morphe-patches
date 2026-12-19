package com.honeyspace.ui.common.taskScene;

import android.graphics.PointF;
import android.graphics.RectF;

/* JADX INFO: loaded from: classes2.dex */
public final class FitTypeKt {
    /* JADX INFO: Access modifiers changed from: private */
    public static final PointF getStartOffset(int i6, RectF rectF, RectF rectF2) {
        PointF pointF;
        if (i6 == 1) {
            pointF = new PointF(rectF.width() - rectF2.width(), 0.0f);
        } else if (i6 != 2) {
            pointF = i6 != 3 ? new PointF(0.0f, 0.0f) : new PointF(0.0f, rectF.height() - rectF2.height());
        } else {
            pointF = new PointF(rectF.width() - rectF2.width(), rectF.height() - rectF2.height());
        }
        if (pointF.x < 0.0f) {
            pointF.x = 0.0f;
        }
        if (pointF.y < 0.0f) {
            pointF.y = 0.0f;
        }
        return pointF;
    }
}

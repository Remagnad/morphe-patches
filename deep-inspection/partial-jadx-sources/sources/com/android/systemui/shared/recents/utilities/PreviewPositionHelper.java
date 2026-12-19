package com.android.systemui.shared.recents.utilities;

import android.graphics.Matrix;
import android.graphics.Rect;
import android.graphics.RectF;
import com.android.systemui.shared.recents.model.ThumbnailData;
import com.android.wm.shell.util.SplitBounds;

/* JADX INFO: loaded from: classes.dex */
public class PreviewPositionHelper {
    public static final float MAX_PCT_BEFORE_ASPECT_RATIOS_CONSIDERED_DIFFERENT = 0.1f;
    public static final int STAGE_POSITION_BOTTOM_OR_RIGHT = 1;
    public static final int STAGE_POSITION_TOP_OR_LEFT = 0;
    private int mDesiredStagePosition;
    private boolean mIsOrientationChanged;
    private final Matrix mMatrix = new Matrix();
    private SplitBounds mSplitBounds;

    private int getRotationDelta(int i6, int i10) {
        int i11 = i10 - i6;
        return i11 < 0 ? i11 + 4 : i11;
    }

    private boolean isOrientationChange(int i6) {
        return i6 == 1 || i6 == 3;
    }

    private void setThumbnailRotation(int i6, Rect rect) {
        float f10;
        int iHeight;
        this.mMatrix.setRotate(i6 * 90);
        float fHeight = 0.0f;
        if (i6 != 1) {
            if (i6 == 2) {
                fHeight = rect.width();
                iHeight = rect.height();
            } else if (i6 != 3) {
                f10 = 0.0f;
            } else {
                iHeight = rect.width();
            }
            f10 = iHeight;
        } else {
            fHeight = rect.height();
            f10 = 0.0f;
        }
        this.mMatrix.postTranslate(fHeight, f10);
    }

    public Matrix getMatrix() {
        return this.mMatrix;
    }

    public boolean isOrientationChanged() {
        return this.mIsOrientationChanged;
    }

    public void setOrientationChanged(boolean z2) {
        this.mIsOrientationChanged = z2;
    }

    public void setSplitBounds(SplitBounds splitBounds, int i6) {
        this.mSplitBounds = splitBounds;
        this.mDesiredStagePosition = i6;
    }

    public void updateThumbnailMatrix(Rect rect, ThumbnailData thumbnailData, int i6, int i10, int i11, int i12, int i13, boolean z2, int i14, boolean z3) {
        float f10;
        float f11;
        int rotationDelta = getRotationDelta(i14, thumbnailData.rotation);
        RectF rectF = new RectF();
        float f12 = thumbnailData.scale;
        boolean z9 = false;
        boolean z10 = thumbnailData.windowingMode == 1 && !z2;
        boolean z11 = isOrientationChange(rotationDelta) && z10;
        float f13 = 0.0f;
        if (i6 != 0 && i10 != 0 && f12 != 0.0f) {
            boolean z12 = rotationDelta > 0 && z10;
            float fWidth = rect.width() / f12;
            float fHeight = rect.height() / f12;
            float f14 = i6;
            float f15 = i10;
            boolean zIsRelativePercentDifferenceGreaterThan = Utilities.isRelativePercentDifferenceGreaterThan(f14 / f15, z12 ? fHeight / fWidth : fWidth / fHeight, 0.1f);
            if (z12 && zIsRelativePercentDifferenceGreaterThan) {
                z12 = false;
            } else {
                z9 = z11;
            }
            if (zIsRelativePercentDifferenceGreaterThan) {
                Rect rect2 = thumbnailData.letterboxInsets;
                float f16 = rect2.left;
                rectF.left = f16;
                float f17 = rect2.right;
                rectF.right = f17;
                float f18 = rect2.top;
                rectF.top = f18;
                float f19 = rect2.bottom;
                rectF.bottom = f19;
                f10 = fWidth - (f16 + f17);
                f11 = fHeight - (f18 + f19);
            } else {
                f10 = fWidth;
                f11 = fHeight;
            }
            if (z9) {
                f15 = f14;
                f14 = f15;
            }
            float f20 = f14 / f15;
            float fMin = f10 / f20;
            if (fMin > f11) {
                fMin = f11 < f15 ? Math.min(f15, fHeight) : f11;
                float f21 = fMin * f20;
                if (f21 > fWidth) {
                    fMin = fWidth / f20;
                } else {
                    fWidth = f21;
                }
            } else {
                fWidth = f10;
            }
            if (z3) {
                float f22 = (f10 - fWidth) + rectF.left;
                rectF.left = f22;
                float f23 = rectF.right;
                if (f23 < 0.0f) {
                    rectF.left = f22 + f23;
                    rectF.right = 0.0f;
                }
            } else {
                float f24 = (f10 - fWidth) + rectF.right;
                rectF.right = f24;
                float f25 = rectF.left;
                if (f25 < 0.0f) {
                    rectF.right = f24 + f25;
                    rectF.left = 0.0f;
                }
            }
            float f26 = (f11 - fMin) + rectF.bottom;
            rectF.bottom = f26;
            float f27 = rectF.top;
            if (f27 < 0.0f) {
                rectF.bottom = f26 + f27;
                rectF.top = 0.0f;
            } else if (f26 < 0.0f) {
                rectF.top = f27 + f26;
                rectF.bottom = 0.0f;
            }
            f13 = f14 / (fWidth * f12);
            z11 = z9;
            z9 = z12;
        }
        if (z9) {
            setThumbnailRotation(rotationDelta, rect);
        } else {
            this.mMatrix.setTranslate((-rectF.left) * f12, (-rectF.top) * f12);
        }
        this.mMatrix.postScale(f13, f13);
        this.mIsOrientationChanged = z11;
    }
}

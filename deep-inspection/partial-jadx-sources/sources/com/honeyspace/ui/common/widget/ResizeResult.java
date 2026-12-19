package com.honeyspace.ui.common.widget;

import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class ResizeResult {
    private int height;
    private float scaleToResize;
    private int width;

    public ResizeResult() {
        this(0, 0, 0.0f, 7, null);
    }

    public static /* synthetic */ ResizeResult copy$default(ResizeResult resizeResult, int i6, int i10, float f10, int i11, Object obj) {
        if ((i11 & 1) != 0) {
            i6 = resizeResult.width;
        }
        if ((i11 & 2) != 0) {
            i10 = resizeResult.height;
        }
        if ((i11 & 4) != 0) {
            f10 = resizeResult.scaleToResize;
        }
        return resizeResult.copy(i6, i10, f10);
    }

    public final int component1() {
        return this.width;
    }

    public final int component2() {
        return this.height;
    }

    public final float component3() {
        return this.scaleToResize;
    }

    public final ResizeResult copy(int i6, int i10, float f10) {
        return new ResizeResult(i6, i10, f10);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof ResizeResult)) {
            return false;
        }
        ResizeResult resizeResult = (ResizeResult) obj;
        return this.width == resizeResult.width && this.height == resizeResult.height && Float.compare(this.scaleToResize, resizeResult.scaleToResize) == 0;
    }

    public final int getHeight() {
        return this.height;
    }

    public final float getScaleToResize() {
        return this.scaleToResize;
    }

    public final int getWidth() {
        return this.width;
    }

    public int hashCode() {
        return Float.hashCode(this.scaleToResize) + i4.e.e(this.height, Integer.hashCode(this.width) * 31, 31);
    }

    public final void setHeight(int i6) {
        this.height = i6;
    }

    public final void setScaleToResize(float f10) {
        this.scaleToResize = f10;
    }

    public final void setWidth(int i6) {
        this.width = i6;
    }

    public String toString() {
        int i6 = this.width;
        int i10 = this.height;
        float f10 = this.scaleToResize;
        StringBuilder sbS = android.support.v4.media.e.s("ResizeResult(width=", i6, ", height=", i10, ", scaleToResize=");
        sbS.append(f10);
        sbS.append(")");
        return sbS.toString();
    }

    public ResizeResult(int i6, int i10, float f10) {
        this.width = i6;
        this.height = i10;
        this.scaleToResize = f10;
    }

    public /* synthetic */ ResizeResult(int i6, int i10, float f10, int i11, f fVar) {
        this((i11 & 1) != 0 ? 0 : i6, (i11 & 2) != 0 ? 0 : i10, (i11 & 4) != 0 ? 0.0f : f10);
    }
}

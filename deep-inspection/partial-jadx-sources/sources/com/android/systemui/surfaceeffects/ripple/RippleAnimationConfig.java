package com.android.systemui.surfaceeffects.ripple;

import android.support.v4.media.e;
import com.android.systemui.shared.launcher.ViewCompat;
import com.honeyspace.transition.data.AppTransitionParams;
import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class RippleAnimationConfig {
    private final RippleShader.FadeParams baseRingFadeParams;
    private final RippleShader.FadeParams centerFillFadeParams;
    private final float centerX;
    private final float centerY;
    private int color;
    private final long duration;
    private final float maxHeight;
    private final float maxWidth;
    private final int opacity;
    private final float pixelDensity;
    private final RippleShader.RippleShape rippleShape;
    private final boolean shouldDistort;
    private final RippleShader.FadeParams sparkleRingFadeParams;
    private final float sparkleStrength;

    public RippleAnimationConfig() {
        this(null, 0L, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0, 0, 0.0f, null, null, null, false, 16383, null);
    }

    public final RippleShader.RippleShape component1() {
        return this.rippleShape;
    }

    public final float component10() {
        return this.sparkleStrength;
    }

    public final RippleShader.FadeParams component11() {
        return this.baseRingFadeParams;
    }

    public final RippleShader.FadeParams component12() {
        return this.sparkleRingFadeParams;
    }

    public final RippleShader.FadeParams component13() {
        return this.centerFillFadeParams;
    }

    public final boolean component14() {
        return this.shouldDistort;
    }

    public final long component2() {
        return this.duration;
    }

    public final float component3() {
        return this.centerX;
    }

    public final float component4() {
        return this.centerY;
    }

    public final float component5() {
        return this.maxWidth;
    }

    public final float component6() {
        return this.maxHeight;
    }

    public final float component7() {
        return this.pixelDensity;
    }

    public final int component8() {
        return this.color;
    }

    public final int component9() {
        return this.opacity;
    }

    public final RippleAnimationConfig copy(RippleShader.RippleShape rippleShape, long j10, float f10, float f11, float f12, float f13, float f14, int i6, int i10, float f15, RippleShader.FadeParams fadeParams, RippleShader.FadeParams fadeParams2, RippleShader.FadeParams fadeParams3, boolean z2) {
        k.m(rippleShape, "rippleShape");
        return new RippleAnimationConfig(rippleShape, j10, f10, f11, f12, f13, f14, i6, i10, f15, fadeParams, fadeParams2, fadeParams3, z2);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof RippleAnimationConfig)) {
            return false;
        }
        RippleAnimationConfig rippleAnimationConfig = (RippleAnimationConfig) obj;
        return this.rippleShape == rippleAnimationConfig.rippleShape && this.duration == rippleAnimationConfig.duration && Float.compare(this.centerX, rippleAnimationConfig.centerX) == 0 && Float.compare(this.centerY, rippleAnimationConfig.centerY) == 0 && Float.compare(this.maxWidth, rippleAnimationConfig.maxWidth) == 0 && Float.compare(this.maxHeight, rippleAnimationConfig.maxHeight) == 0 && Float.compare(this.pixelDensity, rippleAnimationConfig.pixelDensity) == 0 && this.color == rippleAnimationConfig.color && this.opacity == rippleAnimationConfig.opacity && Float.compare(this.sparkleStrength, rippleAnimationConfig.sparkleStrength) == 0 && k.d(this.baseRingFadeParams, rippleAnimationConfig.baseRingFadeParams) && k.d(this.sparkleRingFadeParams, rippleAnimationConfig.sparkleRingFadeParams) && k.d(this.centerFillFadeParams, rippleAnimationConfig.centerFillFadeParams) && this.shouldDistort == rippleAnimationConfig.shouldDistort;
    }

    public final RippleShader.FadeParams getBaseRingFadeParams() {
        return this.baseRingFadeParams;
    }

    public final RippleShader.FadeParams getCenterFillFadeParams() {
        return this.centerFillFadeParams;
    }

    public final float getCenterX() {
        return this.centerX;
    }

    public final float getCenterY() {
        return this.centerY;
    }

    public final int getColor() {
        return this.color;
    }

    public final long getDuration() {
        return this.duration;
    }

    public final float getMaxHeight() {
        return this.maxHeight;
    }

    public final float getMaxWidth() {
        return this.maxWidth;
    }

    public final int getOpacity() {
        return this.opacity;
    }

    public final float getPixelDensity() {
        return this.pixelDensity;
    }

    public final RippleShader.RippleShape getRippleShape() {
        return this.rippleShape;
    }

    public final boolean getShouldDistort() {
        return this.shouldDistort;
    }

    public final RippleShader.FadeParams getSparkleRingFadeParams() {
        return this.sparkleRingFadeParams;
    }

    public final float getSparkleStrength() {
        return this.sparkleStrength;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v18, types: [int] */
    /* JADX WARN: Type inference failed for: r4v2, types: [int] */
    /* JADX WARN: Type inference failed for: r4v3 */
    /* JADX WARN: Type inference failed for: r4v4 */
    public int hashCode() {
        int iG = e.g(this.sparkleStrength, i4.e.e(this.opacity, i4.e.e(this.color, e.g(this.pixelDensity, e.g(this.maxHeight, e.g(this.maxWidth, e.g(this.centerY, e.g(this.centerX, e.h(this.duration, this.rippleShape.hashCode() * 31, 31), 31), 31), 31), 31), 31), 31), 31), 31);
        RippleShader.FadeParams fadeParams = this.baseRingFadeParams;
        int iHashCode = (iG + (fadeParams == null ? 0 : fadeParams.hashCode())) * 31;
        RippleShader.FadeParams fadeParams2 = this.sparkleRingFadeParams;
        int iHashCode2 = (iHashCode + (fadeParams2 == null ? 0 : fadeParams2.hashCode())) * 31;
        RippleShader.FadeParams fadeParams3 = this.centerFillFadeParams;
        int iHashCode3 = (iHashCode2 + (fadeParams3 != null ? fadeParams3.hashCode() : 0)) * 31;
        boolean z2 = this.shouldDistort;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        return iHashCode3 + r10;
    }

    public final void setColor(int i6) {
        this.color = i6;
    }

    public String toString() {
        return "RippleAnimationConfig(rippleShape=" + this.rippleShape + ", duration=" + this.duration + ", centerX=" + this.centerX + ", centerY=" + this.centerY + ", maxWidth=" + this.maxWidth + ", maxHeight=" + this.maxHeight + ", pixelDensity=" + this.pixelDensity + ", color=" + this.color + ", opacity=" + this.opacity + ", sparkleStrength=" + this.sparkleStrength + ", baseRingFadeParams=" + this.baseRingFadeParams + ", sparkleRingFadeParams=" + this.sparkleRingFadeParams + ", centerFillFadeParams=" + this.centerFillFadeParams + ", shouldDistort=" + this.shouldDistort + ")";
    }

    public RippleAnimationConfig(RippleShader.RippleShape rippleShape, long j10, float f10, float f11, float f12, float f13, float f14, int i6, int i10, float f15, RippleShader.FadeParams fadeParams, RippleShader.FadeParams fadeParams2, RippleShader.FadeParams fadeParams3, boolean z2) {
        k.m(rippleShape, "rippleShape");
        this.rippleShape = rippleShape;
        this.duration = j10;
        this.centerX = f10;
        this.centerY = f11;
        this.maxWidth = f12;
        this.maxHeight = f13;
        this.pixelDensity = f14;
        this.color = i6;
        this.opacity = i10;
        this.sparkleStrength = f15;
        this.baseRingFadeParams = fadeParams;
        this.sparkleRingFadeParams = fadeParams2;
        this.centerFillFadeParams = fadeParams3;
        this.shouldDistort = z2;
    }

    public /* synthetic */ RippleAnimationConfig(RippleShader.RippleShape rippleShape, long j10, float f10, float f11, float f12, float f13, float f14, int i6, int i10, float f15, RippleShader.FadeParams fadeParams, RippleShader.FadeParams fadeParams2, RippleShader.FadeParams fadeParams3, boolean z2, int i11, f fVar) {
        this((i11 & 1) != 0 ? RippleShader.RippleShape.CIRCLE : rippleShape, (i11 & 2) != 0 ? 0L : j10, (i11 & 4) != 0 ? 0.0f : f10, (i11 & 8) != 0 ? 0.0f : f11, (i11 & 16) != 0 ? 0.0f : f12, (i11 & 32) == 0 ? f13 : 0.0f, (i11 & 64) != 0 ? 1.0f : f14, (i11 & 128) != 0 ? -1 : i6, (i11 & 256) != 0 ? 115 : i10, (i11 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? 0.3f : f15, (i11 & 1024) != 0 ? null : fadeParams, (i11 & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) != 0 ? null : fadeParams2, (i11 & AppTransitionParams.TransitionParams.FLAG_SCALE) == 0 ? fadeParams3 : null, (i11 & AppTransitionParams.TransitionParams.FLAG_CROP) != 0 ? true : z2);
    }
}

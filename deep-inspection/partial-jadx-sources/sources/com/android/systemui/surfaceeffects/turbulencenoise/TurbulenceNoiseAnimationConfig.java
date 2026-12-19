package com.android.systemui.surfaceeffects.turbulencenoise;

import android.graphics.BlendMode;
import android.support.v4.media.e;
import com.android.systemui.shared.launcher.ViewCompat;
import com.honeyspace.transition.data.AppTransitionParams;
import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class TurbulenceNoiseAnimationConfig {
    public static final int DEFAULT_BACKGROUND_COLOR = -16777216;
    public static final int DEFAULT_COLOR = -1;
    public static final float DEFAULT_EASING_DURATION_IN_MILLIS = 750.0f;
    public static final float DEFAULT_LUMA_MATTE_BLEND_FACTOR = 1.0f;
    public static final float DEFAULT_LUMA_MATTE_OVERALL_BRIGHTNESS = 0.0f;
    public static final float DEFAULT_LUMINOSITY_MULTIPLIER = 1.0f;
    public static final float DEFAULT_MAX_DURATION_IN_MILLIS = 30000.0f;
    public static final float DEFAULT_NOISE_GRID_COUNT = 1.2f;
    public static final float DEFAULT_NOISE_SPEED_Z = 0.3f;
    public static final int DEFAULT_OPACITY = 150;
    private final int backgroundColor;
    private final BlendMode blendMode;
    private int color;
    private final float easeInDuration;
    private final float easeOutDuration;
    private final float gridCount;
    private final float height;
    private final float lumaMatteBlendFactor;
    private final float lumaMatteOverallBrightness;
    private final float luminosityMultiplier;
    private final float maxDuration;
    private final float noiseMoveSpeedX;
    private final float noiseMoveSpeedY;
    private final float noiseMoveSpeedZ;
    private final Runnable onAnimationEnd;
    private final int opacity;
    private final float pixelDensity;
    private final float width;
    public static final Companion Companion = new Companion(null);
    private static final BlendMode DEFAULT_BLEND_MODE = BlendMode.SRC_OVER;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public final BlendMode getDEFAULT_BLEND_MODE() {
            return TurbulenceNoiseAnimationConfig.DEFAULT_BLEND_MODE;
        }
    }

    public TurbulenceNoiseAnimationConfig() {
        this(0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0, 0, 0, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, null, null, 0.0f, 0.0f, 262143, null);
    }

    public final float component1() {
        return this.gridCount;
    }

    public final float component10() {
        return this.height;
    }

    public final float component11() {
        return this.maxDuration;
    }

    public final float component12() {
        return this.easeInDuration;
    }

    public final float component13() {
        return this.easeOutDuration;
    }

    public final float component14() {
        return this.pixelDensity;
    }

    public final BlendMode component15() {
        return this.blendMode;
    }

    public final Runnable component16() {
        return this.onAnimationEnd;
    }

    public final float component17() {
        return this.lumaMatteBlendFactor;
    }

    public final float component18() {
        return this.lumaMatteOverallBrightness;
    }

    public final float component2() {
        return this.luminosityMultiplier;
    }

    public final float component3() {
        return this.noiseMoveSpeedX;
    }

    public final float component4() {
        return this.noiseMoveSpeedY;
    }

    public final float component5() {
        return this.noiseMoveSpeedZ;
    }

    public final int component6() {
        return this.color;
    }

    public final int component7() {
        return this.backgroundColor;
    }

    public final int component8() {
        return this.opacity;
    }

    public final float component9() {
        return this.width;
    }

    public final TurbulenceNoiseAnimationConfig copy(float f10, float f11, float f12, float f13, float f14, int i6, int i10, int i11, float f15, float f16, float f17, float f18, float f19, float f20, BlendMode blendMode, Runnable runnable, float f21, float f22) {
        k.m(blendMode, "blendMode");
        return new TurbulenceNoiseAnimationConfig(f10, f11, f12, f13, f14, i6, i10, i11, f15, f16, f17, f18, f19, f20, blendMode, runnable, f21, f22);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof TurbulenceNoiseAnimationConfig)) {
            return false;
        }
        TurbulenceNoiseAnimationConfig turbulenceNoiseAnimationConfig = (TurbulenceNoiseAnimationConfig) obj;
        return Float.compare(this.gridCount, turbulenceNoiseAnimationConfig.gridCount) == 0 && Float.compare(this.luminosityMultiplier, turbulenceNoiseAnimationConfig.luminosityMultiplier) == 0 && Float.compare(this.noiseMoveSpeedX, turbulenceNoiseAnimationConfig.noiseMoveSpeedX) == 0 && Float.compare(this.noiseMoveSpeedY, turbulenceNoiseAnimationConfig.noiseMoveSpeedY) == 0 && Float.compare(this.noiseMoveSpeedZ, turbulenceNoiseAnimationConfig.noiseMoveSpeedZ) == 0 && this.color == turbulenceNoiseAnimationConfig.color && this.backgroundColor == turbulenceNoiseAnimationConfig.backgroundColor && this.opacity == turbulenceNoiseAnimationConfig.opacity && Float.compare(this.width, turbulenceNoiseAnimationConfig.width) == 0 && Float.compare(this.height, turbulenceNoiseAnimationConfig.height) == 0 && Float.compare(this.maxDuration, turbulenceNoiseAnimationConfig.maxDuration) == 0 && Float.compare(this.easeInDuration, turbulenceNoiseAnimationConfig.easeInDuration) == 0 && Float.compare(this.easeOutDuration, turbulenceNoiseAnimationConfig.easeOutDuration) == 0 && Float.compare(this.pixelDensity, turbulenceNoiseAnimationConfig.pixelDensity) == 0 && this.blendMode == turbulenceNoiseAnimationConfig.blendMode && k.d(this.onAnimationEnd, turbulenceNoiseAnimationConfig.onAnimationEnd) && Float.compare(this.lumaMatteBlendFactor, turbulenceNoiseAnimationConfig.lumaMatteBlendFactor) == 0 && Float.compare(this.lumaMatteOverallBrightness, turbulenceNoiseAnimationConfig.lumaMatteOverallBrightness) == 0;
    }

    public final int getBackgroundColor() {
        return this.backgroundColor;
    }

    public final BlendMode getBlendMode() {
        return this.blendMode;
    }

    public final int getColor() {
        return this.color;
    }

    public final float getEaseInDuration() {
        return this.easeInDuration;
    }

    public final float getEaseOutDuration() {
        return this.easeOutDuration;
    }

    public final float getGridCount() {
        return this.gridCount;
    }

    public final float getHeight() {
        return this.height;
    }

    public final float getLumaMatteBlendFactor() {
        return this.lumaMatteBlendFactor;
    }

    public final float getLumaMatteOverallBrightness() {
        return this.lumaMatteOverallBrightness;
    }

    public final float getLuminosityMultiplier() {
        return this.luminosityMultiplier;
    }

    public final float getMaxDuration() {
        return this.maxDuration;
    }

    public final float getNoiseMoveSpeedX() {
        return this.noiseMoveSpeedX;
    }

    public final float getNoiseMoveSpeedY() {
        return this.noiseMoveSpeedY;
    }

    public final float getNoiseMoveSpeedZ() {
        return this.noiseMoveSpeedZ;
    }

    public final Runnable getOnAnimationEnd() {
        return this.onAnimationEnd;
    }

    public final int getOpacity() {
        return this.opacity;
    }

    public final float getPixelDensity() {
        return this.pixelDensity;
    }

    public final float getWidth() {
        return this.width;
    }

    public int hashCode() {
        int iHashCode = (this.blendMode.hashCode() + e.g(this.pixelDensity, e.g(this.easeOutDuration, e.g(this.easeInDuration, e.g(this.maxDuration, e.g(this.height, e.g(this.width, i4.e.e(this.opacity, i4.e.e(this.backgroundColor, i4.e.e(this.color, e.g(this.noiseMoveSpeedZ, e.g(this.noiseMoveSpeedY, e.g(this.noiseMoveSpeedX, e.g(this.luminosityMultiplier, Float.hashCode(this.gridCount) * 31, 31), 31), 31), 31), 31), 31), 31), 31), 31), 31), 31), 31), 31)) * 31;
        Runnable runnable = this.onAnimationEnd;
        return Float.hashCode(this.lumaMatteOverallBrightness) + e.g(this.lumaMatteBlendFactor, (iHashCode + (runnable == null ? 0 : runnable.hashCode())) * 31, 31);
    }

    public final void setColor(int i6) {
        this.color = i6;
    }

    public String toString() {
        float f10 = this.gridCount;
        float f11 = this.luminosityMultiplier;
        float f12 = this.noiseMoveSpeedX;
        float f13 = this.noiseMoveSpeedY;
        float f14 = this.noiseMoveSpeedZ;
        int i6 = this.color;
        int i10 = this.backgroundColor;
        int i11 = this.opacity;
        float f15 = this.width;
        float f16 = this.height;
        float f17 = this.maxDuration;
        float f18 = this.easeInDuration;
        float f19 = this.easeOutDuration;
        float f20 = this.pixelDensity;
        BlendMode blendMode = this.blendMode;
        Runnable runnable = this.onAnimationEnd;
        float f21 = this.lumaMatteBlendFactor;
        float f22 = this.lumaMatteOverallBrightness;
        StringBuilder sb2 = new StringBuilder("TurbulenceNoiseAnimationConfig(gridCount=");
        sb2.append(f10);
        sb2.append(", luminosityMultiplier=");
        sb2.append(f11);
        sb2.append(", noiseMoveSpeedX=");
        e.z(sb2, f12, ", noiseMoveSpeedY=", f13, ", noiseMoveSpeedZ=");
        sb2.append(f14);
        sb2.append(", color=");
        sb2.append(i6);
        sb2.append(", backgroundColor=");
        i4.e.u(sb2, i10, ", opacity=", i11, ", width=");
        e.z(sb2, f15, ", height=", f16, ", maxDuration=");
        e.z(sb2, f17, ", easeInDuration=", f18, ", easeOutDuration=");
        e.z(sb2, f19, ", pixelDensity=", f20, ", blendMode=");
        sb2.append(blendMode);
        sb2.append(", onAnimationEnd=");
        sb2.append(runnable);
        sb2.append(", lumaMatteBlendFactor=");
        sb2.append(f21);
        sb2.append(", lumaMatteOverallBrightness=");
        sb2.append(f22);
        sb2.append(")");
        return sb2.toString();
    }

    public TurbulenceNoiseAnimationConfig(float f10, float f11, float f12, float f13, float f14, int i6, int i10, int i11, float f15, float f16, float f17, float f18, float f19, float f20, BlendMode blendMode, Runnable runnable, float f21, float f22) {
        k.m(blendMode, "blendMode");
        this.gridCount = f10;
        this.luminosityMultiplier = f11;
        this.noiseMoveSpeedX = f12;
        this.noiseMoveSpeedY = f13;
        this.noiseMoveSpeedZ = f14;
        this.color = i6;
        this.backgroundColor = i10;
        this.opacity = i11;
        this.width = f15;
        this.height = f16;
        this.maxDuration = f17;
        this.easeInDuration = f18;
        this.easeOutDuration = f19;
        this.pixelDensity = f20;
        this.blendMode = blendMode;
        this.onAnimationEnd = runnable;
        this.lumaMatteBlendFactor = f21;
        this.lumaMatteOverallBrightness = f22;
    }

    public /* synthetic */ TurbulenceNoiseAnimationConfig(float f10, float f11, float f12, float f13, float f14, int i6, int i10, int i11, float f15, float f16, float f17, float f18, float f19, float f20, BlendMode blendMode, Runnable runnable, float f21, float f22, int i12, f fVar) {
        this((i12 & 1) != 0 ? 1.2f : f10, (i12 & 2) != 0 ? 1.0f : f11, (i12 & 4) != 0 ? 0.0f : f12, (i12 & 8) != 0 ? 0.0f : f13, (i12 & 16) != 0 ? 0.3f : f14, (i12 & 32) != 0 ? -1 : i6, (i12 & 64) != 0 ? DEFAULT_BACKGROUND_COLOR : i10, (i12 & 128) != 0 ? 150 : i11, (i12 & 256) != 0 ? 0.0f : f15, (i12 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? 0.0f : f16, (i12 & 1024) != 0 ? 30000.0f : f17, (i12 & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) != 0 ? 750.0f : f18, (i12 & AppTransitionParams.TransitionParams.FLAG_SCALE) == 0 ? f19 : 750.0f, (i12 & AppTransitionParams.TransitionParams.FLAG_CROP) != 0 ? 1.0f : f20, (i12 & AppTransitionParams.TransitionParams.FLAG_WITHOUT_ICON) != 0 ? DEFAULT_BLEND_MODE : blendMode, (i12 & AppTransitionParams.TransitionParams.FLAG_WIDGET_ANIM) != 0 ? null : runnable, (i12 & AppTransitionParams.TransitionParams.FLAG_WIDGET) != 0 ? 1.0f : f21, (i12 & AppTransitionParams.TransitionParams.FLAG_WIDGET_BACKGROUND) != 0 ? 0.0f : f22);
    }
}

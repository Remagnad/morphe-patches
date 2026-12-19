package com.honeyspace.transition.floating;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.FloatArrayEvaluator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.Region;
import android.graphics.drawable.AdaptiveIconDrawable;
import android.graphics.drawable.ColorDrawable;
import android.view.View;
import android.view.ViewOutlineProvider;
import com.android.systemui.surfaceeffects.turbulencenoise.TurbulenceNoiseAnimationConfig;
import com.honeyspace.transition.anim.RevealOutlineAnimation;
import com.honeyspace.transition.anim.RoundedRectRevealOutlineProvider;
import com.honeyspace.transition.anim.d;
import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public abstract class IconShape {
    private static final float ICON_VISIBLE_AREA_FACTOR = 0.92f;
    public static final Companion Companion = new Companion(null);
    private static IconShape shape = new Circle();
    private static float normalizationScale = 0.92f;

    public static final class Circle extends PathShape {
        private final float[] tempRadii = new float[8];

        private final float[] getRadiiArray(float f10, float f11) {
            float[] fArr = this.tempRadii;
            fArr[7] = f10;
            fArr[6] = f10;
            fArr[3] = f10;
            fArr[2] = f10;
            fArr[1] = f10;
            fArr[0] = f10;
            fArr[5] = f11;
            fArr[4] = f11;
            return fArr;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void newUpdateListener$lambda$0(FloatArrayEvaluator floatArrayEvaluator, float[] fArr, float[] fArr2, Path path, Circle circle, ValueAnimator valueAnimator) {
            k.m(floatArrayEvaluator, "$evaluator");
            k.m(fArr, "$startValues");
            k.m(fArr2, "$endValues");
            k.m(path, "$outPath");
            k.m(circle, "this$0");
            k.m(valueAnimator, "anim");
            Object animatedValue = valueAnimator.getAnimatedValue();
            k.k(animatedValue, "null cannot be cast to non-null type kotlin.Float");
            float[] fArrEvaluate = floatArrayEvaluator.evaluate(((Float) animatedValue).floatValue(), fArr, fArr2);
            path.addRoundRect(fArrEvaluate[0], fArrEvaluate[1], fArrEvaluate[2], fArrEvaluate[3], circle.getRadiiArray(fArrEvaluate[4], fArrEvaluate[5]), Path.Direction.CW);
        }

        @Override // com.honeyspace.transition.floating.IconShape
        public void addToPath(Path path, float f10, float f11, float f12) {
            k.m(path, "path");
            path.addCircle(f10 + f12, f11 + f12, f12, Path.Direction.CW);
        }

        @Override // com.honeyspace.transition.floating.IconShape
        public boolean enableShapeDetection() {
            return true;
        }

        public final float getStartRadius(Rect rect) {
            k.m(rect, "startRect");
            return rect.width() / 2.0f;
        }

        @Override // com.honeyspace.transition.floating.IconShape.PathShape
        public ValueAnimator.AnimatorUpdateListener newUpdateListener(Rect rect, Rect rect2, float f10, Path path) {
            k.m(rect, "startRect");
            k.m(rect2, "endRect");
            k.m(path, "outPath");
            float startRadius = getStartRadius(rect);
            return new b(new FloatArrayEvaluator(new float[6]), new float[]{rect.left, rect.top, rect.right, rect.bottom, startRadius, startRadius}, new float[]{rect2.left, rect2.top, rect2.right, rect2.bottom, f10, f10}, path, this, 0);
        }
    }

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
        private final IconShape getShapeDefinition(String str, float f10) {
            switch (str.hashCode()) {
                case -1599780719:
                    if (str.equals("TearDrop")) {
                        return new TearDrop(f10);
                    }
                    break;
                case -716854276:
                    if (str.equals("Squircle")) {
                        return new Squircle(f10);
                    }
                    break;
                case -458911222:
                    if (str.equals("RoundedSquare")) {
                        return new RoundedSquare(f10);
                    }
                    break;
                case 2018617584:
                    if (str.equals("Circle")) {
                        return new Circle();
                    }
                    break;
            }
            throw new IllegalArgumentException("Invalid shape type: ".concat(str));
        }

        public final float getNormalizationScale() {
            return IconShape.normalizationScale;
        }

        public final IconShape getShape() {
            return IconShape.shape;
        }

        public final void init(Context context) {
            k.m(context, "context");
            pickBestShape(context);
        }

        public final void pickBestShape(Context context) {
            k.m(context, "context");
            Region region = new Region(0, 0, 200, 200);
            Region region2 = new Region();
            AdaptiveIconDrawable adaptiveIconDrawable = new AdaptiveIconDrawable(new ColorDrawable(TurbulenceNoiseAnimationConfig.DEFAULT_BACKGROUND_COLOR), new ColorDrawable(TurbulenceNoiseAnimationConfig.DEFAULT_BACKGROUND_COLOR));
            adaptiveIconDrawable.setBounds(0, 0, 200, 200);
            region2.setPath(adaptiveIconDrawable.getIconMask(), region);
            IconShape.normalizationScale = IconNormalizer.Companion.normalizeAdaptiveIcon(adaptiveIconDrawable, 200, null);
        }
    }

    public static abstract class PathShape extends IconShape {
        private final Path tmpPath = new Path();

        /* JADX INFO: Access modifiers changed from: private */
        /* JADX WARN: Multi-variable type inference failed */
        public static final void createRevealAnimator$lambda$0(Path path, ValueAnimator.AnimatorUpdateListener animatorUpdateListener, View view, ValueAnimator valueAnimator) {
            k.m(path, "$path");
            k.m(animatorUpdateListener, "$listener");
            path.reset();
            k.j(valueAnimator);
            animatorUpdateListener.onAnimationUpdate(valueAnimator);
            if (view != 0) {
                ((ClipPathView) view).setClipPath(path);
            }
        }

        @Override // com.honeyspace.transition.floating.IconShape
        public <T extends View & ClipPathView> Animator createRevealAnimator(final T t10, Rect rect, Rect rect2, float f10, boolean z2) {
            k.m(rect, "startRect");
            k.m(rect2, "endRect");
            Path path = new Path();
            ValueAnimator.AnimatorUpdateListener animatorUpdateListenerNewUpdateListener = newUpdateListener(rect, rect2, f10, path);
            ValueAnimator valueAnimatorOfFloat = z2 ? ValueAnimator.ofFloat(1.0f, 0.0f) : ValueAnimator.ofFloat(0.0f, 1.0f);
            valueAnimatorOfFloat.addListener(new AnimatorListenerAdapter() { // from class: com.honeyspace.transition.floating.IconShape$PathShape$createRevealAnimator$1
                private ViewOutlineProvider oldOutlineProvider;

                /* JADX WARN: Multi-variable type inference failed */
                @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                public void onAnimationEnd(Animator animator) {
                    k.m(animator, "animation");
                    View view = t10;
                    if (view != 0) {
                        view.setTranslationZ(0.0f);
                        ((ClipPathView) view).setClipPath(null);
                        view.setOutlineProvider(this.oldOutlineProvider);
                    }
                }

                @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                public void onAnimationStart(Animator animator) {
                    k.m(animator, "animation");
                    View view = t10;
                    if (view != null) {
                        this.oldOutlineProvider = view.getOutlineProvider();
                        view.setOutlineProvider(null);
                        view.setTranslationZ(-view.getElevation());
                    }
                }
            });
            valueAnimatorOfFloat.addUpdateListener(new d(path, animatorUpdateListenerNewUpdateListener, 1, t10));
            return valueAnimatorOfFloat;
        }

        @Override // com.honeyspace.transition.floating.IconShape
        public void drawShape(Canvas canvas, float f10, float f11, float f12, Paint paint) {
            k.m(canvas, "canvas");
            this.tmpPath.reset();
            addToPath(this.tmpPath, f10, f11, f12);
            Path path = this.tmpPath;
            k.j(paint);
            canvas.drawPath(path, paint);
        }

        public abstract ValueAnimator.AnimatorUpdateListener newUpdateListener(Rect rect, Rect rect2, float f10, Path path);
    }

    public static final class RoundedSquare extends SimpleRectShape {
        private final float radiusRatio;

        public RoundedSquare(float f10) {
            this.radiusRatio = f10;
        }

        @Override // com.honeyspace.transition.floating.IconShape
        public void addToPath(Path path, float f10, float f11, float f12) {
            k.m(path, "path");
            float f13 = f10 + f12;
            float f14 = f11 + f12;
            float f15 = f12 * this.radiusRatio;
            path.addRoundRect(f13 - f12, f14 - f12, f13 + f12, f14 + f12, f15, f15, Path.Direction.CW);
        }

        @Override // com.honeyspace.transition.floating.IconShape
        public void drawShape(Canvas canvas, float f10, float f11, float f12, Paint paint) {
            k.m(canvas, "canvas");
            float f13 = f10 + f12;
            float f14 = f11 + f12;
            float f15 = f12 * this.radiusRatio;
            k.j(paint);
            canvas.drawRoundRect(f13 - f12, f14 - f12, f13 + f12, f14 + f12, f15, f15, paint);
        }

        @Override // com.honeyspace.transition.floating.IconShape.SimpleRectShape
        public float getStartRadius(Rect rect) {
            k.m(rect, "startRect");
            return (rect.width() / 2.0f) * this.radiusRatio;
        }
    }

    public static abstract class SimpleRectShape extends IconShape {
        @Override // com.honeyspace.transition.floating.IconShape
        public <T extends View & ClipPathView> Animator createRevealAnimator(T t10, final Rect rect, final Rect rect2, final float f10, boolean z2) {
            k.m(rect, "startRect");
            k.m(rect2, "endRect");
            final float startRadius = getStartRadius(rect);
            RoundedRectRevealOutlineProvider roundedRectRevealOutlineProvider = new RoundedRectRevealOutlineProvider(f10, rect, rect2, startRadius) { // from class: com.honeyspace.transition.floating.IconShape$SimpleRectShape$createRevealAnimator$1
                @Override // com.honeyspace.transition.anim.RoundedRectRevealOutlineProvider, com.honeyspace.transition.anim.RevealOutlineAnimation
                public boolean shouldRemoveElevationDuringAnimation() {
                    return true;
                }
            };
            k.j(t10);
            return RevealOutlineAnimation.createRevealAnimator$default(roundedRectRevealOutlineProvider, t10, z2, 0.0f, 4, null);
        }

        public abstract float getStartRadius(Rect rect);
    }

    public static final class Squircle extends PathShape {
        private final float radiusRatio;

        public Squircle(float f10) {
            this.radiusRatio = f10;
        }

        private final void addLeftCurve(float f10, float f11, float f12, float f13, Path path) {
            float f14 = f10 - f12;
            path.cubicTo(f10 - f13, f11 - f12, f14, f11 - f13, f14, f11);
        }

        private final void addRightCurve(float f10, float f11, float f12, float f13, Path path) {
            float f14 = f11 + f12;
            path.cubicTo(f10 - f12, f11 + f13, f10 - f13, f14, f10, f14);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void newUpdateListener$lambda$0(float f10, float f11, float f12, float f13, float f14, float f15, float f16, float f17, float f18, float f19, float f20, float f21, Path path, Squircle squircle, ValueAnimator valueAnimator) {
            k.m(path, "$outPath");
            k.m(squircle, "this$0");
            k.m(valueAnimator, "anim");
            Object animatedValue = valueAnimator.getAnimatedValue();
            k.k(animatedValue, "null cannot be cast to non-null type kotlin.Float");
            float fFloatValue = ((Float) animatedValue).floatValue();
            float f22 = 1 - fFloatValue;
            float f23 = (fFloatValue * f11) + (f22 * f10);
            float f24 = (fFloatValue * f13) + (f22 * f12);
            float f25 = (fFloatValue * f15) + (f22 * f14);
            float f26 = (fFloatValue * f17) + (f22 * f16);
            float f27 = (fFloatValue * f19) + (f22 * f18);
            float f28 = (fFloatValue * f21) + (f22 * f20);
            float f29 = f24 - f28;
            path.moveTo(f23, f29 - f25);
            path.rLineTo(-f27, 0.0f);
            float f30 = f23 - f27;
            squircle.addLeftCurve(f30, f29, f25, f26, path);
            path.rLineTo(0.0f, f28 + f28);
            float f31 = f24 + f28;
            squircle.addRightCurve(f30, f31, f25, f26, path);
            path.rLineTo(f27 + f27, 0.0f);
            float f32 = f23 + f27;
            float f33 = -f25;
            float f34 = -f26;
            squircle.addLeftCurve(f32, f31, f33, f34, path);
            path.rLineTo(0.0f, (-f28) - f28);
            squircle.addRightCurve(f32, f29, f33, f34, path);
            path.close();
        }

        @Override // com.honeyspace.transition.floating.IconShape
        public void addToPath(Path path, float f10, float f11, float f12) {
            k.m(path, "p");
            float f13 = f10 + f12;
            float f14 = f11 + f12;
            float f15 = f12 - (this.radiusRatio * f12);
            path.moveTo(f13, f14 - f12);
            addLeftCurve(f13, f14, f12, f15, path);
            addRightCurve(f13, f14, f12, f15, path);
            float f16 = -f12;
            float f17 = -f15;
            addLeftCurve(f13, f14, f16, f17, path);
            addRightCurve(f13, f14, f16, f17, path);
            path.close();
        }

        @Override // com.honeyspace.transition.floating.IconShape.PathShape
        public ValueAnimator.AnimatorUpdateListener newUpdateListener(Rect rect, Rect rect2, final float f10, final Path path) {
            k.m(rect, "startRect");
            k.m(rect2, "endRect");
            k.m(path, "outPath");
            final float fExactCenterX = rect.exactCenterX();
            final float fExactCenterY = rect.exactCenterY();
            final float fWidth = rect.width() / 2.0f;
            final float f11 = fWidth - (this.radiusRatio * fWidth);
            final float fExactCenterX2 = rect2.exactCenterX();
            final float fExactCenterY2 = rect2.exactCenterY();
            final float f12 = f10 * 0.55191505f;
            final float fWidth2 = (rect2.width() / 2.0f) - f10;
            final float fHeight = (rect2.height() / 2.0f) - f10;
            return new ValueAnimator.AnimatorUpdateListener() { // from class: com.honeyspace.transition.floating.c
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                    IconShape.Squircle.newUpdateListener$lambda$0(fExactCenterX, fExactCenterX2, fExactCenterY, fExactCenterY2, fWidth, f10, f11, f12, 0.0f, fWidth2, 0.0f, fHeight, path, this, valueAnimator);
                }
            };
        }
    }

    public static final class TearDrop extends PathShape {
        private final float radiusRatio;
        private final float[] tempRadii = new float[8];

        public TearDrop(float f10) {
            this.radiusRatio = f10;
        }

        private final float[] getRadiiArray(float f10, float f11) {
            float[] fArr = this.tempRadii;
            fArr[7] = f10;
            fArr[6] = f10;
            fArr[3] = f10;
            fArr[2] = f10;
            fArr[1] = f10;
            fArr[0] = f10;
            fArr[5] = f11;
            fArr[4] = f11;
            return fArr;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void newUpdateListener$lambda$0(FloatArrayEvaluator floatArrayEvaluator, float[] fArr, float[] fArr2, Path path, TearDrop tearDrop, ValueAnimator valueAnimator) {
            k.m(floatArrayEvaluator, "$evaluator");
            k.m(fArr, "$startValues");
            k.m(fArr2, "$endValues");
            k.m(path, "$outPath");
            k.m(tearDrop, "this$0");
            k.m(valueAnimator, "anim");
            Object animatedValue = valueAnimator.getAnimatedValue();
            k.k(animatedValue, "null cannot be cast to non-null type kotlin.Float");
            float[] fArrEvaluate = floatArrayEvaluator.evaluate(((Float) animatedValue).floatValue(), fArr, fArr2);
            path.addRoundRect(fArrEvaluate[0], fArrEvaluate[1], fArrEvaluate[2], fArrEvaluate[3], tearDrop.getRadiiArray(fArrEvaluate[4], fArrEvaluate[5]), Path.Direction.CW);
        }

        @Override // com.honeyspace.transition.floating.IconShape
        public void addToPath(Path path, float f10, float f11, float f12) {
            k.m(path, "p");
            float f13 = f10 + f12;
            float f14 = f11 + f12;
            path.addRoundRect(f13 - f12, f14 - f12, f13 + f12, f14 + f12, getRadiiArray(f12, this.radiusRatio * f12), Path.Direction.CW);
        }

        @Override // com.honeyspace.transition.floating.IconShape.PathShape
        public ValueAnimator.AnimatorUpdateListener newUpdateListener(Rect rect, Rect rect2, float f10, Path path) {
            k.m(rect, "startRect");
            k.m(rect2, "endRect");
            k.m(path, "outPath");
            float fWidth = rect.width() / 2.0f;
            return new b(new FloatArrayEvaluator(new float[6]), new float[]{rect.left, rect.top, rect.right, rect.bottom, fWidth, this.radiusRatio * fWidth}, new float[]{rect2.left, rect2.top, rect2.right, rect2.bottom, f10, f10}, path, this, 1);
        }
    }

    public abstract void addToPath(Path path, float f10, float f11, float f12);

    public abstract <T extends View & ClipPathView> Animator createRevealAnimator(T t10, Rect rect, Rect rect2, float f10, boolean z2);

    public abstract void drawShape(Canvas canvas, float f10, float f11, float f12, Paint paint);

    public boolean enableShapeDetection() {
        return false;
    }
}

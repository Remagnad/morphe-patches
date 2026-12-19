package com.android.systemui.animation;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.TimeInterpolator;
import android.animation.ValueAnimator;
import android.graphics.Canvas;
import android.graphics.Typeface;
import android.graphics.fonts.Font;
import android.text.Layout;
import dn.n;
import gi.k;
import kotlin.jvm.internal.f;
import um.a;
import um.e;

/* JADX INFO: loaded from: classes.dex */
public final class TextAnimator {
    private ValueAnimator animator;
    private final FontVariationUtils fontVariationUtils;
    private final a invalidateCallback;
    private TextInterpolator textInterpolator;
    private TypefaceVariantCache typefaceCache;

    public static abstract class PositionedGlyph {
        private int color;
        private int lineNo;
        private float textSize;

        /* JADX INFO: renamed from: x, reason: collision with root package name */
        private float f4845x;

        /* JADX INFO: renamed from: y, reason: collision with root package name */
        private float f4846y;

        private PositionedGlyph() {
        }

        public /* synthetic */ PositionedGlyph(f fVar) {
            this();
        }

        public final int getColor() {
            return this.color;
        }

        public abstract Font getFont();

        public abstract int getGlyphId();

        public abstract int getGlyphIndex();

        public final int getLineNo() {
            return this.lineNo;
        }

        public abstract int getRunLength();

        public abstract int getRunStart();

        public final float getTextSize() {
            return this.textSize;
        }

        public final float getX() {
            return this.f4845x;
        }

        public final float getY() {
            return this.f4846y;
        }

        public final void setColor(int i6) {
            this.color = i6;
        }

        public abstract void setFont(Font font);

        public abstract void setGlyphId(int i6);

        public abstract void setGlyphIndex(int i6);

        public final void setLineNo(int i6) {
            this.lineNo = i6;
        }

        public abstract void setRunLength(int i6);

        public abstract void setRunStart(int i6);

        public final void setTextSize(float f10) {
            this.textSize = f10;
        }

        public final void setX(float f10) {
            this.f4845x = f10;
        }

        public final void setY(float f10) {
            this.f4846y = f10;
        }
    }

    public TextAnimator(Layout layout, final Integer num, a aVar) {
        k.m(layout, "layout");
        k.m(aVar, "invalidateCallback");
        this.invalidateCallback = aVar;
        Typeface typeface = layout.getPaint().getTypeface();
        k.l(typeface, "layout.paint.typeface");
        this.typefaceCache = new TypefaceVariantCacheImpl(typeface);
        this.textInterpolator = new TextInterpolator(layout, getTypefaceCache(), num);
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(1.0f);
        valueAnimatorOfFloat.setDuration(300L);
        valueAnimatorOfFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.android.systemui.animation.TextAnimator$animator$1$1
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                TextInterpolator textInterpolator = this.this$0.getTextInterpolator();
                TextAnimator textAnimator = this.this$0;
                Object animatedValue = valueAnimator.getAnimatedValue();
                k.k(animatedValue, "null cannot be cast to non-null type kotlin.Float");
                textInterpolator.setProgress(textAnimator.calculateProgress(((Float) animatedValue).floatValue(), num));
                this.this$0.invalidateCallback.mo181invoke();
            }
        });
        valueAnimatorOfFloat.addListener(new AnimatorListenerAdapter() { // from class: com.android.systemui.animation.TextAnimator$animator$1$2
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationCancel(Animator animator) {
                this.this$0.getTextInterpolator().rebase();
            }

            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                this.this$0.getTextInterpolator().rebase();
            }
        });
        this.animator = valueAnimatorOfFloat;
        this.fontVariationUtils = new FontVariationUtils();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final float calculateProgress(float f10, Integer num) {
        return num != null ? tm.a.m0(f10 * num.intValue()) / num.intValue() : f10;
    }

    public final void draw(Canvas canvas) {
        k.m(canvas, "c");
        this.textInterpolator.draw(canvas);
    }

    public final ValueAnimator getAnimator() {
        return this.animator;
    }

    public final e getGlyphFilter() {
        return this.textInterpolator.getGlyphFilter();
    }

    public final TextInterpolator getTextInterpolator() {
        return this.textInterpolator;
    }

    public final TypefaceVariantCache getTypefaceCache() {
        return this.typefaceCache;
    }

    public final boolean isRunning() {
        return this.animator.isRunning();
    }

    public final void setAnimator(ValueAnimator valueAnimator) {
        k.m(valueAnimator, "<set-?>");
        this.animator = valueAnimator;
    }

    public final void setGlyphFilter(e eVar) {
        this.textInterpolator.setGlyphFilter(eVar);
    }

    public final void setTextInterpolator(TextInterpolator textInterpolator) {
        k.m(textInterpolator, "<set-?>");
        this.textInterpolator = textInterpolator;
    }

    public final void setTextStyle(String str, float f10, Integer num, float f11, boolean z2, long j10, TimeInterpolator timeInterpolator, long j11, final Runnable runnable) {
        if (z2) {
            this.animator.cancel();
            this.textInterpolator.rebase();
        }
        if (f10 >= 0.0f) {
            this.textInterpolator.getTargetPaint().setTextSize(f10);
        }
        if (!(str == null || n.s0(str))) {
            this.textInterpolator.getTargetPaint().setTypeface(getTypefaceCache().getTypefaceForVariant(str));
        }
        if (num != null) {
            this.textInterpolator.getTargetPaint().setColor(num.intValue());
        }
        if (f11 >= 0.0f) {
            this.textInterpolator.getTargetPaint().setStrokeWidth(f11);
        }
        this.textInterpolator.onTargetPaintModified();
        if (!z2) {
            this.textInterpolator.setProgress(1.0f);
            this.textInterpolator.rebase();
            this.invalidateCallback.mo181invoke();
            return;
        }
        this.animator.setStartDelay(j11);
        ValueAnimator valueAnimator = this.animator;
        if (j10 == -1) {
            j10 = 300;
        }
        valueAnimator.setDuration(j10);
        if (timeInterpolator != null) {
            this.animator.setInterpolator(timeInterpolator);
        }
        if (runnable != null) {
            this.animator.addListener(new AnimatorListenerAdapter() { // from class: com.android.systemui.animation.TextAnimator$setTextStyle$listener$1
                @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                public void onAnimationCancel(Animator animator) {
                    this.getAnimator().removeListener(this);
                }

                @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                public void onAnimationEnd(Animator animator) {
                    runnable.run();
                    this.getAnimator().removeListener(this);
                }
            });
        }
        this.animator.start();
    }

    public final void setTypefaceCache(TypefaceVariantCache typefaceVariantCache) {
        k.m(typefaceVariantCache, "value");
        this.typefaceCache = typefaceVariantCache;
        this.textInterpolator.setTypefaceCache(typefaceVariantCache);
    }

    public final void updateLayout(Layout layout) {
        k.m(layout, "layout");
        this.textInterpolator.setLayout(layout);
    }

    public /* synthetic */ TextAnimator(Layout layout, Integer num, a aVar, int i6, f fVar) {
        this(layout, (i6 & 2) != 0 ? null : num, aVar);
    }

    public final void setTextStyle(int i6, int i10, int i11, int i12, float f10, Integer num, float f11, boolean z2, long j10, TimeInterpolator timeInterpolator, long j11, Runnable runnable) {
        setTextStyle(this.fontVariationUtils.updateFontVariation(i6, i10, i11, i12), f10, num, f11, z2, j10, timeInterpolator, j11, runnable);
    }
}

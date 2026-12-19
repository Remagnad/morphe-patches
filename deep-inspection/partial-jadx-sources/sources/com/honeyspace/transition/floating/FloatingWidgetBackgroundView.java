package com.honeyspace.transition.floating;

import android.content.Context;
import android.graphics.Outline;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewOutlineProvider;
import android.widget.RemoteViews;
import com.honeyspace.sdk.transition.AnimatableWidgetView;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class FloatingWidgetBackgroundView extends View {
    private final DrawableProperties backgroundProperties;
    private final ColorDrawable fallbackDrawable;
    private float finalRadius;
    private final DrawableProperties foregroundProperties;
    private float initialOutlineRadius;
    private boolean isUsingFallback;
    private Drawable originalBackground;
    private Drawable originalForeground;
    private float outlineRadius;
    private View sourceView;

    public static final class DrawableProperties {
        private Drawable mDrawable;
        private float[] mOriginalRadii;
        private float mOriginalRadius;
        private final float[] mTmpRadii = new float[8];

        public final Drawable getMDrawable() {
            return this.mDrawable;
        }

        public final void init(Drawable drawable) {
            this.mDrawable = drawable;
            if (drawable instanceof GradientDrawable) {
                GradientDrawable gradientDrawable = (GradientDrawable) drawable;
                this.mOriginalRadius = gradientDrawable.getCornerRadius();
                this.mOriginalRadii = gradientDrawable.getCornerRadii();
            }
        }

        public final void setMDrawable(Drawable drawable) {
            this.mDrawable = drawable;
        }

        public final void updateDrawable(float f10, float f11) {
            Drawable drawable = this.mDrawable;
            if (drawable instanceof GradientDrawable) {
                k.k(drawable, "null cannot be cast to non-null type android.graphics.drawable.GradientDrawable");
                GradientDrawable gradientDrawable = (GradientDrawable) drawable;
                float[] fArr = this.mOriginalRadii;
                if (fArr == null) {
                    float f12 = this.mOriginalRadius;
                    gradientDrawable.setCornerRadius(((f10 - f12) * f11) + f12);
                    return;
                }
                for (float f13 : fArr) {
                }
                gradientDrawable.setCornerRadii(fArr);
            }
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public FloatingWidgetBackgroundView(Context context, AttributeSet attributeSet, int i6) {
        super(context, attributeSet, i6);
        k.m(context, "context");
        this.fallbackDrawable = new ColorDrawable();
        this.foregroundProperties = new DrawableProperties();
        this.backgroundProperties = new DrawableProperties();
        setOutlineProvider(new ViewOutlineProvider() { // from class: com.honeyspace.transition.floating.FloatingWidgetBackgroundView.1
            @Override // android.view.ViewOutlineProvider
            public void getOutline(View view, Outline outline) {
                k.m(view, "view");
                k.m(outline, "outline");
                outline.setRoundRect(0, 0, view.getWidth(), view.getHeight(), FloatingWidgetBackgroundView.this.outlineRadius);
            }
        });
        setClipToOutline(true);
    }

    private final float getMaxRadius(Drawable drawable) {
        Float fValueOf;
        float fFloatValue = 0.0f;
        if (!(drawable instanceof GradientDrawable)) {
            return 0.0f;
        }
        GradientDrawable gradientDrawable = (GradientDrawable) drawable;
        float cornerRadius = gradientDrawable.getCornerRadius();
        float[] cornerRadii = gradientDrawable.getCornerRadii();
        if (cornerRadii != null) {
            if (cornerRadii.length == 0) {
                fValueOf = null;
            } else {
                float fMax = cornerRadii[0];
                an.b it = new an.c(1, cornerRadii.length - 1).iterator();
                while (it.f538i) {
                    fMax = Math.max(fMax, cornerRadii[it.a()]);
                }
                fValueOf = Float.valueOf(fMax);
            }
            if (fValueOf != null) {
                fFloatValue = fValueOf.floatValue();
            }
        }
        return Float.max(cornerRadius, fFloatValue);
    }

    private final float getOutlineRadius(AnimatableWidgetView animatableWidgetView, View view) {
        if (animatableWidgetView.hasEnforcedCornerRadius()) {
            return animatableWidgetView.getEnforcedCornerRadius();
        }
        if (!(view.getOutlineProvider() instanceof RemoteViews.RemoteViewOutlineProvider) || !view.getClipToOutline()) {
            return 0.0f;
        }
        ViewOutlineProvider outlineProvider = view.getOutlineProvider();
        k.k(outlineProvider, "null cannot be cast to non-null type android.widget.RemoteViews.RemoteViewOutlineProvider");
        return ((RemoteViews.RemoteViewOutlineProvider) outlineProvider).getRadius();
    }

    private final boolean isSupportedDrawable(Drawable drawable) {
        return (drawable instanceof ColorDrawable) || ((drawable instanceof GradientDrawable) && ((GradientDrawable) drawable).getShape() == 0);
    }

    private final boolean isUninitialized() {
        return this.sourceView == null;
    }

    public final void finish() {
        View view;
        View view2;
        if (isUninitialized()) {
            return;
        }
        Drawable drawable = this.originalForeground;
        if (drawable != null && (view2 = this.sourceView) != null) {
            view2.setForeground(drawable);
        }
        Drawable drawable2 = this.originalBackground;
        if (drawable2 == null || (view = this.sourceView) == null) {
            return;
        }
        view.setBackground(drawable2);
    }

    public final float getMaximumRadius() {
        if (isUninitialized()) {
            return 0.0f;
        }
        return Float.max(this.initialOutlineRadius, Float.max(getMaxRadius(this.originalForeground), getMaxRadius(this.originalBackground)));
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void init(View view, View view2, float f10, int i6) {
        Drawable.ConstantState constantState;
        Drawable drawableNewDrawable;
        Drawable.ConstantState constantState2;
        Drawable drawableNewDrawable2;
        Drawable.ConstantState constantState3;
        Drawable drawableNewDrawable3;
        Drawable.ConstantState constantState4;
        Drawable drawableNewDrawable4;
        k.m(view, "widgetView");
        k.m(view2, "backgroundView");
        this.finalRadius = f10;
        this.sourceView = view2;
        this.initialOutlineRadius = getOutlineRadius((AnimatableWidgetView) view, view2);
        this.isUsingFallback = false;
        Drawable drawableMutate = null;
        if (isSupportedDrawable(view2.getForeground())) {
            Drawable foreground = view2.getForeground();
            this.originalForeground = foreground;
            this.foregroundProperties.init((foreground == null || (constantState4 = foreground.getConstantState()) == null || (drawableNewDrawable4 = constantState4.newDrawable()) == null) ? null : drawableNewDrawable4.mutate());
            setForeground(this.foregroundProperties.getMDrawable());
            Drawable drawable = this.originalForeground;
            Drawable drawableMutate2 = (drawable == null || (constantState3 = drawable.getConstantState()) == null || (drawableNewDrawable3 = constantState3.newDrawable()) == null) ? null : drawableNewDrawable3.mutate();
            if (drawableMutate2 != null) {
                drawableMutate2.setAlpha(0);
            }
            View view3 = this.sourceView;
            if (view3 != null) {
                view3.setForeground(drawableMutate2);
            }
        }
        if (!isSupportedDrawable(view2.getBackground())) {
            if (this.originalForeground == null) {
                this.fallbackDrawable.setColor(i6);
                setBackground(this.fallbackDrawable);
                this.isUsingFallback = true;
                return;
            }
            return;
        }
        Drawable background = view2.getBackground();
        this.originalBackground = background;
        this.backgroundProperties.init((background == null || (constantState2 = background.getConstantState()) == null || (drawableNewDrawable2 = constantState2.newDrawable()) == null) ? null : drawableNewDrawable2.mutate());
        setBackground(this.backgroundProperties.getMDrawable());
        Drawable drawable2 = this.originalBackground;
        if (drawable2 != null && (constantState = drawable2.getConstantState()) != null && (drawableNewDrawable = constantState.newDrawable()) != null) {
            drawableMutate = drawableNewDrawable.mutate();
        }
        if (drawableMutate != null) {
            drawableMutate.setAlpha(0);
        }
        View view4 = this.sourceView;
        if (view4 == null) {
            return;
        }
        view4.setBackground(drawableMutate);
    }

    public final void recycle() {
        this.sourceView = null;
        this.originalForeground = null;
        this.originalBackground = null;
        this.outlineRadius = 0.0f;
        this.finalRadius = 0.0f;
        setForeground(null);
        setBackground(null);
    }

    public final void update(float f10, float f11) {
        if (isUninitialized()) {
            return;
        }
        float f12 = this.initialOutlineRadius;
        float f13 = this.finalRadius;
        this.outlineRadius = com.honeyspace.ui.common.parser.a.c(f13, f12, f10, f12);
        this.foregroundProperties.updateDrawable(f13, f10);
        this.backgroundProperties.updateDrawable(this.finalRadius, f10);
        if (!this.isUsingFallback) {
            f11 = 1.0f;
        }
        setAlpha(f11);
    }
}

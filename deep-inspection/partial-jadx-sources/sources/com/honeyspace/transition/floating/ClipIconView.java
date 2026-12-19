package com.honeyspace.transition.floating;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Outline;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.AdaptiveIconDrawable;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewOutlineProvider;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.transition.R;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.transition.utils.TransitionUtils;
import gi.k;
import kotlin.jvm.internal.f;
import mm.d;

/* JADX INFO: loaded from: classes.dex */
public class ClipIconView extends View implements ClipPathView {
    private static final int COLOR_THEME_ENABLED = 1;
    public static final Companion Companion = new Companion(null);
    private static final int EXTRACT_COLOR_MIN_DISTANCE = 1;
    private static final float ICON_BACKGROUND_COLOR_EXTRACT_RATIO = 0.05f;
    private static final float ICON_SIZE_FACTOR_AMBIENT2 = 0.020833334f;
    private static final int LIMIT_SHADOW_SIZE = 1000;
    private static final float OFFSET_RATIO_FOR_ICON_POSITION_ON_SHADOW = 0.020000001f;
    private static final Paint PAINT_FOR_NIGHT_LAYER;
    private static final float SCALE_FOR_ICON_POSITION_ON_SHADOW = 0.96000004f;
    private Drawable adaptiveBackground;
    private Drawable adaptiveForeground;
    private final int blurSizeOutline;
    private Path clipPath;
    private FloatingIconView.ScreenProfile dp;
    private final Rect endRevealRect;
    private boolean fakeAdaptiveAnimAllowed;
    private final Rect finalDrawableBounds;
    private final d globalSettingDataSource$delegate;
    private boolean isAdaptiveAnim;
    private boolean isNightMode;
    private final boolean isRtl;
    private boolean isShadowApplied;
    private boolean needNightLayer;
    private float offsetXForIconPosition;
    private float offsetYForIconPosition;
    private final Rect outline;
    private ValueAnimator revealAnimator;
    private final Rect sTmpRect;
    private final Rect startRevealRect;
    private float taskCornerRadius;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    static {
        Paint paint = new Paint(1);
        paint.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.SRC_ATOP));
        paint.setColor(Color.parseColor("#19000000"));
        PAINT_FOR_NIGHT_LAYER = paint;
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public ClipIconView(Context context) {
        this(context, null, 0, 6, null);
        k.m(context, "context");
    }

    private final int getCommonOuterColor(Bitmap bitmap, int i6, int i10) {
        int iMax = Math.max(1, (int) (i6 * ICON_BACKGROUND_COLOR_EXTRACT_RATIO));
        int i11 = i10 / 2;
        int argb = bitmap.getColor(iMax, i11).toArgb();
        int argb2 = bitmap.getColor(i6 - iMax, i11).toArgb();
        int argb3 = bitmap.getColor(i6 / 2, i10 - iMax).toArgb();
        return (argb == argb2 || argb == argb3) ? argb : argb3;
    }

    private final GlobalSettingsDataSource getGlobalSettingDataSource() {
        return (GlobalSettingsDataSource) this.globalSettingDataSource$delegate.getValue();
    }

    private final boolean isShadowApplied(Drawable drawable) {
        if (drawable == null) {
            return false;
        }
        int intrinsicHeight = drawable.getIntrinsicHeight();
        return 1 <= intrinsicHeight && intrinsicHeight < 1001;
    }

    private final boolean isValidBitmap(Bitmap bitmap) {
        return bitmap != null && bitmap.getWidth() > 0 && bitmap.getHeight() > 0;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x002a  */
    private final void makeFakeAdaptiveIconDrawable(Drawable drawable) {
        ColorDrawable colorDrawable;
        if (drawable instanceof BitmapDrawable) {
            Bitmap bitmap = ((BitmapDrawable) drawable).getBitmap();
            if (isValidBitmap(bitmap)) {
                k.j(bitmap);
                Bitmap bitmapAsShared = bitmap.asShared();
                colorDrawable = new ColorDrawable(getCommonOuterColor(bitmapAsShared, bitmapAsShared.getWidth(), bitmapAsShared.getHeight()));
            } else {
                colorDrawable = null;
            }
        } else {
            colorDrawable = null;
        }
        if (colorDrawable == null) {
            colorDrawable = new ColorDrawable(0);
        }
        this.adaptiveBackground = colorDrawable;
        if (drawable == null) {
            drawable = new ColorDrawable(0);
        }
        this.adaptiveForeground = drawable;
    }

    private final void setBackgroundDrawableBounds(float f10, boolean z2) {
        this.sTmpRect.set(this.finalDrawableBounds);
        TransitionUtils.Companion.scaleRectAboutCenter(this.sTmpRect, f10);
        if (z2) {
            Rect rect = this.sTmpRect;
            rect.offsetTo((int) (this.finalDrawableBounds.left * f10), rect.top);
        } else {
            Rect rect2 = this.sTmpRect;
            rect2.offsetTo(rect2.left, (int) (this.finalDrawableBounds.top * f10));
        }
        Drawable drawable = this.adaptiveBackground;
        if (drawable == null) {
            return;
        }
        drawable.setBounds(this.sTmpRect);
    }

    private final void setupCanvasForIconPositionOnShadow(Canvas canvas) {
        canvas.translate(this.offsetXForIconPosition, this.offsetYForIconPosition);
        canvas.scale(SCALE_FOR_ICON_POSITION_ON_SHADOW, SCALE_FOR_ICON_POSITION_ON_SHADOW);
    }

    @Override // android.view.View
    public void draw(Canvas canvas) {
        k.m(canvas, "canvas");
        int iSave = canvas.save();
        Path path = this.clipPath;
        if (path != null) {
            canvas.clipPath(path);
        }
        if (this.isShadowApplied) {
            setupCanvasForIconPositionOnShadow(canvas);
        }
        super.draw(canvas);
        Drawable drawable = this.adaptiveBackground;
        if (drawable != null) {
            drawable.draw(canvas);
        }
        Drawable drawable2 = this.adaptiveForeground;
        if (drawable2 != null) {
            drawable2.draw(canvas);
        }
        if (this.needNightLayer) {
            canvas.drawPaint(PAINT_FOR_NIGHT_LAYER);
        }
        canvas.restoreToCount(iSave);
    }

    public final void endReveal() {
        ValueAnimator valueAnimator = this.revealAnimator;
        if (valueAnimator != null) {
            valueAnimator.end();
        }
    }

    public final void init(FloatingIconView.ScreenProfile screenProfile) {
        k.m(screenProfile, "dp");
        this.dp = screenProfile;
    }

    public final void recycle() {
        setBackground(null);
        this.isAdaptiveAnim = false;
        this.adaptiveForeground = null;
        this.adaptiveBackground = null;
        this.clipPath = null;
        this.finalDrawableBounds.setEmpty();
        ValueAnimator valueAnimator = this.revealAnimator;
        if (valueAnimator != null) {
            valueAnimator.cancel();
        }
        this.revealAnimator = null;
        this.taskCornerRadius = 0.0f;
        this.outline.setEmpty();
        this.isShadowApplied = false;
        this.offsetXForIconPosition = 0.0f;
        this.offsetYForIconPosition = 0.0f;
    }

    @Override // com.honeyspace.transition.floating.ClipPathView
    public void setClipPath(Path path) {
        this.clipPath = path;
        invalidate();
    }

    public final void setIcon(Drawable drawable, int i6, ViewGroup.MarginLayoutParams marginLayoutParams, boolean z2, boolean z3, boolean z9, boolean z10) {
        int width;
        Integer num;
        k.m(marginLayoutParams, "lp");
        boolean z11 = (getResources().getConfiguration().uiMode & 48) == 32;
        this.isNightMode = z11;
        this.isAdaptiveAnim = z3;
        this.needNightLayer = z11 && z3 && ((num = (Integer) getGlobalSettingDataSource().get(GlobalSettingKeys.INSTANCE.getCOLOR_THEME_APP_ICON()).getValue()) == null || num.intValue() != 1);
        this.fakeAdaptiveAnimAllowed = z9;
        if (z3 || z9) {
            if (z3) {
                k.k(drawable, "null cannot be cast to non-null type android.graphics.drawable.AdaptiveIconDrawable");
                AdaptiveIconDrawable adaptiveIconDrawable = (AdaptiveIconDrawable) drawable;
                Drawable background = adaptiveIconDrawable.getBackground();
                if (background == null) {
                    background = new ColorDrawable(0);
                }
                this.adaptiveBackground = background;
                Drawable foreground = adaptiveIconDrawable.getForeground();
                if (foreground == null) {
                    foreground = new ColorDrawable(0);
                }
                this.adaptiveForeground = foreground;
            } else {
                makeFakeAdaptiveIconDrawable(drawable);
            }
            int i10 = marginLayoutParams.height;
            int i11 = marginLayoutParams.width;
            this.isShadowApplied = isShadowApplied(drawable);
            float f10 = i11;
            this.offsetXForIconPosition = f10 * OFFSET_RATIO_FOR_ICON_POSITION_ON_SHADOW;
            float f11 = i10;
            this.offsetYForIconPosition = OFFSET_RATIO_FOR_ICON_POSITION_ON_SHADOW * f11;
            this.finalDrawableBounds.set(0, 0, i11, i10);
            int i12 = i6 - (z10 ? this.blurSizeOutline / 2 : 0);
            this.finalDrawableBounds.inset(i12, i12);
            Drawable drawable2 = this.adaptiveForeground;
            if (drawable2 != null) {
                drawable2.setBounds(this.finalDrawableBounds);
            }
            Drawable drawable3 = this.adaptiveBackground;
            if (drawable3 != null) {
                drawable3.setBounds(this.finalDrawableBounds);
            }
            this.startRevealRect.set(0, 0, i11, i10);
            TransitionUtils.Companion.scaleRectAboutCenter(this.startRevealRect, IconShape.Companion.getNormalizationScale());
            FloatingIconView.ScreenProfile screenProfile = this.dp;
            if (screenProfile == null) {
                k.Z("dp");
                throw null;
            }
            if (screenProfile.isLandscape()) {
                int i13 = marginLayoutParams.width;
                float f12 = marginLayoutParams.height;
                FloatingIconView.ScreenProfile screenProfile2 = this.dp;
                if (screenProfile2 == null) {
                    k.Z("dp");
                    throw null;
                }
                marginLayoutParams.width = Math.max(i13, (int) (screenProfile2.getAspectRatio() * f12));
            } else {
                int i14 = marginLayoutParams.height;
                float f13 = marginLayoutParams.width;
                FloatingIconView.ScreenProfile screenProfile3 = this.dp;
                if (screenProfile3 == null) {
                    k.Z("dp");
                    throw null;
                }
                marginLayoutParams.height = Math.max(i14, (int) (screenProfile3.getAspectRatio() * f13));
            }
            if (this.isRtl) {
                FloatingIconView.ScreenProfile screenProfile4 = this.dp;
                if (screenProfile4 == null) {
                    k.Z("dp");
                    throw null;
                }
                width = (screenProfile4.getWidth() - marginLayoutParams.getMarginStart()) - marginLayoutParams.width;
            } else {
                width = marginLayoutParams.leftMargin;
            }
            int i15 = marginLayoutParams.topMargin;
            layout(width, i15, marginLayoutParams.width + width, marginLayoutParams.height + i15);
            float fMax = Math.max(marginLayoutParams.height / f11, marginLayoutParams.width / f10);
            if (z2) {
                this.outline.set(0, 0, i11, i10);
                fMax = 1.0f;
            } else {
                this.outline.set(0, 0, marginLayoutParams.width, marginLayoutParams.height);
            }
            FloatingIconView.ScreenProfile screenProfile5 = this.dp;
            if (screenProfile5 == null) {
                k.Z("dp");
                throw null;
            }
            setBackgroundDrawableBounds(fMax, screenProfile5.isLandscape());
            this.endRevealRect.set(0, 0, marginLayoutParams.width, marginLayoutParams.height);
            setOutlineProvider(new ViewOutlineProvider() { // from class: com.honeyspace.transition.floating.ClipIconView.setIcon.1
                @Override // android.view.ViewOutlineProvider
                public void getOutline(View view, Outline outline) {
                    k.m(view, "view");
                    k.m(outline, "outline");
                    outline.setRoundRect(ClipIconView.this.outline, ClipIconView.this.taskCornerRadius);
                }
            });
        } else {
            setBackground(drawable);
        }
        setClipToOutline(true);
        invalidate();
        invalidateOutline();
    }

    public final void update(RectF rectF, float f10, float f11, float f12, boolean z2, View view) {
        float f13;
        int marginStart;
        k.m(rectF, "rect");
        k.m(view, "container");
        ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
        k.k(layoutParams, "null cannot be cast to non-null type android.view.ViewGroup.MarginLayoutParams");
        ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) layoutParams;
        if (this.isRtl) {
            f13 = rectF.left;
            FloatingIconView.ScreenProfile screenProfile = this.dp;
            if (screenProfile == null) {
                k.Z("dp");
                throw null;
            }
            marginStart = (screenProfile.getWidth() - marginLayoutParams.getMarginStart()) - marginLayoutParams.width;
        } else {
            f13 = rectF.left;
            marginStart = marginLayoutParams.getMarginStart();
        }
        float f14 = f13 - marginStart;
        float f15 = rectF.top - marginLayoutParams.topMargin;
        view.setTranslationX(f14);
        view.setTranslationY(f15);
        float fMin = Math.min(marginLayoutParams.width, marginLayoutParams.height);
        float fMax = Math.max(1.0f, Math.min(rectF.width() / fMin, rectF.height() / fMin));
        if (Float.isNaN(fMax) || Float.isInfinite(fMax)) {
            return;
        }
        update$transition_release(rectF, f10, f11, f12, z2, fMax, fMin);
        view.setPivotX(0.0f);
        view.setPivotY(0.0f);
        view.setScaleX(fMax);
        view.setScaleY(fMax);
        view.invalidate();
    }

    public final void update$transition_release(RectF rectF, float f10, float f11, float f12, boolean z2, float f13, float f14) {
        k.m(rectF, "rect");
        float f15 = z2 ? 10.0f : 1.0f;
        TransitionUtils.Companion companion = TransitionUtils.Companion;
        float fBoundToRange = companion.boundToRange(companion.mapToRange(Math.max(f11, f10), f11, 1.0f, 0.0f, f15, AppTransitionParams.TransitionParams.Companion.getLINEAR()), 0.0f, 1.0f);
        FloatingIconView.ScreenProfile screenProfile = this.dp;
        if (screenProfile == null) {
            k.Z("dp");
            throw null;
        }
        if (screenProfile.isLandscape()) {
            this.outline.right = (int) (rectF.width() / f13);
        } else {
            this.outline.bottom = (int) (rectF.height() / f13);
        }
        this.taskCornerRadius = f12 / f13;
        if (this.isAdaptiveAnim || this.fakeAdaptiveAnimAllowed) {
            if (!z2 && f10 >= f11) {
                if (this.revealAnimator == null) {
                    Animator animatorCreateRevealAnimator = IconShape.Companion.getShape().createRevealAnimator(this, this.startRevealRect, this.outline, this.taskCornerRadius, true);
                    k.k(animatorCreateRevealAnimator, "null cannot be cast to non-null type android.animation.ValueAnimator");
                    ValueAnimator valueAnimator = (ValueAnimator) animatorCreateRevealAnimator;
                    this.revealAnimator = valueAnimator;
                    valueAnimator.addListener(new AnimatorListenerAdapter() { // from class: com.honeyspace.transition.floating.ClipIconView$update$1$1
                        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                        public void onAnimationEnd(Animator animator) {
                            k.m(animator, "animation");
                            this.this$0.revealAnimator = null;
                        }
                    });
                    valueAnimator.start();
                    valueAnimator.pause();
                }
                ValueAnimator valueAnimator2 = this.revealAnimator;
                if (valueAnimator2 != null) {
                    valueAnimator2.setCurrentFraction(fBoundToRange);
                }
            }
            FloatingIconView.ScreenProfile screenProfile2 = this.dp;
            if (screenProfile2 == null) {
                k.Z("dp");
                throw null;
            }
            float fWidth = (screenProfile2.isLandscape() ? this.outline.width() : this.outline.height()) / f14;
            if (this.isAdaptiveAnim || z2) {
                FloatingIconView.ScreenProfile screenProfile3 = this.dp;
                if (screenProfile3 == null) {
                    k.Z("dp");
                    throw null;
                }
                setBackgroundDrawableBounds(fWidth, screenProfile3.isLandscape());
            }
            this.sTmpRect.set(this.finalDrawableBounds);
            this.sTmpRect.offset(0, 0);
            Drawable drawable = this.adaptiveForeground;
            if (drawable != null) {
                drawable.setBounds(this.sTmpRect);
            }
        }
        invalidate();
        invalidateOutline();
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public ClipIconView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0, 4, null);
        k.m(context, "context");
    }

    public /* synthetic */ ClipIconView(Context context, AttributeSet attributeSet, int i6, int i10, f fVar) {
        this(context, (i10 & 2) != 0 ? null : attributeSet, (i10 & 4) != 0 ? 0 : i6);
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ClipIconView(Context context, AttributeSet attributeSet, int i6) {
        super(context, attributeSet, i6);
        k.m(context, "context");
        this.globalSettingDataSource$delegate = k.G(new ClipIconView$globalSettingDataSource$2(context));
        this.isRtl = getResources().getConfiguration().getLayoutDirection() == 1;
        this.blurSizeOutline = getResources().getDimensionPixelSize(R.dimen.blur_size_medium_outline);
        this.startRevealRect = new Rect();
        this.endRevealRect = new Rect();
        this.outline = new Rect();
        this.finalDrawableBounds = new Rect();
        this.sTmpRect = new Rect();
    }
}

package com.honeyspace.ui.common.iconview;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.animation.ValueAnimator;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.Point;
import android.graphics.PointF;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.icu.number.NumberFormatter;
import android.os.Bundle;
import android.support.v4.media.e;
import android.text.SpannableString;
import android.text.TextPaint;
import android.text.TextUtils;
import android.text.style.ForegroundColorSpan;
import android.text.style.TextAppearanceSpan;
import android.util.AttributeSet;
import android.util.DisplayMetrics;
import android.util.Property;
import android.util.TypedValue;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityNodeInfo;
import android.view.animation.DecelerateInterpolator;
import androidx.appcompat.widget.AppCompatTextView;
import com.android.systemui.shared.launcher.ViewCompat;
import com.honeyspace.common.Rune;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.IconBaseInfo;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.UserHandleWrapper;
import com.honeyspace.sdk.source.BadgeType;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.OpenThemeDataSource;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.IconState;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.sdk.source.entity.MultiSelectMode;
import com.honeyspace.sdk.source.entity.ThemeItem;
import com.honeyspace.sdk.transition.AnimatableIconView;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.BounceAnimation;
import com.honeyspace.ui.common.CellLayout;
import com.honeyspace.ui.common.R;
import com.honeyspace.ui.common.accessibility.HoneyAccessibilityDelegate;
import com.honeyspace.ui.common.drag.DragOutlineGenerator;
import com.honeyspace.ui.common.drag.OutlineBitmapProvider;
import com.honeyspace.ui.common.taskScene.TaskSceneExtensionKt;
import com.honeyspace.ui.common.universalswitch.UniversalSwitchEvent;
import com.honeyspace.ui.common.universalswitch.UniversalSwitchInfo;
import com.honeyspace.ui.common.universalswitch.UniversalSwitchOperable;
import com.honeyspace.ui.common.util.BitmapUtils;
import com.samsung.android.sdk.cover.ScoverState;
import dagger.hilt.android.internal.ThreadUtil;
import gi.k;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.StringTokenizer;
import kotlin.jvm.internal.f;
import mm.n;
import q0.i;
import q0.p;
import x0.h;

/* JADX INFO: loaded from: classes2.dex */
public class IconView extends AppCompatTextView implements AnimatableIconView, LogTag, OutlineBitmapProvider, BounceAnimation, UniversalSwitchOperable {
    private static final float ADJUST_DRAWABLE_PADDING_RATIO = 0.15f;
    private static final float ADJUST_OFFSET = 0.137f;
    public static final long APPEARANCE_ANIMATION_DURATION_MS = 450;
    private static final String APP_TIMER_PREFIX = "\uf896";
    private static final float BADGE_MINIMUM_PADDING = 2.0f;
    private static final float BADGE_SHADOW = 1.0f;
    private static final int BOLD_FONT_WEIGHT = 600;
    private static final long BOUNCE_ANIMATION_DURATION_MS = 300;
    private static final int BOUNCE_ANIMATION_TRANSLATION_LANDSCAPE_PX = 7;
    private static final int BOUNCE_ANIMATION_TRANSLATION_PORTRAIT_PX = 15;
    private static final long CHECK_BOX_ANIMATION_DURATION_MS = 300;
    private static final float CHECK_BOX_VISIBLE_THRESHOLD = 0.7f;
    public static final float CIRCLE_RADIUS_PERCENTAGE = 0.3f;
    public static final float CIRCLE_RADIUS_PERCENTAGE_LAND = 0.4f;
    private static final float CIRCLE_X_OFFSET = 0.8f;
    private static final float CIRCLE_Y_OFFSET = 0.2f;
    public static final Companion Companion = new Companion(null);
    private static final float DEFAULT_LETTER_SPACING_RATIO = 0.0f;
    public static final float DRAW_BG_BOUNDS_FACTOR = 0.92f;
    public static final long FOLDER_CREATE_DURATION_MS = 350;
    private static final float FOUR_DIGIT_ROUND_RECT_X_OFFSET = 0.2435f;
    private static final float GRAY_ICON_ALPHA = 0.7f;
    private static final long MAKE_FOLDER_BACKGROUND_ANIMATION_DURATION_MS = 100;
    public static final float MAKE_FOLDER_BACKGROUND_NORMAL_RATIO = 1.0f;
    private static final float MAKE_FOLDER_BACKGROUND_SCALE_RATIO = 1.1f;
    private static final float MAXIMUM_ICON_RATIO = 0.9f;
    private static final float MAX_HEIGHT_ABOVE_ICON = 0.094f;
    private static final int MAX_HIGHLIGHT_SEARCH_TEXT_LIMIT = 200;
    private static final int MAX_NOTIFICATION_COUNT = 999;
    private static final float MAX_WIDTH_BEYOND_ICON = 0.156f;
    private static final float MINIMUM_PADDING_FOR_ICON_BOUNDS_RATIO = 0.05f;
    private static final int MINUS_BUTTON_TOUCH_EXTENSION_PIXEL = 10;
    private static final float MINUS_BUTTON_X_OFFSET = 4.0f;
    private static final float REDUCE_LETTER_SPACING_FIRST_LEVEL_RATIO = -0.4f;
    private static final float REDUCE_LETTER_SPACING_SECOND_LEVEL_RATIO = -0.7f;
    private static final float ROUND_RECT_RADIUS = 100.0f;
    private static final int SINGLE_DIGIT_MAX_NUMBER = 9;
    private static final float TASKBAR_BADGE_FONT_SIZE = 0.31f;
    private static final float TASKBAR_BADGE_HEIGHT = 0.44f;
    private static final float TASKBAR_BOTH_SIDE_PADDING = 0.06f;
    private static final float TASKBAR_SINGLE_TEXT_WIDTH = 0.2f;
    private static final long TEXT_ALPHA_ANIMATION_DURATION_MS = 100;
    private static final float TEXT_LETTER_SPACING_LOWER_BOUND = 0.95f;
    private static final float TEXT_LETTER_SPACING_ORIGINAL_SIZE = 1.0f;
    private static final float TEXT_LETTER_SPACING_UPPER_BOUND = 1.05f;
    private static final int THREE_DIGIT_MIN_NUMBER = 100;
    private static final float THREE_DIGIT_ROUND_RECT_X_OFFSET = 0.3215f;
    private static final float TOUCH_AREA_BOTTOM_OFFSET = 0.1f;
    private static final float TOUCH_AREA_HORIZONTAL_OFFSET = 0.3f;
    private static final float TOUCH_AREA_VERTICAL_OFFSET = 0.3f;
    private static final float TWO_DIGIT_ROUND_RECT_X_OFFSET = 0.3745f;
    private static final String UNIVERSAL_SWITCH_SERVICE_NAME = "com.samsung.accessibility.universalswitch.UniversalSwitchService";
    private static final int X_COEFFICIENT = -1;
    private static final int Y_COEFFICIENT = 1;
    private static final ValueAnimator bounceAnimator;
    private static Drawable sdCardDrawable;
    private int badgeBackgroundColor;
    private int badgeCount;
    private int badgeShadowColor;
    private int badgeTextColor;
    private BadgeType badgeType;
    private final BounceAnimatorListener bounceAnimatorListener;
    private final mm.d buttonBgDrawable$delegate;
    private final mm.d buttonIconDrawable$delegate;
    private final DrawableProperty checkBoxBackground;
    private final DrawableProperty checkBoxBorder;
    private final mm.d checkBoxSelected$delegate;
    private int containerItemId;
    private CharSequence contrastWord;
    private final mm.d darkMode$delegate;
    private DrawableProperty folderBackground;
    private boolean forceHideBadge;
    private final mm.d globalSettingDataSource$delegate;
    private Drawable icon;
    private IconState iconState;
    private IconStyle iconStyle;
    private h iconSupplier;
    private boolean isChecked;
    private boolean isDirtyContrast;
    private boolean isDockedTaskbarChild;
    private boolean isPromised;
    private boolean isRestored;
    private boolean isRunningCueVisible;
    private boolean isTaskbarIcon;
    private boolean isTransparentDrawable;
    private int itemId;
    private String label;
    private Locale locale;
    private final mm.d minusButton$delegate;
    private RectF minusButtonBounds;
    private um.a minusButtonCallback;
    private final mm.d minusButtonXOffset$delegate;
    private boolean moveToOther;
    private MultiSelectMode multiSelectMode;
    private um.a onTouchDownCallback;
    private final mm.d openThemeDataSource$delegate;
    private final Paint painter;
    private final int runningCueHeight;
    private final int runningCueTopMargin;
    private final int runningCueTopMarginHint;
    private final int runningCueWidth;
    private final Property<DrawableProperty, Float> scaleAnimator;
    private boolean showMinusButton;
    private final String tag;
    private final Paint textPainter;
    private boolean touchMinusButton;
    private UniversalSwitchInfo universalSwitchInfo;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final float getAdjustedTextSize(Context context, int i6, IconStyle iconStyle) {
            float iconTextSizeRatio;
            float maxLine;
            if (iconStyle.getHideLabel()) {
                iconTextSizeRatio = 0.0f;
            } else {
                iconTextSizeRatio = IconBaseInfo.INSTANCE.getIconTextSizeRatio() * TypedValue.applyDimension(1, iconStyle.getTextSize(), context.getResources().getDisplayMetrics());
            }
            Companion companion = IconView.Companion;
            float textMetricsHeight = companion.getTextMetricsHeight(iconTextSizeRatio);
            if (iconStyle.getOrientation() == 1) {
                maxLine = textMetricsHeight;
            } else {
                Rect paddingForIcon = companion.getPaddingForIcon(context, i6, iconStyle, iconTextSizeRatio);
                maxLine = (iconStyle.getMaxLine() * textMetricsHeight) + iconStyle.getDrawablePadding() + iconStyle.getIconSize() + paddingForIcon.top + paddingForIcon.bottom;
            }
            float dimensionPixelSize = iconStyle.getHideLabel() ? 0.0f : context.getResources().getDimensionPixelSize(R.dimen.min_icon_text_size);
            float f10 = i6;
            if (maxLine > f10) {
                iconTextSizeRatio *= (textMetricsHeight - ((maxLine - f10) / iconStyle.getMaxLine())) / textMetricsHeight;
            }
            return dimensionPixelSize < iconTextSizeRatio ? iconTextSizeRatio : dimensionPixelSize;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final float getTextMetricsHeight(float f10) {
            Paint paint = new Paint();
            paint.setTextSize(f10);
            return (float) Math.ceil((paint.getFontMetrics().bottom - paint.getFontMetrics().top) + paint.getFontMetrics().leading);
        }

        public final Point getIconCenterPosition(Context context, int i6, int i10, IconStyle iconStyle) {
            k.m(context, "context");
            k.m(iconStyle, "iconStyle");
            Rect paddingForIcon = getPaddingForIcon(context, i10, iconStyle, getAdjustedTextSize(context, i10, iconStyle));
            if (iconStyle.getOrientation() == 1) {
                return new Point((iconStyle.getIconSize() / 2) + paddingForIcon.left, i10 / 2);
            }
            return new Point(i6 / 2, (iconStyle.getIconSize() / 2) + paddingForIcon.top);
        }

        public final Rect getPaddingForIcon(Context context, int i6, IconStyle iconStyle, float f10) {
            int maxLine;
            k.m(context, "context");
            k.m(iconStyle, "iconStyle");
            int iconSize = iconStyle.getHideLabel() ? 0 : (int) (iconStyle.getIconSize() * IconView.MINIMUM_PADDING_FOR_ICON_BOUNDS_RATIO);
            if (iconStyle.getHideLabel()) {
                maxLine = iconStyle.getIconSize();
            } else {
                maxLine = (iconStyle.getMaxLine() * ((int) getTextMetricsHeight(f10))) + iconStyle.getDrawablePadding() + iconStyle.getIconSize();
            }
            Point iconPadding = iconStyle.getIconPadding();
            int i10 = iconPadding.x;
            int i11 = iconPadding.y;
            Rect rect = new Rect(i10, i11, i10, i11);
            if (iconStyle.getOrientation() == 1) {
                return new Rect(rect.left + iconSize, rect.top, rect.right, rect.bottom);
            }
            int i12 = rect.left;
            int i13 = rect.top;
            int i14 = (int) ((i6 - maxLine) / IconView.BADGE_MINIMUM_PADDING);
            if (i13 < i14) {
                i13 = i14;
            }
            return new Rect(i12, i13, rect.right, rect.bottom);
        }
    }

    public /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[IconState.values().length];
            try {
                iArr[IconState.APP_TIMER_ENABLED.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[IconState.APP_TIMER_SUSPENDED.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            $EnumSwitchMapping$0 = iArr;
        }
    }

    static {
        ValueAnimator valueAnimator = new ValueAnimator();
        valueAnimator.setFloatValues(0.0f, 1.0f);
        valueAnimator.setRepeatMode(2);
        valueAnimator.setRepeatCount(-1);
        valueAnimator.setDuration(300L);
        bounceAnimator = valueAnimator;
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Multi-variable type inference failed */
    public IconView(Context context) {
        this(context, null, 2, 0 == true ? 1 : 0);
        k.m(context, "context");
    }

    private final boolean adjustForInvalidIconSize() {
        if (!this.iconStyle.getAdjustIconSize()) {
            return false;
        }
        if (getHorizontalStyle()) {
            if (needToAdjustForHorizontal(this.iconStyle)) {
                setIconStyle(getAdjustedIconStyle(this.iconStyle));
                return true;
            }
        } else if (needToAdjustForVertical(this.iconStyle)) {
            setIconStyle(getAdjustedIconStyle(this.iconStyle));
            return true;
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void bounceAnimationCallback(final boolean z2) {
        Context context = getContext();
        k.l(context, "context");
        if (isUniversalSwitchEnabled(context)) {
            return;
        }
        ValueAnimator valueAnimator = new ValueAnimator();
        float[] fArr = {1.0f, 0.0f};
        if (z2) {
            // fill-array-data instruction
            fArr[0] = 0.0f;
            fArr[1] = 1.0f;
            valueAnimator.setFloatValues(fArr);
        } else {
            valueAnimator.setFloatValues(fArr);
        }
        valueAnimator.setDuration(100L);
        valueAnimator.addUpdateListener(new c(this, 0));
        valueAnimator.addListener(new AnimatorListenerAdapter() { // from class: com.honeyspace.ui.common.iconview.IconView$bounceAnimationCallback$1$2
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                k.m(animator, "animation");
                float f10 = z2 ? 1.0f : 0.0f;
                IconView iconView = this;
                iconView.setTextColor(iconView.getColorAlphaBound(iconView.getIconStyle().getTextColor(), tm.a.m0(Color.alpha(this.getIconStyle().getTextColor()) * f10)));
                IconView iconView2 = this;
                iconView2.setShadowLayer(iconView2.getShadowRadius() * f10, this.getShadowDx(), this.getShadowDy(), this.getShadowColor());
            }
        });
        valueAnimator.start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void bounceAnimationCallback$lambda$36$lambda$35(IconView iconView, ValueAnimator valueAnimator) {
        k.m(iconView, "this$0");
        Object animatedValue = valueAnimator.getAnimatedValue();
        k.k(animatedValue, "null cannot be cast to non-null type kotlin.Float");
        iconView.setTextColor(iconView.getColorAlphaBound(iconView.iconStyle.getTextColor(), tm.a.m0(Color.alpha(iconView.iconStyle.getTextColor()) * ((Float) animatedValue).floatValue())));
    }

    private final int countDigit(int i6) {
        if (i6 > MAX_NOTIFICATION_COUNT) {
            return 4;
        }
        if (i6 >= 100) {
            return 3;
        }
        return i6 > 9 ? 2 : 1;
    }

    private final AnimatorSet createScaleAndAlphaAnim(float f10, float f11, float f12, float f13, final um.a aVar) {
        AnimatorSet animatorSet = new AnimatorSet();
        animatorSet.playTogether(ObjectAnimator.ofFloat(this, (Property<IconView, Float>) View.SCALE_X, f10, f11), ObjectAnimator.ofFloat(this, (Property<IconView, Float>) View.SCALE_Y, f10, f11), ObjectAnimator.ofFloat(this, (Property<IconView, Float>) View.ALPHA, f12, f13));
        animatorSet.setDuration(this.isDockedTaskbarChild ? 0L : 450L);
        setPivotX(getWidth() / BADGE_MINIMUM_PADDING);
        setPivotY(getHeight() / BADGE_MINIMUM_PADDING);
        animatorSet.addListener(new Animator.AnimatorListener() { // from class: com.honeyspace.ui.common.iconview.IconView$createScaleAndAlphaAnim$lambda$38$$inlined$doOnEnd$1
            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationCancel(Animator animator) {
                k.m(animator, "animator");
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                k.m(animator, "animator");
                LogTagBuildersKt.info(this.this$0, "createScaleAndAlphaAnim end");
                um.a aVar2 = aVar;
                if (aVar2 != null) {
                    aVar2.mo181invoke();
                }
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationRepeat(Animator animator) {
                k.m(animator, "animator");
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationStart(Animator animator) {
                k.m(animator, "animator");
            }
        });
        return animatorSet;
    }

    private final void drawBadge(Canvas canvas) {
        if (this.badgeCount <= 0 || this.badgeType == BadgeType.NONE || this.iconStyle.getHideBadge() || this.iconState.isGrayOrDimState() || isRunningBounceAnimation() || this.forceHideBadge) {
            return;
        }
        if (this.badgeType != BadgeType.NUMBER) {
            drawBadgeWithDot(canvas);
        } else if (this.isDockedTaskbarChild || this.isTaskbarIcon) {
            drawBadgeForTaskbar(canvas);
        } else {
            drawBadgeWithNumber(canvas);
        }
    }

    private final void drawBadgeForTaskbar(Canvas canvas) {
        Rect rect;
        Rect rect2 = new Rect();
        this.textPainter.setTextSize(this.iconStyle.getIconSize() * TASKBAR_BADGE_FONT_SIZE);
        this.textPainter.getTextBounds(String.valueOf(this.badgeCount), 0, String.valueOf(this.badgeCount).length(), rect2);
        Point iconCenterPosition = getIconCenterPosition();
        if (this.isDockedTaskbarChild) {
            Companion companion = Companion;
            Context context = getContext();
            k.l(context, "context");
            int height = getHeight();
            IconStyle iconStyle = this.iconStyle;
            Context context2 = getContext();
            k.l(context2, "context");
            rect = companion.getPaddingForIcon(context, height, iconStyle, companion.getAdjustedTextSize(context2, getHeight(), this.iconStyle));
        } else {
            rect = new Rect();
        }
        Drawable drawableLoadDrawable = !getOpenThemeDataSource().isDefaultTheme() ? getOpenThemeDataSource().loadDrawable(ThemeItem.COUNTER_BUBBLE) : null;
        int i6 = this.badgeCount;
        if (i6 <= 9) {
            int dimensionPixelSize = getResources().getDimensionPixelSize(R.dimen.badge_top_gap_taskbar);
            int dimensionPixelSize2 = getResources().getDimensionPixelSize(R.dimen.badge_one_digit_side_gap_taskbar);
            float iconSize = (this.iconStyle.getIconSize() * TASKBAR_BADGE_HEIGHT) / BADGE_MINIMUM_PADDING;
            float f10 = 1.0f + iconSize;
            float iconSize2 = ((this.iconStyle.getIconSize() / BADGE_MINIMUM_PADDING) + dimensionPixelSize2) - f10;
            int i10 = iconCenterPosition.x;
            float f11 = i10 - f10;
            if (iconSize2 > f11) {
                iconSize2 = f11;
            }
            float f12 = i10;
            if (getRtlMode()) {
                iconSize2 = -iconSize2;
            }
            float f13 = f12 + iconSize2;
            float iconSize3 = (((iconCenterPosition.y + f10) - (this.iconStyle.getIconSize() / BADGE_MINIMUM_PADDING)) - dimensionPixelSize) + rect.top;
            if (iconSize3 >= f10) {
                f10 = iconSize3;
            }
            if (canvas != null) {
                canvas.translate(f13, f10);
            }
            if (drawableLoadDrawable != null) {
                int i11 = (int) iconSize;
                int i12 = -i11;
                drawableLoadDrawable.setBounds(i12, i12, i11, i11);
                if (canvas != null) {
                    drawableLoadDrawable.draw(canvas);
                }
            } else if (canvas != null) {
                canvas.drawCircle(0.0f, 0.0f, iconSize, this.painter);
            }
        } else {
            boolean z2 = i6 < 100;
            int dimensionPixelSize3 = getResources().getDimensionPixelSize(R.dimen.badge_top_gap_taskbar);
            int dimensionPixelSize4 = z2 ? getResources().getDimensionPixelSize(R.dimen.badge_two_digit_side_gap_taskbar) : getResources().getDimensionPixelSize(R.dimen.badge_three_digit_side_gap_taskbar);
            float taskbarBadgeWidth = getTaskbarBadgeWidth();
            float iconSize4 = this.iconStyle.getIconSize() * TASKBAR_BADGE_HEIGHT;
            float f14 = taskbarBadgeWidth / BADGE_MINIMUM_PADDING;
            float f15 = f14 + 1.0f;
            float f16 = iconSize4 / BADGE_MINIMUM_PADDING;
            float f17 = 1.0f + f16;
            float iconSize5 = z2 ? ((this.iconStyle.getIconSize() / BADGE_MINIMUM_PADDING) + dimensionPixelSize4) - f15 : ((this.iconStyle.getIconSize() / BADGE_MINIMUM_PADDING) - dimensionPixelSize4) + f15;
            int i13 = iconCenterPosition.x;
            float f18 = i13 - f15;
            if (iconSize5 > f18) {
                iconSize5 = f18;
            }
            float f19 = i13;
            if (getRtlMode()) {
                iconSize5 = -iconSize5;
            }
            float f20 = f19 + iconSize5;
            float iconSize6 = (((iconCenterPosition.y + f17) - (this.iconStyle.getIconSize() / BADGE_MINIMUM_PADDING)) - dimensionPixelSize3) + rect.top;
            if (iconSize6 >= f17) {
                f17 = iconSize6;
            }
            if (canvas != null) {
                canvas.translate(f20, f17);
            }
            if (drawableLoadDrawable != null) {
                drawableLoadDrawable.setBounds((int) ((-taskbarBadgeWidth) / BADGE_MINIMUM_PADDING), (int) ((-iconSize4) / BADGE_MINIMUM_PADDING), (int) f14, (int) f16);
                if (canvas != null) {
                    drawableLoadDrawable.draw(canvas);
                }
            } else if (canvas != null) {
                canvas.drawRoundRect((-taskbarBadgeWidth) / BADGE_MINIMUM_PADDING, (-iconSize4) / BADGE_MINIMUM_PADDING, f14, f16, ROUND_RECT_RADIUS, ROUND_RECT_RADIUS, this.painter);
            }
        }
        int i14 = this.badgeCount;
        if (i14 > MAX_NOTIFICATION_COUNT) {
            i14 = MAX_NOTIFICATION_COUNT;
        }
        String arabicDigits = isNeedArabicDigits() ? toArabicDigits(i14) : String.valueOf(i14);
        if (this.badgeCount > MAX_NOTIFICATION_COUNT) {
            arabicDigits = com.honeyspace.ui.common.parser.a.j(arabicDigits, "+");
        }
        this.textPainter.setTypeface(Typeface.create(getTypeface(), 600, false));
        if (canvas != null) {
            canvas.drawText(arabicDigits, (-this.textPainter.measureText(arabicDigits)) / BADGE_MINIMUM_PADDING, (rect2.height() / BADGE_MINIMUM_PADDING) - rect2.bottom, this.textPainter);
        }
    }

    private final void drawBadgeWithDot(Canvas canvas) {
        float fraction = getContext().getResources().getFraction(R.fraction.dot_radius_percentage, this.iconStyle.getIconSize(), 1);
        Point iconCenterPosition = getIconCenterPosition();
        float iconSize = this.iconStyle.getIconSize() / BADGE_MINIMUM_PADDING;
        float f10 = fraction / BADGE_MINIMUM_PADDING;
        float f11 = iconSize - f10;
        Drawable drawableLoadDrawable = !getOpenThemeDataSource().isDefaultTheme() ? getOpenThemeDataSource().loadDrawable(ThemeItem.COUNTER_BUBBLE) : null;
        if (canvas != null) {
            canvas.translate(iconCenterPosition.x + (getRtlMode() ? -f11 : f11), iconCenterPosition.y - f11);
        }
        if (drawableLoadDrawable == null) {
            if (canvas != null) {
                canvas.drawCircle(0.0f, 0.0f, f10, this.painter);
            }
        } else {
            int i6 = (int) ((-fraction) / BADGE_MINIMUM_PADDING);
            int i10 = (int) f10;
            drawableLoadDrawable.setBounds(i6, i6, i10, i10);
            if (canvas != null) {
                drawableLoadDrawable.draw(canvas);
            }
        }
    }

    private final void drawBadgeWithNumber(Canvas canvas) {
        Rect rect = new Rect();
        this.textPainter.setTextSize(getResources().getDimensionPixelSize((getContext().getResources().getConfiguration().densityDpi / 160) * 48 < this.iconStyle.getIconSize() ? R.dimen.badge_number_text_size : R.dimen.badge_number_text_small_size));
        this.textPainter.getTextBounds(String.valueOf(this.badgeCount), 0, String.valueOf(this.badgeCount).length(), rect);
        Point iconCenterPosition = getIconCenterPosition();
        Drawable drawableLoadDrawable = !getOpenThemeDataSource().isDefaultTheme() ? getOpenThemeDataSource().loadDrawable(ThemeItem.COUNTER_BUBBLE) : null;
        if (this.badgeCount < 10) {
            float badgeDiameter = getBadgeDiameter() / BADGE_MINIMUM_PADDING;
            float iconSize = (this.iconStyle.getIconSize() / BADGE_MINIMUM_PADDING) * getOffsetRatio(0.8f, -1);
            float iconSize2 = (this.iconStyle.getIconSize() / BADGE_MINIMUM_PADDING) * getOffsetRatio(0.2f, 1);
            if (canvas != null) {
                float f10 = iconCenterPosition.x;
                if (getRtlMode()) {
                    iconSize = -iconSize;
                }
                canvas.translate(f10 + iconSize, (iconCenterPosition.y - (this.iconStyle.getIconSize() / BADGE_MINIMUM_PADDING)) + iconSize2);
            }
            if (drawableLoadDrawable != null) {
                int i6 = (int) badgeDiameter;
                int i10 = -i6;
                drawableLoadDrawable.setBounds(i10, i10, i6, i6);
                if (canvas != null) {
                    drawableLoadDrawable.draw(canvas);
                }
            } else if (canvas != null) {
                canvas.drawCircle(0.0f, 0.0f, badgeDiameter, this.painter);
            }
        } else {
            float badgeDefaultPadding = (2 * getBadgeDefaultPadding()) + getWidthForRoundRect$default(this, 0, 1, null);
            float fraction = getContext().getResources().getFraction(R.fraction.badge_round_rect_percentage, this.iconStyle.getIconSize(), 1);
            float iconSize3 = this.iconStyle.getIconSize() * getOffsetRatio(getOffsetForRoundRect$default(this, 0, 1, null), -1);
            float iconSize4 = (this.iconStyle.getIconSize() / BADGE_MINIMUM_PADDING) * getOffsetRatio(0.2f, 1);
            if (canvas != null) {
                float f11 = iconCenterPosition.x;
                if (getRtlMode()) {
                    iconSize3 = -iconSize3;
                }
                canvas.translate(f11 + iconSize3, (iconCenterPosition.y - (this.iconStyle.getIconSize() / BADGE_MINIMUM_PADDING)) + iconSize4);
            }
            if (drawableLoadDrawable != null) {
                drawableLoadDrawable.setBounds((int) ((-badgeDefaultPadding) / BADGE_MINIMUM_PADDING), (int) ((-fraction) / BADGE_MINIMUM_PADDING), (int) (badgeDefaultPadding / BADGE_MINIMUM_PADDING), (int) (fraction / BADGE_MINIMUM_PADDING));
                if (canvas != null) {
                    drawableLoadDrawable.draw(canvas);
                }
            } else if (canvas != null) {
                canvas.drawRoundRect((-badgeDefaultPadding) / BADGE_MINIMUM_PADDING, (-fraction) / BADGE_MINIMUM_PADDING, badgeDefaultPadding / BADGE_MINIMUM_PADDING, fraction / BADGE_MINIMUM_PADDING, ROUND_RECT_RADIUS, ROUND_RECT_RADIUS, this.painter);
            }
        }
        int i11 = this.badgeCount;
        if (i11 > MAX_NOTIFICATION_COUNT) {
            i11 = MAX_NOTIFICATION_COUNT;
        }
        String arabicDigits = isNeedArabicDigits() ? toArabicDigits(i11) : String.valueOf(i11);
        if (this.badgeCount > MAX_NOTIFICATION_COUNT) {
            arabicDigits = com.honeyspace.ui.common.parser.a.j(arabicDigits, "+");
        }
        this.textPainter.setTypeface(Typeface.create(getTypeface(), 600, false));
        if (canvas != null) {
            canvas.drawText(arabicDigits, (-this.textPainter.measureText(arabicDigits)) / BADGE_MINIMUM_PADDING, (rect.height() / BADGE_MINIMUM_PADDING) - rect.bottom, this.textPainter);
        }
    }

    private final void drawCheckBox(Canvas canvas) {
        DrawableProperty checkBoxSelected;
        if (canvas != null) {
            if (this.multiSelectMode.getVisibility() || isRunningCheckboxAnimation()) {
                canvas.save();
                Point iconCenterPosition = getIconCenterPosition();
                float iconSize = (this.iconStyle.getIconSize() / BADGE_MINIMUM_PADDING) * getOffsetRatio(0.8f, -1);
                float iconSize2 = (this.iconStyle.getIconSize() / BADGE_MINIMUM_PADDING) * getOffsetRatio(0.2f, 1);
                float f10 = iconCenterPosition.x;
                if (getRtlMode()) {
                    iconSize = -iconSize;
                }
                canvas.translate((f10 - iconSize) - (getBadgeDiameter() / BADGE_MINIMUM_PADDING), ((iconCenterPosition.y - (this.iconStyle.getIconSize() / BADGE_MINIMUM_PADDING)) + iconSize2) - (getBadgeDiameter() / BADGE_MINIMUM_PADDING));
                int scale = (int) (this.checkBoxBackground.getScale() * getBadgeDiameter());
                Drawable drawable = this.checkBoxBackground.getDrawable();
                if (drawable != null) {
                    drawable.setBounds((getBadgeDiameter() - scale) / 2, (getBadgeDiameter() - scale) / 2, (getBadgeDiameter() + scale) / 2, (getBadgeDiameter() + scale) / 2);
                }
                Drawable drawable2 = this.checkBoxBackground.getDrawable();
                if (drawable2 != null) {
                    drawable2.draw(canvas);
                }
                if (getCheckBoxSelected().getScale() > 0.7f) {
                    checkBoxSelected = getCheckBoxSelected();
                } else {
                    checkBoxSelected = getOpenThemeDataSource().isDefaultTheme() ? this.checkBoxBorder : null;
                }
                if (checkBoxSelected != null) {
                    canvas.scale(checkBoxSelected.getScale(), checkBoxSelected.getScale(), getBadgeDiameter() / BADGE_MINIMUM_PADDING, getBadgeDiameter() / BADGE_MINIMUM_PADDING);
                    Drawable drawable3 = checkBoxSelected.getDrawable();
                    if (drawable3 != null) {
                        drawable3.setBounds(0, 0, getBadgeDiameter(), getBadgeDiameter());
                    }
                    Drawable drawable4 = checkBoxSelected.getDrawable();
                    if (drawable4 != null) {
                        drawable4.draw(canvas);
                    }
                }
                canvas.restore();
            }
        }
    }

    private final void drawContrast() {
        CharSequence text = getText();
        if (text != null) {
            SpannableString spannableString = new SpannableString(text);
            Object[] spans = spannableString.getSpans(0, spannableString.length(), ForegroundColorSpan.class);
            k.l(spans, "getSpans(0, length, Fore…undColorSpan::class.java)");
            for (ForegroundColorSpan foregroundColorSpan : (ForegroundColorSpan[]) spans) {
                spannableString.removeSpan(foregroundColorSpan);
            }
            updateSearchKeywordColorSpan(spannableString);
        }
        this.isDirtyContrast = false;
    }

    private final void drawFolderBackground(Canvas canvas) {
        float width;
        float height;
        int i6;
        if (canvas == null || this.folderBackground.getDrawable() == null || this.folderBackground.getScale() <= 1.0f) {
            return;
        }
        canvas.save();
        float scale = ((this.folderBackground.getScale() - 1.0f) * this.iconStyle.getIconSize()) / BADGE_MINIMUM_PADDING;
        if (getHorizontalStyle()) {
            width = getPaddingForStartPosition().left - scale;
        } else {
            width = (getWidth() / BADGE_MINIMUM_PADDING) - ((this.folderBackground.getScale() * this.iconStyle.getIconSize()) / BADGE_MINIMUM_PADDING);
        }
        if (getHorizontalStyle()) {
            height = (getHeight() / BADGE_MINIMUM_PADDING) - ((this.folderBackground.getScale() * this.iconStyle.getIconSize()) / BADGE_MINIMUM_PADDING);
        } else {
            height = getPaddingForStartPosition().top - scale;
        }
        canvas.translate(width, height);
        if (isGestureHintEnabledAndDockedTaskbar()) {
            Companion companion = Companion;
            Context context = getContext();
            k.l(context, "context");
            i6 = companion.getPaddingForIcon(context, getHeight(), this.iconStyle, getTextSize()).top;
        } else {
            i6 = 0;
        }
        Drawable drawable = this.folderBackground.getDrawable();
        k.j(drawable);
        drawable.setBounds(0, i6, (int) (this.folderBackground.getScale() * this.iconStyle.getIconSize()), ((int) (this.folderBackground.getScale() * this.iconStyle.getIconSize())) + i6);
        Drawable drawable2 = this.folderBackground.getDrawable();
        k.j(drawable2);
        drawable2.draw(canvas);
        canvas.restore();
    }

    private final void drawMinusButton(Canvas canvas) {
        if (canvas == null || !this.showMinusButton) {
            return;
        }
        canvas.save();
        Point iconCenterPosition = getIconCenterPosition();
        float badgeDiameter = iconCenterPosition.x - (getRtlMode() ? ((-(this.iconStyle.getIconSize() / BADGE_MINIMUM_PADDING)) + getBadgeDiameter()) - getMinusButtonXOffset() : (this.iconStyle.getIconSize() / BADGE_MINIMUM_PADDING) + getMinusButtonXOffset());
        float iconSize = iconCenterPosition.y - (this.iconStyle.getIconSize() / BADGE_MINIMUM_PADDING);
        canvas.translate(badgeDiameter, (float) Math.rint(iconSize));
        float f10 = 10;
        this.minusButtonBounds = new RectF(badgeDiameter - f10, iconSize - f10, badgeDiameter + getBadgeDiameter() + f10, iconSize + getBadgeDiameter() + f10);
        Drawable drawable = getMinusButton().getDrawable();
        if (drawable != null) {
            drawable.setBounds(0, 0, getBadgeDiameter(), getBadgeDiameter());
        }
        Drawable drawable2 = getMinusButton().getDrawable();
        if (drawable2 != null) {
            drawable2.draw(canvas);
        }
        canvas.restore();
    }

    private final void drawRunningCue(Canvas canvas) {
        if (canvas == null || !this.isRunningCueVisible) {
            return;
        }
        canvas.save();
        Point iconCenterPosition = getIconCenterPosition();
        int i6 = iconCenterPosition.x;
        int i10 = this.runningCueWidth;
        int i11 = i6 - (i10 / 2);
        int i12 = (i10 / 2) + i6;
        int iIconSize = isGestureHintEnabledAndDockedTaskbar() ? this.runningCueTopMarginHint : (int) (((iconCenterPosition.y - (iconSize() / BADGE_MINIMUM_PADDING)) - this.runningCueTopMargin) - this.runningCueHeight);
        Drawable drawable = getContext().getDrawable(R.drawable.running_que);
        if (drawable != null) {
            drawable.setBounds(i11, iIconSize, i12, this.runningCueHeight + iIconSize);
        }
        if (drawable != null) {
            drawable.draw(canvas);
        }
        canvas.restore();
    }

    private final void drawTitleBackground(Canvas canvas) {
        Drawable drawableLoadDrawable;
        if (canvas == null || !this.iconStyle.getApplyThemeLabel() || this.iconStyle.getHideLabel()) {
            return;
        }
        String str = this.label;
        if ((str == null || str.length() == 0) || getOpenThemeDataSource().isDefaultTheme() || (drawableLoadDrawable = getOpenThemeDataSource().loadDrawable(ThemeItem.TITLE_BACKGROUND)) == null) {
            return;
        }
        Point iconCenterPosition = getIconCenterPosition();
        int dimensionPixelSize = getResources().getDimensionPixelSize(R.dimen.icon_theme_title_background_extra_padding);
        int labelLength = (int) getLabelLength();
        Rect paddingForStartPosition = getPaddingForStartPosition();
        int textMetricsHeight = (int) Companion.getTextMetricsHeight(getTextSize());
        Rect rect = getHorizontalStyle() ? new Rect((this.iconStyle.getDrawablePadding() + ((this.iconStyle.getIconSize() / 2) + iconCenterPosition.x)) - dimensionPixelSize, (getHeight() - textMetricsHeight) / 2, this.iconStyle.getDrawablePadding() + (this.iconStyle.getIconSize() / 2) + iconCenterPosition.x + labelLength + dimensionPixelSize, (getHeight() + textMetricsHeight) / 2) : new Rect(((getWidth() - labelLength) / 2) - dimensionPixelSize, this.iconStyle.getDrawablePadding() + (this.iconStyle.getIconSize() / 2) + iconCenterPosition.y, ((getWidth() + labelLength) / 2) + dimensionPixelSize, this.iconStyle.getDrawablePadding() + (this.iconStyle.getIconSize() / 2) + iconCenterPosition.y + textMetricsHeight);
        int i6 = rect.left;
        int i10 = paddingForStartPosition.left;
        if (i6 < i10) {
            i6 = i10;
        }
        int i11 = rect.top;
        int i12 = rect.right;
        int width = getWidth() - paddingForStartPosition.right;
        if (i12 > width) {
            i12 = width;
        }
        drawableLoadDrawable.setBounds(new Rect(i6, i11, i12, rect.bottom));
        drawableLoadDrawable.draw(canvas);
    }

    private final float getBadgeDefaultPadding() {
        return TypedValue.applyDimension(1, BADGE_MINIMUM_PADDING, getContext().getResources().getDisplayMetrics());
    }

    private final int getBadgeDiameter() {
        return (int) getContext().getResources().getFraction(R.fraction.badge_circle_percentage, this.iconStyle.getIconSize(), 1);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Drawable getButtonBgDrawable() {
        return (Drawable) this.buttonBgDrawable$delegate.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Drawable getButtonIconDrawable() {
        return (Drawable) this.buttonIconDrawable$delegate.getValue();
    }

    private final DrawableProperty getCheckBoxSelected() {
        return (DrawableProperty) this.checkBoxSelected$delegate.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final int getColorAlphaBound(int i6, int i10) {
        return (16777215 & i6) | (Math.max(Math.min(i10, ScoverState.TYPE_NFC_SMART_COVER), 0) << 24);
    }

    private final int getContrastWordColor() {
        return getOpenThemeDataSource().loadColor(ThemeItem.EXTERNAL_APPS_INPUT_PRIMARY_COLOR);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean getDarkMode() {
        return ((Boolean) this.darkMode$delegate.getValue()).booleanValue();
    }

    private final Integer getGestureEnable() {
        return (Integer) getGlobalSettingDataSource().get(GlobalSettingKeys.INSTANCE.getNAVIGATION_BAR_GESTURE_WHILE_HIDDEN()).getValue();
    }

    private final Integer getGestureHint() {
        return (Integer) getGlobalSettingDataSource().get(GlobalSettingKeys.INSTANCE.getNAVIGATION_BAR_GESTURE_HINT()).getValue();
    }

    private final GlobalSettingsDataSource getGlobalSettingDataSource() {
        return (GlobalSettingsDataSource) this.globalSettingDataSource$delegate.getValue();
    }

    private final Point getIconCenterPosition() {
        Companion companion = Companion;
        Context context = getContext();
        k.l(context, "context");
        return companion.getIconCenterPosition(context, getWidth(), getHeight(), this.iconStyle);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void getIconDropAnim$lambda$30$lambda$29(IconView iconView, ArrayList arrayList, int i6, float f10, ValueAnimator valueAnimator, Point point, float f11, float f12, ValueAnimator valueAnimator2) {
        k.m(iconView, "this$0");
        k.m(arrayList, "$infoList");
        k.m(point, "$targetPosition");
        Drawable drawable = iconView.icon;
        if (drawable != null) {
            float f13 = i6;
            int iM0 = tm.a.m0(f13 - (valueAnimator.getAnimatedFraction() * (f13 - f10)));
            int iM1 = tm.a.m0(valueAnimator.getAnimatedFraction() * point.x);
            int iM2 = tm.a.m0(valueAnimator.getAnimatedFraction() * point.y);
            drawable.setBounds(iM1, iM2, iM1 + iM0, iM0 + iM2);
        }
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            mm.k kVar = (mm.k) it.next();
            iconView.updateDropAnim((View) kVar.f17976e, valueAnimator.getAnimatedFraction(), f11, f12, (Point) kVar.f17978i);
        }
    }

    private final int getIconSize() {
        if (this.iconStyle.getHideLabel()) {
            return this.iconStyle.getIconSize();
        }
        return (this.iconStyle.getMaxLine() * ((int) Companion.getTextMetricsHeight(getTextSize()))) + this.iconStyle.getDrawablePadding() + this.iconStyle.getIconSize();
    }

    private final float getMaximumLabelLength(float f10) {
        int width;
        int i6;
        if (getHorizontalStyle()) {
            width = (getWidth() - this.iconStyle.getIconSize()) - this.iconStyle.getDrawablePadding();
            i6 = this.iconStyle.getIconPadding().x;
        } else {
            width = getWidth();
            i6 = this.iconStyle.getIconPadding().x;
        }
        return (width - (i6 * 2)) * f10;
    }

    private final DrawableProperty getMinusButton() {
        return (DrawableProperty) this.minusButton$delegate.getValue();
    }

    private final float getMinusButtonXOffset() {
        return ((Number) this.minusButtonXOffset$delegate.getValue()).floatValue();
    }

    private final Integer getNeedDarkNavigationBar() {
        return (Integer) getGlobalSettingDataSource().get(GlobalSettingKeys.INSTANCE.getNEED_DARK_NAVIGATIONBAR()).getValue();
    }

    private final float getOffsetForRoundRect(int i6) {
        if (i6 > MAX_NOTIFICATION_COUNT) {
            return FOUR_DIGIT_ROUND_RECT_X_OFFSET;
        }
        return i6 < 100 ? TWO_DIGIT_ROUND_RECT_X_OFFSET : THREE_DIGIT_ROUND_RECT_X_OFFSET;
    }

    public static /* synthetic */ float getOffsetForRoundRect$default(IconView iconView, int i6, int i10, Object obj) {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: getOffsetForRoundRect");
        }
        if ((i10 & 1) != 0) {
            i6 = iconView.badgeCount;
        }
        return iconView.getOffsetForRoundRect(i6);
    }

    private final float getOffsetRatio(float f10, int i6) {
        return isCutoffCondition() ? f10 + (i6 * ADJUST_OFFSET) : f10;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final OpenThemeDataSource getOpenThemeDataSource() {
        return (OpenThemeDataSource) this.openThemeDataSource$delegate.getValue();
    }

    private final Rect getPaddingForStartPosition(float f10, int i6) {
        Companion companion = Companion;
        Context context = getContext();
        k.l(context, "context");
        return companion.getPaddingForIcon(context, i6, this.iconStyle, f10);
    }

    public static /* synthetic */ Rect getPaddingForStartPosition$default(IconView iconView, float f10, int i6, int i10, Object obj) {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: getPaddingForStartPosition");
        }
        if ((i10 & 2) != 0) {
            i6 = iconView.getHeight();
        }
        return iconView.getPaddingForStartPosition(f10, i6);
    }

    public static /* synthetic */ AnimatorSet getRemoveAnimation$default(IconView iconView, um.a aVar, int i6, Object obj) {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: getRemoveAnimation");
        }
        if ((i6 & 1) != 0) {
            aVar = null;
        }
        return iconView.getRemoveAnimation(aVar);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Drawable getResourceDrawable(int i6) {
        return k9.c.E(getContext(), i6);
    }

    private final boolean getSearcleEnabled() {
        Integer num;
        return Rune.Companion.getSUPPORT_SEARCLE() && ((num = (Integer) getGlobalSettingDataSource().get(GlobalSettingKeys.INSTANCE.getTOUCH_AND_HOLD_TO_SEARCH()).getValue()) == null || num.intValue() != 0);
    }

    private final float getTaskbarBadgeWidth() {
        return (this.iconStyle.getIconSize() * 2 * TASKBAR_BOTH_SIDE_PADDING) + (this.iconStyle.getIconSize() * countDigit(this.badgeCount) * 0.2f);
    }

    private final int getTopPadding(int i6) {
        if (!getSearcleEnabled()) {
            return i6 * 2;
        }
        int height = (getHeight() - getIconSize()) - this.runningCueHeight;
        if (i6 < height) {
            i6 = height;
        }
        return i6 / 2;
    }

    private final float getWidthForRoundRect(int i6) {
        int i10;
        if (i6 > MAX_NOTIFICATION_COUNT) {
            i10 = R.fraction.four_digits_width_percentage;
        } else {
            i10 = i6 < 100 ? R.fraction.two_digits_width_percentage : R.fraction.three_digits_width_percentage;
        }
        return getContext().getResources().getFraction(i10, this.iconStyle.getIconSize(), 1);
    }

    public static /* synthetic */ float getWidthForRoundRect$default(IconView iconView, int i6, int i10, Object obj) {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: getWidthForRoundRect");
        }
        if ((i10 & 1) != 0) {
            i6 = iconView.badgeCount;
        }
        return iconView.getWidthForRoundRect(i6);
    }

    private final boolean hasLongLabel(float f10) {
        return getLabelLength() > getMaximumLabelLength(f10);
    }

    private final void initTextAlignment() {
        int i6;
        if (getHorizontalStyle()) {
            i6 = getRtlMode() ? 6 : 5;
        } else {
            i6 = 4;
        }
        setTextAlignment(i6);
    }

    private final n initUniversalSwitchInfo(AccessibilityNodeInfo accessibilityNodeInfo) {
        UniversalSwitchInfo universalSwitchInfo = getUniversalSwitchInfo();
        if (universalSwitchInfo == null) {
            return null;
        }
        Bundle extras = accessibilityNodeInfo.getExtras();
        extras.putString(UniversalSwitchEvent.KEY_TYPE, universalSwitchInfo.getItemType());
        ComponentName componentName = universalSwitchInfo.getComponentName();
        extras.putString(UniversalSwitchEvent.KEY_PACKAGE, componentName != null ? componentName.getPackageName() : null);
        extras.putString(UniversalSwitchEvent.KEY_APPS_VIEW_TYPE, (String) universalSwitchInfo.getAppScreenViewTypeSupplier().mo181invoke());
        return n.f17980a;
    }

    private final boolean isCutoffCondition() {
        float f10 = 2;
        float iconSize = (this.iconStyle.getIconSize() * ADJUST_OFFSET) / f10;
        if (getHorizontalStyle()) {
            if (getPaddingLeft() >= iconSize && (getHeight() - this.iconStyle.getIconSize()) / 2 >= iconSize) {
                return false;
            }
        } else if (getPaddingTop() >= iconSize) {
            if ((this.iconStyle.getIconSize() * getOffsetForRoundRect(1000)) + (getWidthForRoundRect(1000) / f10) + (getWidth() / 2) + getBadgeDefaultPadding() <= getWidth()) {
                return false;
            }
        }
        return true;
    }

    private final boolean isGestureHintEnabledAndDockedTaskbar() {
        Integer gestureHint;
        Integer gestureEnable = getGestureEnable();
        return gestureEnable != null && gestureEnable.intValue() == 1 && (gestureHint = getGestureHint()) != null && gestureHint.intValue() == 1 && this.isDockedTaskbarChild;
    }

    private final boolean isNeedArabicDigits() {
        String language = this.locale.getLanguage();
        return language.equals("ar") || language.equals("fa");
    }

    private final boolean isRunningCheckboxAnimation() {
        return (this.checkBoxBackground.getAnimation() == null || this.checkBoxBorder.getAnimation() == null) ? false : true;
    }

    private final boolean isUniversalSwitchEnabled(Context context) {
        String str = (String) getGlobalSettingDataSource().get(GlobalSettingKeys.INSTANCE.getENABLED_ACCESSIBILITY_SERVICES()).getValue();
        if (str != null) {
            return dn.n.h0(str, UNIVERSAL_SWITCH_SERVICE_NAME, false);
        }
        return false;
    }

    private final boolean needToAdjustForHorizontal(IconStyle iconStyle) {
        return iconStyle.getOrientation() == 1 && getHeight() > 0 && ((float) getHeight()) < ((float) iconStyle.getIconSize()) * 1.1111112f;
    }

    /* JADX WARN: Code duplicated, block: B:13:0x004d  */
    private final boolean needToAdjustForVertical(IconStyle iconStyle) {
        boolean z2;
        boolean z3 = getWidth() > 0 && ((float) getWidth()) < ((float) iconStyle.getIconSize()) * 1.1111112f;
        if (getHeight() > 0) {
            if (getHeight() < Companion.getTextMetricsHeight(getTextSize()) + iconStyle.getDrawablePadding() + iconStyle.getIconSize() + getPaddingBottom() + getPaddingTop()) {
                z2 = true;
            } else {
                z2 = false;
            }
        } else {
            z2 = false;
        }
        if (iconStyle.getOrientation() != 1) {
            return z3 || z2;
        }
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:12:0x0015  */
    private final void reduceLetterSpacing() {
        boolean z2;
        String str = this.label;
        if (str != null) {
            if (str == null) {
                z2 = false;
            } else {
                if (str.length() == 0) {
                    z2 = true;
                } else {
                    z2 = false;
                }
            }
            if (z2) {
                return;
            }
            float f10 = 0.0f;
            if ((getTextSize() == 0.0f) || getWidth() == 0 || this.iconStyle.getMaxLine() != 1) {
                return;
            }
            if (!(getLetterSpacing() == 0.0f)) {
                setLetterSpacing(0.0f);
                initTextAlignment();
            }
            if (hasLongLabel(TEXT_LETTER_SPACING_UPPER_BOUND)) {
                f10 = REDUCE_LETTER_SPACING_SECOND_LEVEL_RATIO;
            } else if (hasLongLabel(TEXT_LETTER_SPACING_LOWER_BOUND)) {
                f10 = REDUCE_LETTER_SPACING_FIRST_LEVEL_RATIO;
            }
            setLetterSpacing(TypedValue.applyDimension(1, f10, getResources().getDisplayMetrics()) / getTextSize());
            if (getHorizontalStyle() || !hasLongLabel(1.0f)) {
                return;
            }
            setTextAlignment(getRtlMode() ? 6 : 5);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void resetTranslation() {
        animate().translationX(0.0f);
        animate().translationY(0.0f);
    }

    private final void setAlphaIfNecessary() {
        Drawable drawable = this.icon;
        if (drawable == null) {
            return;
        }
        drawable.setAlpha((int) (ScoverState.TYPE_NFC_SMART_COVER * (this.iconState.needToShowGrayIcon() ? 0.7f : 1.0f)));
    }

    public static /* synthetic */ void setFolderBackground$default(IconView iconView, boolean z2, um.a aVar, int i6, Object obj) {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: setFolderBackground");
        }
        if ((i6 & 2) != 0) {
            aVar = null;
        }
        iconView.setFolderBackground(z2, aVar);
    }

    private final void setIconIntoPosition(Drawable drawable) {
        if (drawable != null) {
            drawable.setBounds(0, 0, this.iconStyle.getIconSize(), this.iconStyle.getIconSize());
        }
        int orientation = this.iconStyle.getOrientation();
        if (orientation == 0 || orientation != 1) {
            setCompoundDrawables(null, drawable, null, null);
        } else {
            setCompoundDrawables(drawable, null, null, null);
        }
        setCompoundDrawablePadding(this.iconStyle.getDrawablePadding());
    }

    public static /* synthetic */ void setSizeWithHideOption$default(IconView iconView, int i6, int i10, Object obj) {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: setSizeWithHideOption");
        }
        if ((i10 & 1) != 0) {
            i6 = iconView.getHeight();
        }
        iconView.setSizeWithHideOption(i6);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void startBounceAnimation$lambda$34$lambda$33(IconView iconView, float f10, float f11, ValueAnimator valueAnimator) {
        k.m(iconView, "this$0");
        Object animatedValue = valueAnimator.getAnimatedValue();
        k.k(animatedValue, "null cannot be cast to non-null type kotlin.Float");
        float fFloatValue = ((Float) animatedValue).floatValue();
        iconView.setTranslationX(f10 * fFloatValue);
        iconView.setTranslationY(fFloatValue * f11);
    }

    private final void startScaleAnimation(final DrawableProperty drawableProperty, long j10, final um.a aVar, final float... fArr) {
        ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(drawableProperty, this.scaleAnimator, Arrays.copyOf(fArr, fArr.length));
        objectAnimatorOfFloat.addListener(new AnimatorListenerAdapter() { // from class: com.honeyspace.ui.common.iconview.IconView$startScaleAnimation$1$1
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                k.m(animator, "animation");
                super.onAnimationEnd(animator);
                um.a aVar2 = aVar;
                if (aVar2 != null) {
                    aVar2.mo181invoke();
                }
                IconView.DrawableProperty drawableProperty2 = drawableProperty;
                float[] fArr2 = fArr;
                drawableProperty2.setScale(fArr2[fArr2.length - 1]);
                drawableProperty.setAnimation(null);
                this.invalidate();
            }
        });
        objectAnimatorOfFloat.setDuration(j10);
        objectAnimatorOfFloat.start();
        drawableProperty.setAnimation(objectAnimatorOfFloat);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void stopBounceAnimation$lambda$32(IconView iconView) {
        k.m(iconView, "this$0");
        iconView.bounceAnimatorListener.remove();
        iconView.invalidate();
    }

    private final String toArabicDigits(int i6) {
        String string = NumberFormatter.withLocale(this.locale).format(Integer.valueOf(i6)).toString();
        k.l(string, "withLocale(locale).format(number).toString()");
        return string;
    }

    private final void updateAppTimerLabelIfNeeded() {
        CharSequence charSequenceQ;
        int i6 = WhenMappings.$EnumSwitchMapping$0[this.iconState.ordinal()];
        if (i6 == 1 || i6 == 2) {
            charSequenceQ = e.q(APP_TIMER_PREFIX, this.label);
        } else {
            CharSequence text = getText();
            k.l(text, "text");
            charSequenceQ = dn.n.E0(text, APP_TIMER_PREFIX) ? text.subSequence(APP_TIMER_PREFIX.length(), text.length()) : text.subSequence(0, text.length());
        }
        setText(charSequenceQ);
    }

    private final void updateBadgeColor() {
        if (!getOpenThemeDataSource().isDefaultTheme()) {
            int iLoadColor = getOpenThemeDataSource().loadColor(ThemeItem.BADGE_BG_COLOR);
            if (iLoadColor != 33554431) {
                this.badgeBackgroundColor = iLoadColor;
            }
            int iLoadColor2 = getOpenThemeDataSource().loadColor(ThemeItem.BADGE_TEXT_COLOR);
            if (iLoadColor2 != 33554431) {
                this.badgeTextColor = iLoadColor2;
            }
        }
        this.painter.setColor(this.badgeBackgroundColor);
        this.textPainter.setColor(this.badgeTextColor);
    }

    private final void updateSearchKeywordColorSpan(SpannableString spannableString) {
        int iQ0;
        boolean z2 = true;
        if (this.contrastWord.length() == 0) {
            return;
        }
        CharSequence text = getText();
        if (text != null && text.length() != 0) {
            z2 = false;
        }
        if (z2) {
            return;
        }
        StringTokenizer stringTokenizer = new StringTokenizer(this.contrastWord.toString(), " ");
        while (stringTokenizer.hasMoreTokens()) {
            String strNextToken = stringTokenizer.nextToken();
            String string = getText().toString();
            int i6 = 0;
            do {
                TextPaint paint = getPaint();
                k.l(strNextToken, "token");
                char[] charArray = strNextToken.toCharArray();
                k.l(charArray, "this as java.lang.String).toCharArray()");
                char[] cArrSemGetPrefixCharForSpan = TextUtils.semGetPrefixCharForSpan(paint, string, charArray);
                if (cArrSemGetPrefixCharForSpan != null) {
                    strNextToken = new String(cArrSemGetPrefixCharForSpan);
                }
                Locale locale = Locale.getDefault();
                k.l(locale, "getDefault()");
                String lowerCase = string.toLowerCase(locale);
                k.l(lowerCase, "this as java.lang.String).toLowerCase(locale)");
                if (string.length() == lowerCase.length()) {
                    LanguagePatternUtils languagePatternUtils = LanguagePatternUtils.INSTANCE;
                    Locale locale2 = Locale.getDefault();
                    k.l(locale2, "getDefault()");
                    String lowerCase2 = strNextToken.toLowerCase(locale2);
                    k.l(lowerCase2, "this as java.lang.String).toLowerCase(locale)");
                    iQ0 = languagePatternUtils.getMatchedStringOffset(lowerCase, lowerCase2);
                } else {
                    iQ0 = dn.n.q0(string, strNextToken, 0, false, 6);
                }
                int length = strNextToken.length() + iQ0;
                if (iQ0 < 0) {
                    break;
                }
                int i10 = iQ0 + i6;
                i6 += length;
                spannableString.setSpan(new ForegroundColorSpan(getContrastWordColor()), i10, i6, 33);
                spannableString.setSpan(new TextAppearanceSpan(getContext(), R.style.SecBold), i10, i6, 33);
                string = string.substring(length);
                k.l(string, "this as java.lang.String).substring(startIndex)");
                Locale locale3 = Locale.getDefault();
                k.l(locale3, "getDefault()");
                String lowerCase3 = string.toLowerCase(locale3);
                k.l(lowerCase3, "this as java.lang.String).toLowerCase(locale)");
                Locale locale4 = Locale.getDefault();
                k.l(locale4, "getDefault()");
                String lowerCase4 = strNextToken.toLowerCase(locale4);
                k.l(lowerCase4, "this as java.lang.String).toLowerCase(locale)");
                if (dn.n.q0(lowerCase3, lowerCase4, 0, false, 6) == -1) {
                    break;
                }
            } while (i6 < 200);
        }
        setText(spannableString);
    }

    public boolean cellCoordEquals(Point point) {
        k.m(point, "point");
        ViewGroup.LayoutParams layoutParams = getLayoutParams();
        CellLayout.LayoutParams layoutParams2 = layoutParams instanceof CellLayout.LayoutParams ? (CellLayout.LayoutParams) layoutParams : null;
        if (layoutParams2 != null && layoutParams2.getCellX() == point.x) {
            ViewGroup.LayoutParams layoutParams3 = getLayoutParams();
            CellLayout.LayoutParams layoutParams4 = layoutParams3 instanceof CellLayout.LayoutParams ? (CellLayout.LayoutParams) layoutParams3 : null;
            if (layoutParams4 != null && layoutParams4.getCellY() == point.y) {
                return true;
            }
        }
        return false;
    }

    @Override // com.honeyspace.sdk.transition.AnimatableIconView
    public Drawable currentDrawable() {
        return this.icon;
    }

    @Override // android.view.View
    public boolean dispatchTouchEvent(MotionEvent motionEvent) {
        if (motionEvent != null && motionEvent.getAction() == 0 && isOutOfArea(motionEvent.getX(), motionEvent.getY())) {
            return true;
        }
        return super.dispatchTouchEvent(motionEvent);
    }

    public final void drawCountBadge(Canvas canvas, int i6) {
        k.m(canvas, "canvas");
        Rect rect = new Rect();
        this.textPainter.getTextBounds(String.valueOf(i6), 0, String.valueOf(i6).length(), rect);
        PointF pointF = new PointF(canvas.getClipBounds().centerX(), canvas.getClipBounds().centerY());
        Paint paint = new Paint(3);
        paint.setShadowLayer(1.0f, 0.0f, 0.0f, this.badgeShadowColor);
        paint.setColor(getContext().getColor(R.color.count_badge_bg_color));
        float iconSize = (this.iconStyle.getIconSize() / 2) * (getHorizontalStyle() ? 0.4f : 0.3f);
        float iconSize2 = (this.iconStyle.getIconSize() / BADGE_MINIMUM_PADDING) * getOffsetRatio(0.8f, -1);
        float iconSize3 = (this.iconStyle.getIconSize() / BADGE_MINIMUM_PADDING) * getOffsetRatio(0.2f, 1);
        float f10 = pointF.x;
        if (getRtlMode()) {
            iconSize2 = -iconSize2;
        }
        canvas.translate(f10 + iconSize2, (pointF.y - (this.iconStyle.getIconSize() / BADGE_MINIMUM_PADDING)) + iconSize3);
        canvas.drawCircle(0.0f, 0.0f, iconSize, paint);
        String strValueOf = String.valueOf(i6);
        canvas.drawText(strValueOf, (-this.textPainter.measureText(strValueOf)) / BADGE_MINIMUM_PADDING, (rect.height() / BADGE_MINIMUM_PADDING) - rect.bottom, this.textPainter);
    }

    @Override // com.honeyspace.sdk.transition.AnimatableIconView
    public void forceHideBadge() {
        if (this.forceHideBadge || this.badgeCount == 0) {
            return;
        }
        this.forceHideBadge = true;
        invalidate();
    }

    public final AnimatorSet getAddAnimation(um.a aVar) {
        return createScaleAndAlphaAnim(0.0f, 1.0f, 0.0f, 1.0f, aVar);
    }

    public final IconStyle getAdjustedIconStyle(IconStyle iconStyle) {
        k.m(iconStyle, "iconStyle");
        int iconSize = (int) (iconStyle.getIconSize() * 0.9f);
        if (needToAdjustForHorizontal(iconStyle)) {
            return iconStyle.copy((32766 & 1) != 0 ? iconStyle.iconSize : iconSize, (32766 & 2) != 0 ? iconStyle.hideLabel : false, (32766 & 4) != 0 ? iconStyle.orientation : 0, (32766 & 8) != 0 ? iconStyle.maxLine : 0, (32766 & 16) != 0 ? iconStyle.textColor : 0, (32766 & 32) != 0 ? iconStyle.drawablePadding : 0, (32766 & 64) != 0 ? iconStyle.textSize : 0.0f, (32766 & 128) != 0 ? iconStyle.hideBadge : false, (32766 & 256) != 0 ? iconStyle.shadowRadius : 0.0f, (32766 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? iconStyle.shadowDx : 0.0f, (32766 & 1024) != 0 ? iconStyle.shadowDy : 0.0f, (32766 & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) != 0 ? iconStyle.shadowColor : 0, (32766 & AppTransitionParams.TransitionParams.FLAG_SCALE) != 0 ? iconStyle.iconPadding : null, (32766 & AppTransitionParams.TransitionParams.FLAG_CROP) != 0 ? iconStyle.adjustIconSize : false, (32766 & AppTransitionParams.TransitionParams.FLAG_WITHOUT_ICON) != 0 ? iconStyle.applyThemeLabel : false);
        }
        return needToAdjustForVertical(iconStyle) ? iconStyle.copy((32766 & 1) != 0 ? iconStyle.iconSize : iconSize, (32766 & 2) != 0 ? iconStyle.hideLabel : false, (32766 & 4) != 0 ? iconStyle.orientation : 0, (32766 & 8) != 0 ? iconStyle.maxLine : 0, (32766 & 16) != 0 ? iconStyle.textColor : 0, (32766 & 32) != 0 ? iconStyle.drawablePadding : (int) (iconStyle.getDrawablePadding() * 0.15f), (32766 & 64) != 0 ? iconStyle.textSize : 0.0f, (32766 & 128) != 0 ? iconStyle.hideBadge : false, (32766 & 256) != 0 ? iconStyle.shadowRadius : 0.0f, (32766 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? iconStyle.shadowDx : 0.0f, (32766 & 1024) != 0 ? iconStyle.shadowDy : 0.0f, (32766 & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) != 0 ? iconStyle.shadowColor : 0, (32766 & AppTransitionParams.TransitionParams.FLAG_SCALE) != 0 ? iconStyle.iconPadding : null, (32766 & AppTransitionParams.TransitionParams.FLAG_CROP) != 0 ? iconStyle.adjustIconSize : false, (32766 & AppTransitionParams.TransitionParams.FLAG_WITHOUT_ICON) != 0 ? iconStyle.applyThemeLabel : false) : iconStyle;
    }

    public final int getBadgeCount() {
        return this.badgeCount;
    }

    public final BadgeType getBadgeType() {
        return this.badgeType;
    }

    @Override // com.honeyspace.ui.common.drag.OutlineBitmapProvider
    public Point getCenterPosition() {
        return getIconCenterPosition();
    }

    @Override // com.honeyspace.sdk.transition.SearchableView
    public int getContainerItemId() {
        return this.containerItemId;
    }

    public final CharSequence getContrastWord() {
        return this.contrastWord;
    }

    public final DrawableProperty getFolderBackground() {
        return this.folderBackground;
    }

    @Override // com.honeyspace.sdk.transition.AnimatableIconView
    public boolean getHorizontalStyle() {
        return this.iconStyle.getOrientation() == 1;
    }

    public final Drawable getIcon() {
        return this.icon;
    }

    public ValueAnimator getIconDropAnim(List<? extends View> list) {
        k.m(list, "dropViews");
        final ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        valueAnimatorOfFloat.setDuration(350L);
        valueAnimatorOfFloat.setInterpolator(new DecelerateInterpolator(BADGE_MINIMUM_PADDING));
        setText("");
        final int iconSize = this.iconStyle.getIconSize();
        FolderIconSupplier.Companion companion = FolderIconSupplier.Companion;
        final float sizeRatio = companion.getSizeRatio() * iconSize;
        final Point childPosition$default = FolderIconSupplier.Companion.getChildPosition$default(companion, iconSize, 0, getRtlMode(), false, 8, null);
        final float x2 = list.get(0).getX();
        final float y2 = list.get(0).getY();
        final ArrayList arrayList = new ArrayList();
        Iterator<T> it = list.iterator();
        int i6 = 1;
        while (it.hasNext()) {
            arrayList.add(new mm.k((View) it.next(), Integer.valueOf(i6), FolderIconSupplier.Companion.getChildPosition$default(FolderIconSupplier.Companion, this.iconStyle.getIconSize(), i6, getRtlMode(), false, 8, null)));
            i6++;
        }
        valueAnimatorOfFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.honeyspace.ui.common.iconview.d
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                IconView.getIconDropAnim$lambda$30$lambda$29(this.f6535e, arrayList, iconSize, sizeRatio, valueAnimatorOfFloat, childPosition$default, x2, y2, valueAnimator);
            }
        });
        valueAnimatorOfFloat.addListener(new AnimatorListenerAdapter() { // from class: com.honeyspace.ui.common.iconview.IconView$getIconDropAnim$1$3
            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator, boolean z2) {
                k.m(animator, "animation");
                this.this$0.getFolderBackground().setScale(1.0f);
            }
        });
        return valueAnimatorOfFloat;
    }

    public final IconState getIconState() {
        return this.iconState;
    }

    public final IconStyle getIconStyle() {
        return this.iconStyle;
    }

    public h getIconSupplier() {
        return this.iconSupplier;
    }

    @Override // com.honeyspace.sdk.transition.SearchableView
    public int getItemId() {
        return this.itemId;
    }

    public final String getLabel() {
        return this.label;
    }

    public String getLabelDescription() {
        return this.label;
    }

    public final float getLabelLength() {
        Paint paint = new Paint();
        paint.setTextSize(getTextSize());
        paint.setFontFeatureSettings(getFontFeatureSettings());
        paint.setLetterSpacing(getLetterSpacing());
        paint.setTypeface(getTypeface());
        return paint.measureText(this.label);
    }

    public final um.a getMinusButtonCallback() {
        return this.minusButtonCallback;
    }

    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchOperable
    public boolean getMoveToOther() {
        return this.moveToOther;
    }

    public final MultiSelectMode getMultiSelectMode() {
        return this.multiSelectMode;
    }

    public final um.a getOnTouchDownCallback() {
        return this.onTouchDownCallback;
    }

    @Override // com.honeyspace.ui.common.drag.OutlineBitmapProvider
    public Bitmap getOutlineBitmap(int i6) {
        Drawable drawable = this.icon;
        if (drawable == null) {
            return null;
        }
        if (drawable instanceof BitmapDrawable) {
            BitmapDrawable bitmapDrawable = (BitmapDrawable) drawable;
            if (bitmapDrawable.getBitmap() == null) {
                LogTagBuildersKt.info(this, "icon's bitmap is null");
                return null;
            }
            if (bitmapDrawable.getBitmap().getConfig() == Bitmap.Config.HARDWARE) {
                DragOutlineGenerator dragOutlineGenerator = DragOutlineGenerator.INSTANCE;
                Bitmap bitmap = bitmapDrawable.getBitmap();
                k.l(bitmap, "it.bitmap");
                Bitmap bitmapCreateScaledBitmap = Bitmap.createScaledBitmap(bitmap, this.iconStyle.getIconSize(), this.iconStyle.getIconSize(), true);
                k.l(bitmapCreateScaledBitmap, "createScaledBitmap(this, width, height, filter)");
                DisplayMetrics displayMetrics = getContext().getResources().getDisplayMetrics();
                k.l(displayMetrics, "context.resources.displayMetrics");
                return dragOutlineGenerator.createIconDragOutline(bitmapCreateScaledBitmap, i6, displayMetrics);
            }
        }
        DragOutlineGenerator dragOutlineGenerator2 = DragOutlineGenerator.INSTANCE;
        Bitmap bitmapV0 = k9.a.v0(drawable, this.iconStyle.getIconSize(), this.iconStyle.getIconSize(), 4);
        DisplayMetrics displayMetrics2 = getContext().getResources().getDisplayMetrics();
        k.l(displayMetrics2, "context.resources.displayMetrics");
        return dragOutlineGenerator2.createIconDragOutline(bitmapV0, i6, displayMetrics2);
    }

    public final AnimatorSet getRemoveAnimation(um.a aVar) {
        return createScaleAndAlphaAnim(1.0f, 0.0f, 1.0f, 0.0f, aVar);
    }

    @Override // com.honeyspace.ui.common.drag.OutlineBitmapProvider
    public Bitmap getRequestedSizeOutlineBitmap(int i6, int i10, int i11) {
        return OutlineBitmapProvider.DefaultImpls.getRequestedSizeOutlineBitmap(this, i6, i10, i11);
    }

    public final boolean getRtlMode() {
        return getContext().getResources().getConfiguration().getLayoutDirection() == 1;
    }

    public final boolean getShowMinusButton() {
        return this.showMinusButton;
    }

    @Override // android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchOperable
    public UniversalSwitchInfo getUniversalSwitchInfo() {
        return this.universalSwitchInfo;
    }

    @Override // com.honeyspace.sdk.transition.AnimatableIconView
    public int iconSize() {
        return this.iconStyle.getIconSize();
    }

    public boolean isBadgeDecoratedIcon(Intent intent) {
        k.m(intent, "intent");
        ComponentName component = intent.getComponent();
        if (component == null) {
            return false;
        }
        ComponentKey componentKey = new ComponentKey(component, UserHandleWrapper.INSTANCE.getMyUserId());
        AppShortcutBadgeCreator appShortcutBadgeCreator = AppShortcutBadgeCreator.INSTANCE;
        Context context = getContext();
        k.l(context, "context");
        return appShortcutBadgeCreator.create(context, componentKey) != null;
    }

    public final boolean isChecked() {
        return this.isChecked;
    }

    public final boolean isDockedTaskbarChild() {
        return this.isDockedTaskbarChild;
    }

    public final boolean isDrawBgBounds(float f10, float f11) {
        float paddingTop;
        float iconSize = this.iconStyle.getIconSize() * 0.92f;
        if (getHorizontalStyle()) {
            paddingTop = ((getHeight() - iconSize) / BADGE_MINIMUM_PADDING) + getY();
        } else {
            paddingTop = getPaddingTop() + getY();
        }
        float x2 = getHorizontalStyle() ? getX() + getPaddingLeft() : getX() + ((getWidth() - iconSize) / BADGE_MINIMUM_PADDING);
        return new RectF(x2, paddingTop, x2 + iconSize, iconSize + paddingTop).contains(f10, f11);
    }

    public final boolean isOutOfArea(float f10, float f11) {
        RectF rectF;
        Point iconCenterPosition = getIconCenterPosition();
        float textMetricsHeight = Companion.getTextMetricsHeight(getTextSize()) * this.iconStyle.getMaxLine();
        float iconSize = this.iconStyle.getIconSize() * 0.3f;
        float iconSize2 = this.iconStyle.getIconSize() * 0.3f;
        float height = getHeight() * 0.1f;
        if (TaskSceneExtensionKt.expand(new RectF(iconCenterPosition.x - (this.iconStyle.getIconSize() / BADGE_MINIMUM_PADDING), iconCenterPosition.y - (this.iconStyle.getIconSize() / BADGE_MINIMUM_PADDING), (this.iconStyle.getIconSize() / BADGE_MINIMUM_PADDING) + iconCenterPosition.x, (this.iconStyle.getIconSize() / BADGE_MINIMUM_PADDING) + iconCenterPosition.y), iconSize, iconSize2, iconSize, iconSize2).contains(f10, f11)) {
            return false;
        }
        if (this.iconStyle.getHideLabel()) {
            return true;
        }
        if (getHorizontalStyle()) {
            rectF = new RectF((this.iconStyle.getIconSize() / BADGE_MINIMUM_PADDING) + iconCenterPosition.x + this.iconStyle.getDrawablePadding(), 0.0f, getWidth(), getHeight());
        } else {
            rectF = new RectF(0.0f, (this.iconStyle.getIconSize() / BADGE_MINIMUM_PADDING) + iconCenterPosition.y, getWidth(), (this.iconStyle.getIconSize() / BADGE_MINIMUM_PADDING) + iconCenterPosition.y + this.iconStyle.getDrawablePadding() + textMetricsHeight + height);
        }
        return !rectF.contains(f10, f11);
    }

    public final boolean isPromised() {
        return this.isPromised;
    }

    public final boolean isRestored() {
        return this.isRestored;
    }

    @Override // com.honeyspace.ui.common.BounceAnimation
    public boolean isRunningBounceAnimation() {
        return this.bounceAnimatorListener.getListenerAdapter() != null && (!ValueAnimator.areAnimatorsEnabled() || bounceAnimator.isRunning()) && bounceAnimator.getListeners().contains(this.bounceAnimatorListener.getListenerAdapter());
    }

    public final boolean isRunningCueVisible() {
        return this.isRunningCueVisible;
    }

    @Override // com.honeyspace.sdk.transition.AnimatableIconView
    public boolean isSuppliedIcon() {
        return getIconSupplier() != null;
    }

    public final boolean isTaskbarIcon() {
        return this.isTaskbarIcon;
    }

    @Override // android.widget.TextView, android.view.View
    public void onDraw(Canvas canvas) {
        Drawable drawable;
        k.m(canvas, "canvas");
        if (adjustForInvalidIconSize()) {
            return;
        }
        drawFolderBackground(canvas);
        drawTitleBackground(canvas);
        super.onDraw(canvas);
        h iconSupplier = getIconSupplier();
        if (iconSupplier != null && (drawable = (Drawable) iconSupplier.get()) != null) {
            setIcon(drawable);
        }
        drawCheckBox(canvas);
        drawMinusButton(canvas);
        drawRunningCue(canvas);
        drawBadge(canvas);
        if (this.isDirtyContrast) {
            drawContrast();
        }
    }

    public final void onEndDragAnimation() {
        setTextColor(this.iconStyle.getTextColor());
    }

    @Override // android.view.View
    public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo accessibilityNodeInfo) {
        if (accessibilityNodeInfo != null) {
            initUniversalSwitchInfo(accessibilityNodeInfo);
        }
        super.onInitializeAccessibilityNodeInfo(accessibilityNodeInfo);
    }

    @Override // androidx.appcompat.widget.AppCompatTextView, android.widget.TextView, android.view.View
    public void onLayout(boolean z2, int i6, int i10, int i11, int i12) {
        super.onLayout(z2, i6, i10, i11, i12);
        setSizeWithHideOption$default(this, 0, 1, null);
        if (isGestureHintEnabledAndDockedTaskbar()) {
            Companion companion = Companion;
            Context context = getContext();
            k.l(context, "context");
            Rect paddingForIcon = companion.getPaddingForIcon(context, getHeight(), this.iconStyle, getTextSize());
            setPadding(paddingForIcon.left, getTopPadding(paddingForIcon.top), paddingForIcon.right, paddingForIcon.bottom);
        } else {
            Companion companion2 = Companion;
            Context context2 = getContext();
            k.l(context2, "context");
            Rect paddingForIcon2 = companion2.getPaddingForIcon(context2, getHeight(), this.iconStyle, getTextSize());
            setPadding(paddingForIcon2.left, paddingForIcon2.top, paddingForIcon2.right, paddingForIcon2.bottom);
        }
        reduceLetterSpacing();
    }

    public final void onStartDragAnimation() {
        setTextColor(this.iconStyle.getTextColor() & 16777215);
    }

    @Override // android.widget.TextView, android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        um.a aVar;
        Integer numValueOf = motionEvent != null ? Integer.valueOf(motionEvent.getAction()) : null;
        if (numValueOf != null && numValueOf.intValue() == 0) {
            if (this.showMinusButton && this.minusButtonBounds.contains(motionEvent.getX(), motionEvent.getY())) {
                this.touchMinusButton = true;
                return true;
            }
            if (!this.showMinusButton && !this.multiSelectMode.getVisibility() && (aVar = this.onTouchDownCallback) != null) {
                aVar.mo181invoke();
            }
        } else if (numValueOf != null && numValueOf.intValue() == 2) {
            if (this.touchMinusButton) {
                return true;
            }
        } else if (numValueOf != null && numValueOf.intValue() == 1) {
            if (this.touchMinusButton && this.minusButtonBounds.contains(motionEvent.getX(), motionEvent.getY())) {
                um.a aVar2 = this.minusButtonCallback;
                if (aVar2 != null) {
                    aVar2.mo181invoke();
                }
                this.touchMinusButton = false;
                return true;
            }
            this.touchMinusButton = false;
        }
        return super.onTouchEvent(motionEvent);
    }

    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchOperable
    public n operateUniversalSwitchAction(Context context, View view, String str, Bundle bundle) {
        return UniversalSwitchOperable.DefaultImpls.operateUniversalSwitchAction(this, context, view, str, bundle);
    }

    @Override // android.view.View
    public boolean performAccessibilityAction(int i6, Bundle bundle) {
        String string;
        LogTagBuildersKt.info(this, "performAccessibilityAction " + (bundle != null ? bundle.getString(UniversalSwitchEvent.KEY_ACTION_MENU) : null));
        if (bundle != null && (string = bundle.getString(UniversalSwitchEvent.KEY_ACTION_MENU)) != null) {
            Context context = getContext();
            k.l(context, "context");
            operateUniversalSwitchAction(context, this, string, bundle);
        }
        return super.performAccessibilityAction(i6, bundle);
    }

    public final void setBadgeCount(int i6) {
        if (this.badgeCount == i6) {
            return;
        }
        this.badgeCount = i6;
        setContentDescription();
        invalidate();
    }

    public final void setBadgeType(BadgeType badgeType) {
        k.m(badgeType, "value");
        if (this.badgeType == badgeType) {
            return;
        }
        this.badgeType = badgeType;
        setContentDescription();
        invalidate();
    }

    public final void setChecked(boolean z2) {
        this.isChecked = z2;
    }

    @Override // com.honeyspace.sdk.transition.SearchableView
    public void setContainerItemId(int i6) {
        this.containerItemId = i6;
    }

    public final void setContentDescription() {
        String labelDescription = getLabelDescription();
        if (this.multiSelectMode.getVisibility()) {
            labelDescription = com.honeyspace.ui.common.parser.a.k(labelDescription, ", ", this.isChecked ? getResources().getString(R.string.selected) : getResources().getString(R.string.not_selected));
        } else {
            int i6 = this.badgeCount;
            if (i6 > 0) {
                labelDescription = com.honeyspace.ui.common.parser.a.k(labelDescription, ", ", String.format(getResources().getString(getResources().getIdentifier(i6 == 1 ? "new_notification" : "notifications", "string", getContext().getPackageName())), Integer.valueOf(this.badgeCount)));
            }
        }
        setContentDescription(labelDescription);
    }

    public final void setContrastWord(CharSequence charSequence) {
        k.m(charSequence, "value");
        if (k.d(this.contrastWord, charSequence)) {
            this.isDirtyContrast = true;
            return;
        }
        this.contrastWord = charSequence;
        if ((charSequence.length() == 0) || this.iconStyle.getHideLabel()) {
            return;
        }
        this.isDirtyContrast = true;
        invalidate();
    }

    public final void setDockedTaskbarChild(boolean z2) {
        this.isDockedTaskbarChild = z2;
    }

    public final void setFolderBackground(DrawableProperty drawableProperty) {
        k.m(drawableProperty, "<set-?>");
        this.folderBackground = drawableProperty;
    }

    public final void setIcon(Drawable drawable) {
        ColorFilter dimFilter;
        if (k.d(this.icon, drawable) || drawable == null) {
            return;
        }
        this.icon = drawable;
        if (this.isPromised) {
            dimFilter = BitmapUtils.INSTANCE.getGrayFilter();
        } else if (this.isRestored) {
            BitmapUtils bitmapUtils = BitmapUtils.INSTANCE;
            Context context = getContext();
            k.l(context, "context");
            dimFilter = bitmapUtils.getDimFilter(context);
        } else {
            dimFilter = null;
        }
        drawable.setColorFilter(dimFilter);
        setAlphaIfNecessary();
        if (this.isTransparentDrawable) {
            return;
        }
        setIconIntoPosition(this.icon);
    }

    public final void setIconState(IconState iconState) {
        k.m(iconState, "value");
        setPromised(iconState.needToShowGrayIcon());
        if (!this.isPromised) {
            setRestored(iconState.needToShowRestoredIcon());
        }
        IconState iconState2 = IconState.SD_CARD_UNMOUNTED;
        if (iconState == iconState2) {
            if (sdCardDrawable == null) {
                sdCardDrawable = getContext().getDrawable(R.drawable.sym_app_on_sd_unavailable_icon);
            }
            setIconIntoPosition(sdCardDrawable);
        } else if (this.iconState == iconState2) {
            setIconIntoPosition(this.icon);
        }
        this.iconState = iconState;
        setAlphaIfNecessary();
        updateAppTimerLabelIfNeeded();
    }

    public final void setIconStyle(IconStyle iconStyle) {
        k.m(iconStyle, "value");
        this.iconStyle = iconStyle;
        setIconIntoPosition(this.icon);
        setMaxLines(iconStyle.getMaxLine());
        setTextColor(this.iconStyle.getTextColor());
        setShadowLayer(this.iconStyle.getShadowRadius(), this.iconStyle.getShadowDx(), this.iconStyle.getShadowDy(), this.iconStyle.getShadowColor());
        Rect paddingForStartPosition = getPaddingForStartPosition();
        if (isGestureHintEnabledAndDockedTaskbar()) {
            setPadding(paddingForStartPosition.left, getTopPadding(paddingForStartPosition.top), paddingForStartPosition.right, paddingForStartPosition.bottom);
        } else {
            setPadding(paddingForStartPosition.left, paddingForStartPosition.top, paddingForStartPosition.right, paddingForStartPosition.bottom);
        }
        initTextAlignment();
        setGravity(getHorizontalStyle() ? 16 : 1);
        setContentDescription();
    }

    public void setIconSupplier(h hVar) {
        Drawable drawable;
        this.iconSupplier = hVar;
        if (hVar != null && (drawable = (Drawable) hVar.get()) != null) {
            setIcon(drawable);
        }
        if (getParent() != null) {
            invalidate();
        }
    }

    @Override // com.honeyspace.sdk.transition.AnimatableIconView
    public void setIconVisible(boolean z2) {
        Drawable colorDrawable;
        if (getParent() == null) {
            LogTagBuildersKt.info(this, "skip setIconVisible : visible-" + z2 + " parent is null");
            return;
        }
        LogTagBuildersKt.info(this, "setIconVisible : visible-" + z2 + ", currentForceHideBadge-" + this.forceHideBadge);
        if (z2) {
            colorDrawable = this.icon;
            this.isTransparentDrawable = false;
        } else {
            colorDrawable = new ColorDrawable(0);
            this.isTransparentDrawable = true;
        }
        setIconIntoPosition(colorDrawable);
        if (this.forceHideBadge == (!z2)) {
            return;
        }
        boolean z3 = !z2;
        this.forceHideBadge = z3;
        if (z3) {
            invalidate();
        }
    }

    @Override // com.honeyspace.sdk.transition.SearchableView
    public void setItemId(int i6) {
        this.itemId = i6;
    }

    public final void setLabel(String str) {
        if (str == null) {
            str = "";
        }
        this.label = str;
        setText(dn.n.y0(str, ParserConstants.NEW_LINE, " "));
        updateAppTimerLabelIfNeeded();
        reduceLetterSpacing();
    }

    public final void setMinusButtonCallback(um.a aVar) {
        this.minusButtonCallback = aVar;
    }

    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchOperable
    public void setMoveToOther(boolean z2) {
        this.moveToOther = z2;
    }

    public final void setMultiSelectMode(MultiSelectMode multiSelectMode) {
        k.m(multiSelectMode, "value");
        if (this.multiSelectMode.getVisibility() == multiSelectMode.getVisibility() && this.multiSelectMode.getWithAnimation() == this.multiSelectMode.getWithAnimation()) {
            return;
        }
        this.multiSelectMode = multiSelectMode;
        float f10 = !multiSelectMode.getVisibility() ? 1.0f : 0.0f;
        float f11 = !multiSelectMode.getVisibility() ? 0.0f : 1.0f;
        if (!multiSelectMode.getVisibility()) {
            this.isChecked = false;
            getCheckBoxSelected().setScale(0.0f);
        }
        if (multiSelectMode.getWithAnimation()) {
            startScaleAnimation(this.checkBoxBackground, 300L, null, f10, f11);
            startScaleAnimation(this.checkBoxBorder, 300L, null, f10, f11);
        } else {
            this.checkBoxBackground.setScale(f11);
            this.checkBoxBorder.setScale(f11);
        }
        setContentDescription();
        invalidate();
    }

    public final void setOnTouchDownCallback(um.a aVar) {
        this.onTouchDownCallback = aVar;
    }

    public final void setPromised(boolean z2) {
        this.isPromised = z2;
        Drawable drawable = this.icon;
        if (drawable != null) {
            drawable.setColorFilter(z2 ? BitmapUtils.INSTANCE.getGrayFilter() : null);
        }
        h iconSupplier = getIconSupplier();
        Drawable drawable2 = iconSupplier != null ? (Drawable) iconSupplier.get() : null;
        if (drawable2 != null) {
            drawable2.setColorFilter(z2 ? BitmapUtils.INSTANCE.getGrayFilter() : null);
        }
        invalidate();
    }

    public final void setRestored(boolean z2) {
        ColorFilter dimFilter;
        this.isRestored = z2;
        Drawable drawable = this.icon;
        ColorFilter dimFilter2 = null;
        if (drawable != null) {
            if (z2) {
                BitmapUtils bitmapUtils = BitmapUtils.INSTANCE;
                Context context = getContext();
                k.l(context, "context");
                dimFilter = bitmapUtils.getDimFilter(context);
            } else {
                dimFilter = null;
            }
            drawable.setColorFilter(dimFilter);
        }
        h iconSupplier = getIconSupplier();
        Drawable drawable2 = iconSupplier != null ? (Drawable) iconSupplier.get() : null;
        if (drawable2 != null) {
            if (z2) {
                BitmapUtils bitmapUtils2 = BitmapUtils.INSTANCE;
                Context context2 = getContext();
                k.l(context2, "context");
                dimFilter2 = bitmapUtils2.getDimFilter(context2);
            }
            drawable2.setColorFilter(dimFilter2);
        }
        invalidate();
    }

    public final void setRunningCueVisible(boolean z2) {
        this.isRunningCueVisible = z2;
    }

    public final void setShowMinusButton(boolean z2) {
        if (this.showMinusButton == z2) {
            return;
        }
        this.showMinusButton = z2;
        invalidate();
    }

    public final void setSizeWithHideOption(int i6) {
        Companion companion = Companion;
        Context context = getContext();
        k.l(context, "context");
        setTextSize(0, companion.getAdjustedTextSize(context, i6, this.iconStyle));
    }

    public final void setTaskbarIcon(boolean z2) {
        this.isTaskbarIcon = z2;
    }

    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchOperable
    public void setUniversalSwitchInfo(UniversalSwitchInfo universalSwitchInfo) {
        this.universalSwitchInfo = universalSwitchInfo;
    }

    public final void startBounceAnimation(boolean z2) {
        startBounceAnimation(0.0f, 1.0f, z2);
    }

    @Override // com.honeyspace.ui.common.BounceAnimation
    public void stopBounceAnimation() {
        androidx.activity.b bVar = new androidx.activity.b(28, this);
        if (ThreadUtil.isMainThread()) {
            bVar.run();
        } else {
            post(bVar);
        }
    }

    @Override // android.view.View
    public String toString() {
        CharSequence text = getText();
        String str = " - " + ((Object) text) + ", visibility:" + getVisibility() + ", alpha:" + getAlpha() + ", badge:" + this.badgeCount;
        if (getLayoutParams() instanceof CellLayout.LayoutParams) {
            ViewGroup.LayoutParams layoutParams = getLayoutParams();
            k.k(layoutParams, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams");
            CellLayout.LayoutParams layoutParams2 = (CellLayout.LayoutParams) layoutParams;
            str = str + ", x=" + layoutParams2.getCellX() + ", y=" + layoutParams2.getCellY();
        }
        return com.honeyspace.ui.common.parser.a.j(super.toString(), str);
    }

    public final void toggleCheckBox() {
        boolean z2 = !this.isChecked;
        this.isChecked = z2;
        if (z2) {
            startScaleAnimation(getCheckBoxSelected(), 300L, null, 0.0f, 1.0f);
        } else {
            startScaleAnimation(getCheckBoxSelected(), 300L, null, 1.0f, 0.0f);
        }
        setContentDescription();
        invalidate();
    }

    public final void updateDropAnim(View view, float f10, float f11, float f12, Point point) {
        k.m(view, "dropView");
        k.m(point, "sourcePosition");
        int[] iArr = new int[2];
        getLocationOnScreen(iArr);
        float paddingLeft = this.iconStyle.getOrientation() == 1 ? getPaddingLeft() : (getWidth() - this.iconStyle.getIconSize()) / BADGE_MINIMUM_PADDING;
        float height = getHorizontalStyle() ? (getHeight() - this.iconStyle.getIconSize()) / BADGE_MINIMUM_PADDING : getPaddingTop();
        int i6 = view.getLayoutParams().width;
        float sizeRatio = FolderIconSupplier.Companion.getSizeRatio() * this.iconStyle.getIconSize();
        float f13 = i6;
        float f14 = (f13 - sizeRatio) / BADGE_MINIMUM_PADDING;
        float f15 = (((iArr[0] + paddingLeft) - f11) - f14) + point.x;
        float f16 = (((iArr[1] + height) - f12) - f14) + point.y;
        float f17 = 1.0f - ((1.0f - (sizeRatio / f13)) * f10);
        view.setX((f15 * f10) + f11);
        view.setY((f16 * f10) + f12);
        view.setScaleX(f17);
        view.setScaleY(f17);
        DrawableProperty drawableProperty = this.folderBackground;
        drawableProperty.setScale(drawableProperty.getScale() - ((this.folderBackground.getScale() - 1.01f) * f10));
        invalidate();
    }

    public final void updateRunningCueVisibility(boolean z2) {
        this.isRunningCueVisible = z2;
        invalidate();
    }

    public /* synthetic */ IconView(Context context, AttributeSet attributeSet, int i6, f fVar) {
        this(context, (i6 & 2) != 0 ? null : attributeSet);
    }

    private final Rect getPaddingForStartPosition() {
        return getPaddingForStartPosition$default(this, getTextSize(), 0, 2, null);
    }

    public final void setFolderBackground(boolean z2, um.a aVar) {
        if (z2) {
            startScaleAnimation(this.folderBackground, 100L, aVar, 1.0f, MAKE_FOLDER_BACKGROUND_SCALE_RATIO);
        } else {
            startScaleAnimation(this.folderBackground, 100L, aVar, MAKE_FOLDER_BACKGROUND_SCALE_RATIO, 1.0f);
        }
    }

    @Override // com.honeyspace.ui.common.BounceAnimation
    public void startBounceAnimation(float f10, float f11, boolean z2) {
        if (isRunningBounceAnimation()) {
            stopBounceAnimation();
        }
        Context context = getContext();
        k.l(context, "context");
        if (isUniversalSwitchEnabled(context)) {
            return;
        }
        float f12 = getHorizontalStyle() ? 7 : 15;
        double d3 = f11;
        double d5 = f10;
        float fCos = ((float) Math.cos((float) Math.atan2(d3, d5))) * f12;
        float fSin = f12 * ((float) Math.sin((float) Math.atan2(d3, d5)));
        BounceAnimatorListener bounceAnimatorListener = this.bounceAnimatorListener;
        bounceAnimatorListener.setLabelHided(z2);
        bounceAnimatorListener.setUpdateListener(new com.honeyspace.ui.common.drag.a(this, fCos, fSin, 1));
        this.bounceAnimatorListener.add();
        ValueAnimator valueAnimator = bounceAnimator;
        if (valueAnimator.isRunning()) {
            return;
        }
        valueAnimator.start();
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public IconView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        this.tag = "IconView";
        this.containerItemId = -1;
        this.itemId = -1;
        this.openThemeDataSource$delegate = k.G(new IconView$openThemeDataSource$2(context));
        this.globalSettingDataSource$delegate = k.G(new IconView$globalSettingDataSource$2(context));
        this.locale = context.getResources().getConfiguration().getLocales().get(0);
        this.label = "";
        this.badgeType = BadgeType.NUMBER;
        this.contrastWord = "";
        float f10 = 0.0f;
        this.iconStyle = new IconStyle(0, false, 0, 0, 0, 0, f10, false, 0.0f, 0.0f, 0.0f, 0, null, false, false, 32767, null);
        this.iconState = IconState.NONE;
        this.multiSelectMode = new MultiSelectMode(false, false);
        this.isDirtyContrast = true;
        this.folderBackground = new DrawableProperty(null, null, 0.0f, 0.0f, 14, null);
        this.checkBoxBackground = new DrawableProperty(getResourceDrawable(R.drawable.check_unselected), null, 0.0f, 0.0f, 14, null);
        this.checkBoxBorder = new DrawableProperty(getResourceDrawable(R.drawable.check_line), null, 0.0f, f10, 14, null);
        this.buttonBgDrawable$delegate = k.G(new IconView$buttonBgDrawable$2(context));
        this.buttonIconDrawable$delegate = k.G(new IconView$buttonIconDrawable$2(context));
        this.checkBoxSelected$delegate = k.G(new IconView$checkBoxSelected$2(this, context));
        final Class cls = Float.TYPE;
        this.scaleAnimator = new Property<DrawableProperty, Float>(cls) { // from class: com.honeyspace.ui.common.iconview.IconView$scaleAnimator$1
            @Override // android.util.Property
            public /* bridge */ /* synthetic */ void set(IconView.DrawableProperty drawableProperty, Float f11) {
                set(drawableProperty, f11.floatValue());
            }

            @Override // android.util.Property
            public Float get(IconView.DrawableProperty drawableProperty) {
                k.m(drawableProperty, "property");
                return Float.valueOf(drawableProperty.getScale());
            }

            public void set(IconView.DrawableProperty drawableProperty, float f11) {
                k.m(drawableProperty, "property");
                drawableProperty.setScale(f11);
                this.this$0.invalidate();
            }
        };
        this.bounceAnimatorListener = new BounceAnimatorListener(null, null, new IconView$bounceAnimatorListener$1(this), new IconView$bounceAnimatorListener$2(this));
        this.badgeBackgroundColor = context.getColor(R.color.noti_badge_bg_color);
        this.badgeShadowColor = context.getColor(R.color.noti_badge_shadow_color);
        this.badgeTextColor = context.getColor(R.color.noti_badge_number_color);
        this.darkMode$delegate = k.G(new IconView$darkMode$2(context));
        this.minusButton$delegate = k.G(new IconView$minusButton$2(this, context));
        this.minusButtonXOffset$delegate = k.G(new IconView$minusButtonXOffset$2(context));
        this.minusButtonBounds = new RectF();
        this.runningCueHeight = context.getResources().getDimensionPixelSize(R.dimen.running_queue_height);
        this.runningCueWidth = context.getResources().getDimensionPixelSize(R.dimen.running_queue_width);
        this.runningCueTopMargin = context.getResources().getDimensionPixelSize(R.dimen.running_cue_top_margin);
        this.runningCueTopMarginHint = context.getResources().getDimensionPixelSize(R.dimen.running_cue_top_margin_hint);
        setEllipsize(TextUtils.TruncateAt.END);
        Paint paint = new Paint(3);
        paint.setShadowLayer(1.0f, 0.0f, 0.0f, this.badgeShadowColor);
        this.painter = paint;
        Paint paint2 = new Paint(3);
        paint2.setTextSize(getResources().getDimensionPixelSize(R.dimen.badge_number_text_size));
        this.textPainter = paint2;
        updateBadgeColor();
        Resources resources = context.getResources();
        int i6 = R.drawable.focusable_view_bg;
        ThreadLocal threadLocal = p.f20480a;
        setBackground(i.a(resources, i6, null));
        setAccessibilityDelegate(new HoneyAccessibilityDelegate(context, this));
    }

    public final Rect getPaddingForStartPosition(int i6) {
        return getPaddingForStartPosition(getTextSize(), i6);
    }

    public static final class BounceAnimatorListener {
        private boolean isLabelHided;
        private AnimatorListenerAdapter listenerAdapter;
        private boolean needToResetTranslation;
        private um.c textFade;
        private um.a translationReset;
        private ValueAnimator.AnimatorUpdateListener updateListener;

        public BounceAnimatorListener(ValueAnimator.AnimatorUpdateListener animatorUpdateListener, AnimatorListenerAdapter animatorListenerAdapter, um.c cVar, um.a aVar) {
            this.updateListener = animatorUpdateListener;
            this.listenerAdapter = animatorListenerAdapter;
            this.textFade = cVar;
            this.translationReset = aVar;
        }

        public static /* synthetic */ BounceAnimatorListener copy$default(BounceAnimatorListener bounceAnimatorListener, ValueAnimator.AnimatorUpdateListener animatorUpdateListener, AnimatorListenerAdapter animatorListenerAdapter, um.c cVar, um.a aVar, int i6, Object obj) {
            if ((i6 & 1) != 0) {
                animatorUpdateListener = bounceAnimatorListener.updateListener;
            }
            if ((i6 & 2) != 0) {
                animatorListenerAdapter = bounceAnimatorListener.listenerAdapter;
            }
            if ((i6 & 4) != 0) {
                cVar = bounceAnimatorListener.textFade;
            }
            if ((i6 & 8) != 0) {
                aVar = bounceAnimatorListener.translationReset;
            }
            return bounceAnimatorListener.copy(animatorUpdateListener, animatorListenerAdapter, cVar, aVar);
        }

        public final void add() {
            um.c cVar;
            if (this.updateListener == null) {
                throw new IllegalArgumentException("Required value was null.".toString());
            }
            this.listenerAdapter = new AnimatorListenerAdapter() { // from class: com.honeyspace.ui.common.iconview.IconView$BounceAnimatorListener$add$1
            };
            IconView.bounceAnimator.addListener(this.listenerAdapter);
            IconView.bounceAnimator.addUpdateListener(this.updateListener);
            if (this.isLabelHided && (cVar = this.textFade) != null) {
                cVar.invoke(Boolean.FALSE);
            }
            this.needToResetTranslation = true;
        }

        public final ValueAnimator.AnimatorUpdateListener component1() {
            return this.updateListener;
        }

        public final AnimatorListenerAdapter component2() {
            return this.listenerAdapter;
        }

        public final um.c component3() {
            return this.textFade;
        }

        public final um.a component4() {
            return this.translationReset;
        }

        public final BounceAnimatorListener copy(ValueAnimator.AnimatorUpdateListener animatorUpdateListener, AnimatorListenerAdapter animatorListenerAdapter, um.c cVar, um.a aVar) {
            return new BounceAnimatorListener(animatorUpdateListener, animatorListenerAdapter, cVar, aVar);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof BounceAnimatorListener)) {
                return false;
            }
            BounceAnimatorListener bounceAnimatorListener = (BounceAnimatorListener) obj;
            return k.d(this.updateListener, bounceAnimatorListener.updateListener) && k.d(this.listenerAdapter, bounceAnimatorListener.listenerAdapter) && k.d(this.textFade, bounceAnimatorListener.textFade) && k.d(this.translationReset, bounceAnimatorListener.translationReset);
        }

        public final AnimatorListenerAdapter getListenerAdapter() {
            return this.listenerAdapter;
        }

        public final boolean getNeedToResetTranslation() {
            return this.needToResetTranslation;
        }

        public final um.c getTextFade() {
            return this.textFade;
        }

        public final um.a getTranslationReset() {
            return this.translationReset;
        }

        public final ValueAnimator.AnimatorUpdateListener getUpdateListener() {
            return this.updateListener;
        }

        public int hashCode() {
            ValueAnimator.AnimatorUpdateListener animatorUpdateListener = this.updateListener;
            int iHashCode = (animatorUpdateListener == null ? 0 : animatorUpdateListener.hashCode()) * 31;
            AnimatorListenerAdapter animatorListenerAdapter = this.listenerAdapter;
            int iHashCode2 = (iHashCode + (animatorListenerAdapter == null ? 0 : animatorListenerAdapter.hashCode())) * 31;
            um.c cVar = this.textFade;
            int iHashCode3 = (iHashCode2 + (cVar == null ? 0 : cVar.hashCode())) * 31;
            um.a aVar = this.translationReset;
            return iHashCode3 + (aVar != null ? aVar.hashCode() : 0);
        }

        public final boolean isLabelHided() {
            return this.isLabelHided;
        }

        public final void remove() {
            um.a aVar;
            IconView.bounceAnimator.removeUpdateListener(this.updateListener);
            IconView.bounceAnimator.removeListener(this.listenerAdapter);
            this.updateListener = null;
            this.listenerAdapter = null;
            if (IconView.bounceAnimator.getListeners() == null || IconView.bounceAnimator.getListeners().isEmpty()) {
                IconView.bounceAnimator.cancel();
            }
            if (this.isLabelHided) {
                this.isLabelHided = false;
                um.c cVar = this.textFade;
                if (cVar != null) {
                    cVar.invoke(Boolean.TRUE);
                }
            }
            if (this.needToResetTranslation && (aVar = this.translationReset) != null) {
                aVar.mo181invoke();
            }
            this.needToResetTranslation = false;
        }

        public final void setLabelHided(boolean z2) {
            this.isLabelHided = z2;
        }

        public final void setListenerAdapter(AnimatorListenerAdapter animatorListenerAdapter) {
            this.listenerAdapter = animatorListenerAdapter;
        }

        public final void setNeedToResetTranslation(boolean z2) {
            this.needToResetTranslation = z2;
        }

        public final void setTextFade(um.c cVar) {
            this.textFade = cVar;
        }

        public final void setTranslationReset(um.a aVar) {
            this.translationReset = aVar;
        }

        public final void setUpdateListener(ValueAnimator.AnimatorUpdateListener animatorUpdateListener) {
            this.updateListener = animatorUpdateListener;
        }

        public String toString() {
            return "BounceAnimatorListener(updateListener=" + this.updateListener + ", listenerAdapter=" + this.listenerAdapter + ", textFade=" + this.textFade + ", translationReset=" + this.translationReset + ")";
        }

        public /* synthetic */ BounceAnimatorListener(ValueAnimator.AnimatorUpdateListener animatorUpdateListener, AnimatorListenerAdapter animatorListenerAdapter, um.c cVar, um.a aVar, int i6, f fVar) {
            this((i6 & 1) != 0 ? null : animatorUpdateListener, (i6 & 2) != 0 ? null : animatorListenerAdapter, cVar, aVar);
        }
    }

    public static final class DrawableProperty {
        private float alpha;
        private ObjectAnimator animation;
        private Drawable drawable;
        private float scale;

        public DrawableProperty(Drawable drawable, ObjectAnimator objectAnimator, float f10, float f11) {
            this.drawable = drawable;
            this.animation = objectAnimator;
            this.scale = f10;
            this.alpha = f11;
        }

        public final float getAlpha() {
            return this.alpha;
        }

        public final ObjectAnimator getAnimation() {
            return this.animation;
        }

        public final Drawable getDrawable() {
            return this.drawable;
        }

        public final float getScale() {
            return this.scale;
        }

        public final void setAlpha(float f10) {
            this.alpha = f10;
        }

        public final void setAnimation(ObjectAnimator objectAnimator) {
            this.animation = objectAnimator;
        }

        public final void setDrawable(Drawable drawable) {
            this.drawable = drawable;
        }

        public final void setScale(float f10) {
            this.scale = f10;
        }

        public /* synthetic */ DrawableProperty(Drawable drawable, ObjectAnimator objectAnimator, float f10, float f11, int i6, f fVar) {
            this(drawable, (i6 & 2) != 0 ? null : objectAnimator, (i6 & 4) != 0 ? 1.0f : f10, (i6 & 8) != 0 ? 1.0f : f11);
        }
    }

    public void setFolderBackground(Drawable drawable, boolean z2) {
        this.folderBackground.setDrawable(drawable);
        if (drawable != null) {
            setFolderBackground$default(this, z2, null, 2, null);
        }
    }
}

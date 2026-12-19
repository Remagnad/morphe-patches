package com.honeyspace.ui.common.pageindicator;

import android.content.Context;
import android.content.pm.PackageManager;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.TransitionDrawable;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewPropertyAnimator;
import android.view.animation.PathInterpolator;
import android.widget.FrameLayout;
import android.widget.ImageView;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.whitebg.WhiteBgColorUpdater;
import com.honeyspace.sdk.source.OpenThemeDataSource;
import com.honeyspace.sdk.source.entity.ThemeItem;
import com.honeyspace.ui.common.R;
import com.honeyspace.ui.common.minusonepage.MinusOnePageUtils;
import com.honeyspace.ui.common.parser.a;
import gi.k;
import kotlin.jvm.internal.f;
import mm.d;

/* JADX INFO: loaded from: classes2.dex */
public final class PageIndicatorMarker extends FrameLayout implements LogTag {
    private static final float MARKER_DEFAULT_THEME_ALPHA = 0.71428573f;
    private static final long MARKER_FADE_DURATION_MS = 500;
    private static final float MARKER_OPEN_THEME_ALPHA = 0.5f;
    private Drawable activeDrawable;
    private int currentType;
    private ImageView icon;
    private Drawable inactiveDrawable;
    private int index;
    private boolean isActive;
    private final d openThemeDataSource$delegate;
    private PageIndicatorBorderUpdater pageIndicatorBorderUpdater;
    private int size;
    private final String tag;
    private TransitionDrawable transitionDrawable;
    private final d whiteBgColorUpdater$delegate;
    public static final Companion Companion = new Companion(null);
    private static final PathInterpolator SINE_IN_OUT_90 = new PathInterpolator(0.33f, 0.0f, 0.1f, 1.0f);

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    public interface PageIndicatorBorderUpdater {
        void refreshPageIndicatorBorder();
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public PageIndicatorMarker(Context context) {
        this(context, null, 0, 6, null);
        k.m(context, "context");
    }

    private final void changeColorForDimModeWhiteBG() {
        if (getOpenThemeDataSource().isDefaultTheme()) {
            ImageView imageView = this.icon;
            if (imageView != null) {
                changeImageViewColorFilter(imageView, false);
            } else {
                k.Z(ParserConstants.ATTR_ICON);
                throw null;
            }
        }
    }

    private final void changeColorForOverlayApps() {
        ImageView imageView = this.icon;
        if (imageView == null) {
            k.Z(ParserConstants.ATTR_ICON);
            throw null;
        }
        Context context = getContext();
        k.l(context, "context");
        changeImageViewColorFilter(imageView, !isDarkMode(context));
    }

    private final void changeColorForStackedWidgetBG() {
        ImageView imageView = this.icon;
        if (imageView == null) {
            k.Z(ParserConstants.ATTR_ICON);
            throw null;
        }
        Context context = getContext();
        k.l(context, "context");
        changeImageViewColorFilter(imageView, !isDarkMode(context));
    }

    private final void changeColorForWhiteBG() {
        if (getOpenThemeDataSource().isDefaultTheme()) {
            ImageView imageView = this.icon;
            if (imageView != null) {
                changeImageViewColorFilter(imageView, getWhiteBgColorUpdater().getDarkFont().getValue().booleanValue());
            } else {
                k.Z(ParserConstants.ATTR_ICON);
                throw null;
            }
        }
    }

    private final void changeImageViewColorFilter(ImageView imageView, boolean z2) {
        if (z2) {
            imageView.setColorFilter(getContext().getColor(R.color.image_filter_dark_color));
        } else {
            imageView.setColorFilter(getContext().getColor(R.color.image_filter_white_color));
        }
    }

    private final OpenThemeDataSource getOpenThemeDataSource() {
        return (OpenThemeDataSource) this.openThemeDataSource$delegate.getValue();
    }

    private final WhiteBgColorUpdater getWhiteBgColorUpdater() {
        return (WhiteBgColorUpdater) this.whiteBgColorUpdater$delegate.getValue();
    }

    private final boolean hasThemeDrawable(ThemeItem themeItem) {
        if (getOpenThemeDataSource().loadDrawable(themeItem) != null) {
            return true;
        }
        LogTagBuildersKt.info(this, "Theme drawable for page indicator is not exist. Type : " + themeItem);
        return false;
    }

    private final boolean isDarkMode(Context context) {
        return (context.getResources().getConfiguration().uiMode & 48) == 32;
    }

    /* JADX WARN: Code duplicated, block: B:14:0x003d  */
    /* JADX WARN: Code duplicated, block: B:20:0x0071  */
    /* JADX WARN: Code duplicated, block: B:26:0x00a3  */
    /* JADX WARN: Code duplicated, block: B:32:0x00d5  */
    private final void setMarkerDrawables() throws PackageManager.NameNotFoundException {
        boolean zIsDefaultTheme = getOpenThemeDataSource().isDefaultTheme();
        LogTagBuildersKt.info(this, "setMarkerDrawables isDefaultTheme = " + zIsDefaultTheme);
        int i6 = this.currentType;
        if (i6 != 0) {
            if (i6 != 1) {
                if (i6 != 2) {
                    if (i6 != 3) {
                        LogTagBuildersKt.info(this, "Invalid drawable type!!");
                    } else if (zIsDefaultTheme) {
                        Drawable drawable = getResources().getDrawable(R.drawable.homescreen_menu_page_navi_headlines_f);
                        k.l(drawable, "resources.getDrawable(R.…nu_page_navi_headlines_f)");
                        this.activeDrawable = drawable;
                        Drawable drawable2 = getResources().getDrawable(R.drawable.homescreen_menu_page_navi_headlines);
                        k.l(drawable2, "resources.getDrawable(R.…menu_page_navi_headlines)");
                        this.inactiveDrawable = drawable2;
                    } else {
                        ThemeItem themeItem = ThemeItem.HOMESCREEN_MENU_PAGE_NAVI_HEADLINES;
                        if (hasThemeDrawable(themeItem)) {
                            setThemeDrawables(themeItem);
                        } else {
                            Drawable drawable3 = getResources().getDrawable(R.drawable.homescreen_menu_page_navi_headlines_f);
                            k.l(drawable3, "resources.getDrawable(R.…nu_page_navi_headlines_f)");
                            this.activeDrawable = drawable3;
                            Drawable drawable4 = getResources().getDrawable(R.drawable.homescreen_menu_page_navi_headlines);
                            k.l(drawable4, "resources.getDrawable(R.…menu_page_navi_headlines)");
                            this.inactiveDrawable = drawable4;
                        }
                    }
                } else if (zIsDefaultTheme) {
                    Drawable drawable5 = getResources().getDrawable(R.drawable.homescreen_menu_page_navi_plus_f);
                    k.l(drawable5, "resources.getDrawable(R.…en_menu_page_navi_plus_f)");
                    this.activeDrawable = drawable5;
                    Drawable drawable6 = getResources().getDrawable(R.drawable.homescreen_menu_page_navi_plus);
                    k.l(drawable6, "resources.getDrawable(R.…reen_menu_page_navi_plus)");
                    this.inactiveDrawable = drawable6;
                } else {
                    ThemeItem themeItem2 = ThemeItem.HOMESCREEN_MENU_PAGE_NAVI_PLUS;
                    if (hasThemeDrawable(themeItem2)) {
                        setThemeDrawables(themeItem2);
                    } else {
                        Drawable drawable7 = getResources().getDrawable(R.drawable.homescreen_menu_page_navi_plus_f);
                        k.l(drawable7, "resources.getDrawable(R.…en_menu_page_navi_plus_f)");
                        this.activeDrawable = drawable7;
                        Drawable drawable8 = getResources().getDrawable(R.drawable.homescreen_menu_page_navi_plus);
                        k.l(drawable8, "resources.getDrawable(R.…reen_menu_page_navi_plus)");
                        this.inactiveDrawable = drawable8;
                    }
                }
            } else if (zIsDefaultTheme) {
                Drawable drawable9 = getResources().getDrawable(R.drawable.homescreen_menu_page_navi_home_f);
                k.l(drawable9, "resources.getDrawable(R.…en_menu_page_navi_home_f)");
                this.activeDrawable = drawable9;
                Drawable drawable10 = getResources().getDrawable(R.drawable.homescreen_menu_page_navi_home);
                k.l(drawable10, "resources.getDrawable(R.…reen_menu_page_navi_home)");
                this.inactiveDrawable = drawable10;
            } else {
                ThemeItem themeItem3 = ThemeItem.HOMESCREEN_MENU_PAGE_NAVI_HOME;
                if (hasThemeDrawable(themeItem3)) {
                    setThemeDrawables(themeItem3);
                } else {
                    Drawable drawable11 = getResources().getDrawable(R.drawable.homescreen_menu_page_navi_home_f);
                    k.l(drawable11, "resources.getDrawable(R.…en_menu_page_navi_home_f)");
                    this.activeDrawable = drawable11;
                    Drawable drawable12 = getResources().getDrawable(R.drawable.homescreen_menu_page_navi_home);
                    k.l(drawable12, "resources.getDrawable(R.…reen_menu_page_navi_home)");
                    this.inactiveDrawable = drawable12;
                }
            }
        } else if (zIsDefaultTheme) {
            Drawable drawable13 = getResources().getDrawable(R.drawable.homescreen_menu_page_navi_default_f);
            k.l(drawable13, "resources.getDrawable(R.…menu_page_navi_default_f)");
            this.activeDrawable = drawable13;
            Drawable drawable14 = getResources().getDrawable(R.drawable.homescreen_menu_page_navi_default);
            k.l(drawable14, "resources.getDrawable(R.…n_menu_page_navi_default)");
            this.inactiveDrawable = drawable14;
        } else {
            ThemeItem themeItem4 = ThemeItem.HOMESCREEN_MENU_PAGE_NAVI_DEFAULT;
            if (hasThemeDrawable(themeItem4)) {
                setThemeDrawables(themeItem4);
            } else {
                Drawable drawable15 = getResources().getDrawable(R.drawable.homescreen_menu_page_navi_default_f);
                k.l(drawable15, "resources.getDrawable(R.…menu_page_navi_default_f)");
                this.activeDrawable = drawable15;
                Drawable drawable16 = getResources().getDrawable(R.drawable.homescreen_menu_page_navi_default);
                k.l(drawable16, "resources.getDrawable(R.…n_menu_page_navi_default)");
                this.inactiveDrawable = drawable16;
            }
        }
        Drawable[] drawableArr = new Drawable[2];
        Drawable drawable17 = this.inactiveDrawable;
        if (drawable17 == null) {
            k.Z("inactiveDrawable");
            throw null;
        }
        drawableArr[0] = drawable17;
        Drawable drawable18 = this.activeDrawable;
        if (drawable18 == null) {
            k.Z("activeDrawable");
            throw null;
        }
        drawableArr[1] = drawable18;
        TransitionDrawable transitionDrawable = new TransitionDrawable(drawableArr);
        this.transitionDrawable = transitionDrawable;
        ImageView imageView = this.icon;
        if (imageView == null) {
            k.Z(ParserConstants.ATTR_ICON);
            throw null;
        }
        imageView.setImageDrawable(transitionDrawable);
        setContentDescription();
    }

    private final void setThemeDrawables(ThemeItem themeItem) {
        Drawable drawableLoadDrawable = getOpenThemeDataSource().loadDrawable(themeItem);
        if (drawableLoadDrawable != null) {
            this.activeDrawable = drawableLoadDrawable;
            this.inactiveDrawable = drawableLoadDrawable;
        }
    }

    public final void activate(boolean z2) {
        ViewPropertyAnimator viewPropertyAnimatorAlpha;
        ViewPropertyAnimator interpolator;
        ViewPropertyAnimator duration;
        Drawable[] drawableArr = new Drawable[2];
        Drawable drawable = this.inactiveDrawable;
        if (drawable == null) {
            k.Z("inactiveDrawable");
            throw null;
        }
        drawableArr[0] = drawable;
        Drawable drawable2 = this.activeDrawable;
        if (drawable2 == null) {
            k.Z("activeDrawable");
            throw null;
        }
        drawableArr[1] = drawable2;
        TransitionDrawable transitionDrawable = new TransitionDrawable(drawableArr);
        this.transitionDrawable = transitionDrawable;
        ImageView imageView = this.icon;
        if (imageView == null) {
            k.Z(ParserConstants.ATTR_ICON);
            throw null;
        }
        imageView.setImageDrawable(transitionDrawable);
        if (this.isActive || !z2) {
            ImageView imageView2 = this.icon;
            if (imageView2 == null) {
                k.Z(ParserConstants.ATTR_ICON);
                throw null;
            }
            Drawable drawable3 = this.activeDrawable;
            if (drawable3 == null) {
                k.Z("activeDrawable");
                throw null;
            }
            imageView2.setImageDrawable(drawable3);
            ImageView imageView3 = this.icon;
            if (imageView3 == null) {
                k.Z(ParserConstants.ATTR_ICON);
                throw null;
            }
            imageView3.setAlpha(1.0f);
        } else {
            ImageView imageView4 = this.icon;
            if (imageView4 == null) {
                k.Z(ParserConstants.ATTR_ICON);
                throw null;
            }
            ViewPropertyAnimator viewPropertyAnimatorAnimate = imageView4.animate();
            if (viewPropertyAnimatorAnimate != null && (viewPropertyAnimatorAlpha = viewPropertyAnimatorAnimate.alpha(1.0f)) != null && (interpolator = viewPropertyAnimatorAlpha.setInterpolator(SINE_IN_OUT_90)) != null && (duration = interpolator.setDuration(500L)) != null) {
                duration.start();
            }
            TransitionDrawable transitionDrawable2 = this.transitionDrawable;
            if (transitionDrawable2 == null) {
                k.Z("transitionDrawable");
                throw null;
            }
            transitionDrawable2.setCrossFadeEnabled(true);
            TransitionDrawable transitionDrawable3 = this.transitionDrawable;
            if (transitionDrawable3 == null) {
                k.Z("transitionDrawable");
                throw null;
            }
            transitionDrawable3.startTransition(500);
        }
        this.isActive = true;
        setContentDescription();
    }

    public final void changeColor(boolean z2) {
        ImageView imageView = this.icon;
        if (imageView != null) {
            changeImageViewColorFilter(imageView, !z2);
        } else {
            k.Z(ParserConstants.ATTR_ICON);
            throw null;
        }
    }

    public final void changeColorForBg(int i6) {
        LogTagBuildersKt.info(this, "changeColorForBg state : " + i6 + ", darkFont : " + getWhiteBgColorUpdater().getDarkFont().getValue());
        if (i6 != 1 && i6 != 2) {
            if (i6 == 6) {
                changeColorForStackedWidgetBG();
                return;
            }
            switch (i6) {
                case 8:
                    changeColorForOverlayApps();
                    return;
                case 9:
                    break;
                case 10:
                    ImageView imageView = this.icon;
                    if (imageView == null) {
                        k.Z(ParserConstants.ATTR_ICON);
                        throw null;
                    }
                    Context context = getContext();
                    k.l(context, "context");
                    changeImageViewColorFilter(imageView, true ^ isDarkMode(context));
                    return;
                default:
                    changeColorForWhiteBG();
                    return;
            }
        }
        changeColorForDimModeWhiteBG();
    }

    @Override // android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final int getType() {
        return this.currentType;
    }

    public final void inactivate(boolean z2) {
        ViewPropertyAnimator viewPropertyAnimatorAlpha;
        ViewPropertyAnimator interpolator;
        ViewPropertyAnimator duration;
        float f10 = getOpenThemeDataSource().isDefaultTheme() ? MARKER_DEFAULT_THEME_ALPHA : 0.5f;
        Drawable[] drawableArr = new Drawable[2];
        Drawable drawable = this.activeDrawable;
        if (drawable == null) {
            k.Z("activeDrawable");
            throw null;
        }
        drawableArr[0] = drawable;
        Drawable drawable2 = this.inactiveDrawable;
        if (drawable2 == null) {
            k.Z("inactiveDrawable");
            throw null;
        }
        drawableArr[1] = drawable2;
        TransitionDrawable transitionDrawable = new TransitionDrawable(drawableArr);
        this.transitionDrawable = transitionDrawable;
        ImageView imageView = this.icon;
        if (imageView == null) {
            k.Z(ParserConstants.ATTR_ICON);
            throw null;
        }
        imageView.setImageDrawable(transitionDrawable);
        if (this.isActive && z2) {
            ImageView imageView2 = this.icon;
            if (imageView2 == null) {
                k.Z(ParserConstants.ATTR_ICON);
                throw null;
            }
            ViewPropertyAnimator viewPropertyAnimatorAnimate = imageView2.animate();
            if (viewPropertyAnimatorAnimate != null && (viewPropertyAnimatorAlpha = viewPropertyAnimatorAnimate.alpha(f10)) != null && (interpolator = viewPropertyAnimatorAlpha.setInterpolator(SINE_IN_OUT_90)) != null && (duration = interpolator.setDuration(500L)) != null) {
                duration.start();
            }
            TransitionDrawable transitionDrawable2 = this.transitionDrawable;
            if (transitionDrawable2 == null) {
                k.Z("transitionDrawable");
                throw null;
            }
            transitionDrawable2.setCrossFadeEnabled(true);
            TransitionDrawable transitionDrawable3 = this.transitionDrawable;
            if (transitionDrawable3 == null) {
                k.Z("transitionDrawable");
                throw null;
            }
            transitionDrawable3.startTransition(500);
        } else {
            ImageView imageView3 = this.icon;
            if (imageView3 == null) {
                k.Z(ParserConstants.ATTR_ICON);
                throw null;
            }
            Drawable drawable3 = this.inactiveDrawable;
            if (drawable3 == null) {
                k.Z("inactiveDrawable");
                throw null;
            }
            imageView3.setImageDrawable(drawable3);
            ImageView imageView4 = this.icon;
            if (imageView4 == null) {
                k.Z(ParserConstants.ATTR_ICON);
                throw null;
            }
            imageView4.setAlpha(f10);
        }
        this.isActive = false;
        setContentDescription();
    }

    @Override // android.view.View
    public void onFinishInflate() {
        super.onFinishInflate();
        LogTagBuildersKt.info(this, "onFinishInflate set marker");
        View viewFindViewById = findViewById(R.id.icon);
        k.l(viewFindViewById, "findViewById(R.id.icon)");
        this.icon = (ImageView) viewFindViewById;
        Drawable drawable = getResources().getDrawable(R.drawable.homescreen_menu_page_navi_default_f);
        k.l(drawable, "resources.getDrawable(R.…menu_page_navi_default_f)");
        this.activeDrawable = drawable;
        Drawable drawable2 = getResources().getDrawable(R.drawable.homescreen_menu_page_navi_default);
        k.l(drawable2, "resources.getDrawable(R.…n_menu_page_navi_default)");
        this.inactiveDrawable = drawable2;
        inactivate(false);
    }

    @Override // android.widget.FrameLayout, android.view.ViewGroup, android.view.View
    public void onLayout(boolean z2, int i6, int i10, int i11, int i12) {
        PageIndicatorBorderUpdater pageIndicatorBorderUpdater;
        super.onLayout(z2, i6, i10, i11, i12);
        if (!this.isActive || (pageIndicatorBorderUpdater = this.pageIndicatorBorderUpdater) == null) {
            return;
        }
        if (pageIndicatorBorderUpdater != null) {
            pageIndicatorBorderUpdater.refreshPageIndicatorBorder();
        } else {
            k.Z("pageIndicatorBorderUpdater");
            throw null;
        }
    }

    /* JADX WARN: Code duplicated, block: B:13:0x0045  */
    public final void setContentDescription() throws PackageManager.NameNotFoundException {
        String string;
        String string2;
        int i6 = this.currentType;
        if (i6 == 2) {
            string = getResources().getString(R.string.add_page);
            k.l(string, "resources.getString(R.string.add_page)");
        } else if (i6 != 3) {
            String string3 = getResources().getString(R.string.default_scroll_format, Integer.valueOf(this.index), Integer.valueOf(this.size));
            Boolean boolValueOf = Boolean.valueOf(this.isActive);
            if (!boolValueOf.booleanValue()) {
                boolValueOf = null;
            }
            if (boolValueOf != null) {
                boolValueOf.booleanValue();
                string2 = getResources().getString(R.string.selected);
                if (string2 == null) {
                    string2 = getResources().getString(R.string.not_selected);
                }
            } else {
                string2 = getResources().getString(R.string.not_selected);
            }
            string = a.k(string3, " ", string2);
            if (this.currentType == 1) {
                string = a.k(string, ", ", getResources().getString(R.string.default_page));
            }
        } else {
            MinusOnePageUtils.Companion companion = MinusOnePageUtils.Companion;
            Context context = getContext();
            k.l(context, "context");
            string = companion.getMinusOneAppTitle(context);
        }
        setContentDescription(string);
    }

    public final void setMarkerSize(int i6) {
        ImageView imageView = this.icon;
        if (imageView == null) {
            k.Z(ParserConstants.ATTR_ICON);
            throw null;
        }
        ViewGroup.LayoutParams layoutParams = imageView.getLayoutParams();
        k.k(layoutParams, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams");
        FrameLayout.LayoutParams layoutParams2 = (FrameLayout.LayoutParams) layoutParams;
        if (layoutParams2.width != i6) {
            layoutParams2.height = i6;
            layoutParams2.width = i6;
        }
    }

    public final void setRefreshPageIndicatorBorderCallback(PageIndicatorBorderUpdater pageIndicatorBorderUpdater) {
        k.m(pageIndicatorBorderUpdater, "callback");
        this.pageIndicatorBorderUpdater = pageIndicatorBorderUpdater;
    }

    public final void setType(int i6) {
        this.currentType = i6;
        setMarkerDrawables();
    }

    public final void updateContentDescription(int i6, int i10) {
        this.index = i6;
        this.size = i10;
        setContentDescription();
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public PageIndicatorMarker(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0, 4, null);
        k.m(context, "context");
    }

    public /* synthetic */ PageIndicatorMarker(Context context, AttributeSet attributeSet, int i6, int i10, f fVar) {
        this(context, (i10 & 2) != 0 ? null : attributeSet, (i10 & 4) != 0 ? 0 : i6);
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public PageIndicatorMarker(Context context, AttributeSet attributeSet, int i6) {
        super(context, attributeSet, i6);
        k.m(context, "context");
        this.tag = "PageIndicatorMarker";
        this.openThemeDataSource$delegate = k.G(new PageIndicatorMarker$openThemeDataSource$2(context));
        this.whiteBgColorUpdater$delegate = k.G(new PageIndicatorMarker$whiteBgColorUpdater$2(context));
    }
}

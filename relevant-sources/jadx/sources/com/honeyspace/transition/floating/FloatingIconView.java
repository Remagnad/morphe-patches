package com.honeyspace.transition.floating;

import android.animation.Animator;
import android.animation.AnimatorSet;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.LauncherActivityInfo;
import android.content.pm.LauncherApps;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.AdaptiveIconDrawable;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.DrawableWrapper;
import android.os.UserHandle;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.widget.FrameLayout;
import android.widget.ImageView;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.common.utils.IconBaseInfo;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.source.OpenThemeDataSource;
import com.honeyspace.sdk.transition.AnimatableIconView;
import com.honeyspace.sdk.transition.FolderView;
import com.honeyspace.transition.R;
import com.honeyspace.transition.utils.DrawableExKt;
import com.honeyspace.transition.utils.ViewCache;
import f.e;
import gi.k;
import kotlin.jvm.internal.f;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;
import kotlinx.coroutines.flow.StateFlowKt;
import mm.d;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public final class FloatingIconView extends FrameLayout implements Animator.AnimatorListener, ViewTreeObserver.OnGlobalLayoutListener, FloatingView {
    private static final String CAMERA_PACKAGE_NAME = "com.sec.android.app.camera";
    private static final int LIMIT_SHADOW_SIZE = 1000;
    private static final float NO_TARGET_HEIGHT_RATIO = 0.8f;
    private static final float NO_TARGET_ICON_SIZE = 150.0f;
    private static final float NO_TARGET_WIDTH_RATIO = 0.5f;
    public static final float SHAPE_PROGRESS_DURATION = 0.1f;
    private static boolean adaptiveAnimAllowed;
    private static boolean isHorizontalIcon;
    private final MutableStateFlow<RectF> _finalPosition;
    private Animator animator;
    private View btvDrawable;
    private ClipIconView clipIconView;
    private Runnable endRunnable;
    private boolean fakeAdaptiveAnimAllowed;
    private final StateFlow<RectF> finalPosition;
    private boolean isAdaptiveAnim;
    private boolean isOpening;
    private boolean isSuspended;
    private final d openThemeDataSource$delegate;
    private View originalIcon;
    private RectF positionOut;
    private ScreenProfile sp;
    public static final Companion Companion = new Companion(null);
    private static final d viewCache$delegate = k.G(FloatingIconView$Companion$viewCache$2.INSTANCE);

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        private final float getDescendantCoordRelativeToAncestor(View view, View view2, float[] fArr, boolean z2) {
            float scaleX = 1.0f;
            View view3 = view2;
            while (!k.d(view3, view) && view3 != null) {
                if (!k.d(view3, view2)) {
                    offsetPoints(fArr, -view3.getScrollX(), -view3.getScrollY());
                }
                if (!z2) {
                    view3.getMatrix().mapPoints(fArr);
                }
                offsetPoints(fArr, view3.getLeft(), view3.getTop());
                scaleX *= view3.getScaleX();
                if (view3.getParent() instanceof View) {
                    Object parent = view3.getParent();
                    k.k(parent, "null cannot be cast to non-null type android.view.View");
                    view3 = (View) parent;
                } else {
                    view3 = null;
                }
            }
            return scaleX;
        }

        private final Drawable getDrawable(AnimatableIconView animatableIconView, LauncherActivityInfo launcherActivityInfo, Drawable drawable, boolean z2) {
            Drawable drawableCurrentDrawable;
            Drawable.ConstantState constantState;
            if (z2) {
                return animatableIconView.currentDrawable();
            }
            if (animatableIconView.isSuppliedIcon() && (drawableCurrentDrawable = animatableIconView.currentDrawable()) != null && (constantState = drawableCurrentDrawable.getConstantState()) != null) {
                return constantState.newDrawable();
            }
            if (!FloatingIconView.adaptiveAnimAllowed || launcherActivityInfo == null) {
                return drawable;
            }
            Drawable drawableSemGetBadgedIconForIconTray = launcherActivityInfo.semGetBadgedIconForIconTray(IconBaseInfo.INSTANCE.getIconDensity());
            if (drawableSemGetBadgedIconForIconTray != null) {
                return FloatingIconView.Companion.isTooLargeDrawable(drawableSemGetBadgedIconForIconTray) ? animatableIconView.currentDrawable() : drawableSemGetBadgedIconForIconTray;
            }
            return null;
        }

        public static /* synthetic */ Drawable getDrawable$default(Companion companion, AnimatableIconView animatableIconView, LauncherActivityInfo launcherActivityInfo, Drawable drawable, boolean z2, int i6, Object obj) {
            if ((i6 & 8) != 0) {
                z2 = false;
            }
            return companion.getDrawable(animatableIconView, launcherActivityInfo, drawable, z2);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void getFakeFloatingView$lambda$5(FloatingIconView floatingIconView, ViewGroup viewGroup) {
            k.m(floatingIconView, "$view");
            k.m(viewGroup, "$parent");
            floatingIconView.setEndRunnable(null);
            floatingIconView.finish(viewGroup);
        }

        /* JADX INFO: Access modifiers changed from: private */
        /* JADX WARN: Multi-variable type inference failed */
        public static final void getFloatingIconView$lambda$2(FloatingIconView floatingIconView, boolean z2, ViewGroup viewGroup) {
            k.m(floatingIconView, "$view");
            k.m(viewGroup, "$parent");
            floatingIconView.setEndRunnable(null);
            if (!z2) {
                floatingIconView.finish(viewGroup);
                return;
            }
            View view = floatingIconView.originalIcon;
            if (view != 0) {
                if (view instanceof AnimatableIconView) {
                    ((AnimatableIconView) view).setIconVisible(true);
                } else {
                    view.setVisibility(0);
                }
            }
            floatingIconView.finish(viewGroup);
        }

        private final Rect getIconLocationViaSize(View view, int i6) {
            if (FloatingIconView.isHorizontalIcon) {
                int height = (view.getHeight() - i6) / 2;
                int paddingLeft = view.getPaddingLeft();
                return new Rect(paddingLeft, height, paddingLeft + i6, i6 + height);
            }
            int height2 = (view.getHeight() - i6) / 2;
            int width = (view.getWidth() - i6) / 2;
            Rect rect = new Rect(width, height2, width + i6, i6 + height2);
            rect.offsetTo(rect.left, view.getPaddingTop());
            return rect;
        }

        private final int getIconOffset(Drawable drawable, RectF rectF) {
            if (!(drawable instanceof AdaptiveIconDrawable)) {
                return 0;
            }
            Rect rect = new Rect(0, 0, (int) rectF.width(), (int) rectF.height());
            rect.inset((int) (AdaptiveIconDrawable.getExtraInsetFraction() * (-rect.width())), (int) (AdaptiveIconDrawable.getExtraInsetFraction() * (-rect.height())));
            return rect.left;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final void getLocationBoundsForView(View view, View view2, boolean z2, RectF rectF, int i6) {
            Rect iconLocationViaSize = getIconLocationViaSize(view2, i6);
            float[] fArr = {iconLocationViaSize.left, iconLocationViaSize.top, iconLocationViaSize.right, iconLocationViaSize.bottom};
            getDescendantCoordRelativeToAncestor(view, view2, fArr, !z2);
            rectF.set(Math.min(fArr[0], fArr[2]), Math.min(fArr[1], fArr[3]), Math.max(fArr[0], fArr[2]), Math.max(fArr[1], fArr[3]));
        }

        private final Drawable getTargetIconDrawable(AnimatableIconView animatableIconView, LauncherActivityInfo launcherActivityInfo, Drawable drawable, Intent intent, boolean z2) {
            Drawable drawable2 = getDrawable(animatableIconView, launcherActivityInfo, drawable, z2);
            if (drawable2 instanceof DrawableWrapper) {
                drawable2 = ((DrawableWrapper) drawable2).getDrawable();
            }
            if ((drawable2 instanceof BitmapDrawable) || intent == null || !animatableIconView.isBadgeDecoratedIcon(intent)) {
                return drawable2 instanceof AdaptiveIconDrawable ? DrawableExKt.asFastAnimationDrawable((AdaptiveIconDrawable) drawable2) : drawable2;
            }
            return animatableIconView.currentDrawable();
        }

        public static /* synthetic */ Drawable getTargetIconDrawable$default(Companion companion, AnimatableIconView animatableIconView, LauncherActivityInfo launcherActivityInfo, Drawable drawable, Intent intent, boolean z2, int i6, Object obj) {
            if ((i6 & 16) != 0) {
                z2 = false;
            }
            return companion.getTargetIconDrawable(animatableIconView, launcherActivityInfo, drawable, intent, z2);
        }

        private final boolean isTooLargeDrawable(Drawable drawable) {
            int intrinsicHeight = drawable.getIntrinsicHeight();
            return intrinsicHeight <= 0 || intrinsicHeight > 1000;
        }

        private final void offsetPoints(float[] fArr, float f10, float f11) {
            for (int i6 = 0; i6 < fArr.length; i6 += 2) {
                fArr[i6] = fArr[i6] + f10;
                int i10 = i6 + 1;
                fArr[i10] = fArr[i10] + f11;
            }
        }

        public final void clear() {
            getViewCache().clear();
        }

        public final FloatingIconView getFakeFloatingView(View view, RectF rectF) {
            k.m(view, ParserConstants.ATTR_SCREEN);
            k.m(rectF, "positionOut");
            ViewGroup viewGroup = (ViewGroup) view;
            ViewCache viewCache = getViewCache();
            int i6 = R.layout.floating_icon_view;
            Context context = viewGroup.getContext();
            k.l(context, "screen.context");
            FloatingIconView floatingIconView = (FloatingIconView) ViewCache.getView$default(viewCache, i6, ContextExtensionKt.getHomeContext(context), viewGroup, false, 8, null);
            floatingIconView.recycle();
            floatingIconView.sp = new ScreenProfile(viewGroup.getWidth(), viewGroup.getHeight(), viewGroup.getWidth() > viewGroup.getHeight(), Math.max(viewGroup.getWidth(), viewGroup.getHeight()) / Math.min(viewGroup.getWidth(), viewGroup.getHeight()));
            ClipIconView clipIconView = floatingIconView.clipIconView;
            if (clipIconView == null) {
                k.Z("clipIconView");
                throw null;
            }
            ScreenProfile screenProfile = floatingIconView.sp;
            if (screenProfile == null) {
                k.Z("sp");
                throw null;
            }
            clipIconView.init(screenProfile);
            floatingIconView.isOpening = false;
            rectF.set((viewGroup.getWidth() * 0.5f) - 75.0f, (viewGroup.getHeight() * 0.8f) - 75.0f, (viewGroup.getWidth() * 0.5f) + 75.0f, (viewGroup.getHeight() * 0.8f) + 75.0f);
            floatingIconView.positionOut = rectF;
            floatingIconView.setVisibility(4);
            viewGroup.addView(floatingIconView);
            floatingIconView.setEndRunnable(new e(21, floatingIconView, viewGroup));
            floatingIconView.setVisibility(0);
            BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(floatingIconView), null, null, new FloatingIconView$Companion$getFakeFloatingView$2(floatingIconView, rectF, null), 3, null);
            return floatingIconView;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public final FloatingIconView getFloatingIconView(View view, Drawable drawable, int i6, View view2, Intent intent, UserHandle userHandle, final boolean z2, RectF rectF, boolean z3, boolean z9) {
            LauncherActivityInfo launcherActivityInfo;
            LauncherActivityInfo launcherActivityInfoResolveActivity;
            k.m(view, "originalView");
            k.m(view2, ParserConstants.ATTR_SCREEN);
            k.m(rectF, "positionOut");
            final ViewGroup viewGroup = (ViewGroup) view2;
            ViewCache viewCache = getViewCache();
            int i10 = R.layout.floating_icon_view;
            Context context = view.getContext();
            k.l(context, "originalView.context");
            final FloatingIconView floatingIconView = (FloatingIconView) ViewCache.getView$default(viewCache, i10, ContextExtensionKt.getHomeContext(context), viewGroup, false, 8, null);
            floatingIconView.recycle();
            floatingIconView.sp = new ScreenProfile(viewGroup.getWidth(), viewGroup.getHeight(), viewGroup.getWidth() > viewGroup.getHeight(), Math.max(viewGroup.getWidth(), viewGroup.getHeight()) / Math.min(viewGroup.getWidth(), viewGroup.getHeight()));
            ClipIconView clipIconView = floatingIconView.clipIconView;
            if (clipIconView == null) {
                k.Z("clipIconView");
                throw null;
            }
            ScreenProfile screenProfile = floatingIconView.sp;
            if (screenProfile == null) {
                k.Z("sp");
                throw null;
            }
            clipIconView.init(screenProfile);
            FloatingIconView.isHorizontalIcon = view instanceof AnimatableIconView ? ((AnimatableIconView) view).getHorizontalStyle() : false;
            floatingIconView.isOpening = z3;
            floatingIconView.originalIcon = view;
            floatingIconView.positionOut = rectF;
            floatingIconView.setFakeAdaptiveAnimAllowed(view, intent != null ? intent.getComponent() : null);
            floatingIconView.matchPositionOf(viewGroup, view, z3, rectF, i6);
            floatingIconView.setVisibility(4);
            floatingIconView.setAlpha(0.0f);
            viewGroup.addView(floatingIconView);
            floatingIconView.setEndRunnable(new Runnable() { // from class: com.honeyspace.transition.floating.a
                @Override // java.lang.Runnable
                public final void run() {
                    FloatingIconView.Companion.getFloatingIconView$lambda$2(floatingIconView, z2, viewGroup);
                }
            });
            if (!FloatingIconView.adaptiveAnimAllowed || userHandle == null || (launcherActivityInfoResolveActivity = ((LauncherApps) view.getContext().getSystemService(LauncherApps.class)).resolveActivity(intent, userHandle)) == null) {
                launcherActivityInfo = null;
            } else {
                floatingIconView.isSuspended = (launcherActivityInfoResolveActivity.getApplicationInfo().flags & 1073741824) != 0;
                launcherActivityInfo = launcherActivityInfoResolveActivity;
            }
            AnimatableIconView animatableIconView = (AnimatableIconView) view;
            Drawable targetIconDrawable = getTargetIconDrawable(animatableIconView, launcherActivityInfo, drawable, intent, z9);
            floatingIconView.setIsAdaptiveAnim((targetIconDrawable instanceof AdaptiveIconDrawable) && FloatingIconView.adaptiveAnimAllowed);
            floatingIconView.setIcon(targetIconDrawable, getIconOffset(targetIconDrawable, rectF), animatableIconView);
            floatingIconView.setVisibility(0);
            View view3 = floatingIconView.originalIcon;
            if (view3 != 0) {
                if (z3 && z2 && (view3 instanceof AnimatableIconView)) {
                    ((AnimatableIconView) view3).forceHideBadge();
                }
                if (!z3 && z2 && !floatingIconView.isSuspended) {
                    if (view3 instanceof AnimatableIconView) {
                        ((AnimatableIconView) view3).setIconVisible(false);
                    } else {
                        view3.setVisibility(4);
                    }
                }
            }
            BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(floatingIconView), null, null, new FloatingIconView$Companion$getFloatingIconView$4(floatingIconView, rectF, view, viewGroup, z3, i6, null), 3, null);
            return floatingIconView;
        }

        public final ViewCache getViewCache() {
            return (ViewCache) FloatingIconView.viewCache$delegate.getValue();
        }

        public final void preLoadIconView(Context context, ViewGroup viewGroup) {
            k.m(context, "context");
            k.m(viewGroup, "parent");
            ViewCache viewCache = getViewCache();
            int i6 = R.layout.floating_icon_view;
            getViewCache().recycleView(i6, (FloatingIconView) viewCache.getView(i6, context, viewGroup, true));
        }

        public final void setAdaptiveAnimAllowed(boolean z2) {
            FloatingIconView.adaptiveAnimAllowed = z2;
        }
    }

    public static final class ScreenProfile {
        private final float aspectRatio;
        private final int height;
        private final boolean isLandscape;
        private final int width;

        public ScreenProfile(int i6, int i10, boolean z2, float f10) {
            this.width = i6;
            this.height = i10;
            this.isLandscape = z2;
            this.aspectRatio = f10;
        }

        public static /* synthetic */ ScreenProfile copy$default(ScreenProfile screenProfile, int i6, int i10, boolean z2, float f10, int i11, Object obj) {
            if ((i11 & 1) != 0) {
                i6 = screenProfile.width;
            }
            if ((i11 & 2) != 0) {
                i10 = screenProfile.height;
            }
            if ((i11 & 4) != 0) {
                z2 = screenProfile.isLandscape;
            }
            if ((i11 & 8) != 0) {
                f10 = screenProfile.aspectRatio;
            }
            return screenProfile.copy(i6, i10, z2, f10);
        }

        public final int component1() {
            return this.width;
        }

        public final int component2() {
            return this.height;
        }

        public final boolean component3() {
            return this.isLandscape;
        }

        public final float component4() {
            return this.aspectRatio;
        }

        public final ScreenProfile copy(int i6, int i10, boolean z2, float f10) {
            return new ScreenProfile(i6, i10, z2, f10);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof ScreenProfile)) {
                return false;
            }
            ScreenProfile screenProfile = (ScreenProfile) obj;
            return this.width == screenProfile.width && this.height == screenProfile.height && this.isLandscape == screenProfile.isLandscape && Float.compare(this.aspectRatio, screenProfile.aspectRatio) == 0;
        }

        public final float getAspectRatio() {
            return this.aspectRatio;
        }

        public final int getHeight() {
            return this.height;
        }

        public final int getWidth() {
            return this.width;
        }

        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r0v4, types: [int] */
        /* JADX WARN: Type inference failed for: r1v2, types: [int] */
        /* JADX WARN: Type inference failed for: r1v3 */
        /* JADX WARN: Type inference failed for: r1v4 */
        public int hashCode() {
            int iE = i4.e.e(this.height, Integer.hashCode(this.width) * 31, 31);
            boolean z2 = this.isLandscape;
            ?? r10 = z2;
            if (z2) {
                r10 = 1;
            }
            return Float.hashCode(this.aspectRatio) + ((iE + r10) * 31);
        }

        public final boolean isLandscape() {
            return this.isLandscape;
        }

        public String toString() {
            int i6 = this.width;
            int i10 = this.height;
            boolean z2 = this.isLandscape;
            float f10 = this.aspectRatio;
            StringBuilder sbS = android.support.v4.media.e.s("ScreenProfile(width=", i6, ", height=", i10, ", isLandscape=");
            sbS.append(z2);
            sbS.append(", aspectRatio=");
            sbS.append(f10);
            sbS.append(")");
            return sbS.toString();
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public FloatingIconView(Context context, AttributeSet attributeSet, int i6) {
        super(context, attributeSet, i6);
        k.m(context, "context");
        k.m(attributeSet, "attrs");
        this.openThemeDataSource$delegate = k.G(new FloatingIconView$openThemeDataSource$2(context));
        MutableStateFlow<RectF> MutableStateFlow = StateFlowKt.MutableStateFlow(new RectF());
        this._finalPosition = MutableStateFlow;
        this.finalPosition = FlowKt.asStateFlow(MutableStateFlow);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void finish(ViewGroup viewGroup) {
        viewGroup.removeView(this);
        recycle();
        Companion.getViewCache().recycleView(R.layout.floating_icon_view, this);
    }

    private final OpenThemeDataSource getOpenThemeDataSource() {
        return (OpenThemeDataSource) this.openThemeDataSource$delegate.getValue();
    }

    private final boolean isFakeAdaptiveExceptionalApp(ComponentName componentName) {
        String packageName;
        if (componentName == null || (packageName = componentName.getPackageName()) == null) {
            return false;
        }
        return k.d(packageName, CAMERA_PACKAGE_NAME);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void matchPositionOf(View view, View view2, boolean z2, RectF rectF, int i6) {
        Companion.getLocationBoundsForView(view, view2, z2, rectF, i6);
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(tm.a.m0(rectF.width()), tm.a.m0(rectF.height()));
        updatePosition(rectF, layoutParams);
        setLayoutParams(layoutParams);
        ClipIconView clipIconView = this.clipIconView;
        if (clipIconView == null) {
            k.Z("clipIconView");
            throw null;
        }
        clipIconView.setLayoutParams(new FrameLayout.LayoutParams(layoutParams.width, layoutParams.height, 3));
        View view3 = this.btvDrawable;
        if (view3 != null) {
            view3.setLayoutParams(new FrameLayout.LayoutParams(layoutParams.width, layoutParams.height, 3));
        } else {
            k.Z("btvDrawable");
            throw null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void recycle() {
        this.positionOut = null;
        this.originalIcon = null;
        this.isOpening = false;
        this.endRunnable = null;
        ClipIconView clipIconView = this.clipIconView;
        if (clipIconView == null) {
            k.Z("clipIconView");
            throw null;
        }
        clipIconView.recycle();
        View view = this.btvDrawable;
        if (view == null) {
            k.Z("btvDrawable");
            throw null;
        }
        view.setBackground(null);
        this.sp = new ScreenProfile(0, 0, false, 0.0f);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void setFakeAdaptiveAnimAllowed(View view, ComponentName componentName) {
        this.fakeAdaptiveAnimAllowed = adaptiveAnimAllowed && !isFakeAdaptiveExceptionalApp(componentName) && !(view instanceof FolderView) && getOpenThemeDataSource().isDefaultIconTheme();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void setIcon(Drawable drawable, int i6, AnimatableIconView animatableIconView) {
        ViewGroup.LayoutParams layoutParams = getLayoutParams();
        k.k(layoutParams, "null cannot be cast to non-null type android.view.ViewGroup.MarginLayoutParams");
        ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) layoutParams;
        ClipIconView clipIconView = this.clipIconView;
        if (clipIconView == null) {
            k.Z("clipIconView");
            throw null;
        }
        clipIconView.setIcon(drawable, i6, marginLayoutParams, this.isOpening, this.isAdaptiveAnim, this.fakeAdaptiveAnimAllowed, animatableIconView.isSuppliedIcon());
        if (this.isAdaptiveAnim || this.fakeAdaptiveAnimAllowed) {
            ScreenProfile screenProfile = this.sp;
            if (screenProfile == null) {
                k.Z("sp");
                throw null;
            }
            float aspectRatio = screenProfile.getAspectRatio();
            ScreenProfile screenProfile2 = this.sp;
            if (screenProfile2 == null) {
                k.Z("sp");
                throw null;
            }
            if (screenProfile2.isLandscape()) {
                marginLayoutParams.width = Math.max(marginLayoutParams.width, (int) (marginLayoutParams.height * aspectRatio));
            } else {
                marginLayoutParams.height = Math.max(marginLayoutParams.height, (int) (marginLayoutParams.width * aspectRatio));
            }
            setLayoutParams(marginLayoutParams);
            ClipIconView clipIconView2 = this.clipIconView;
            if (clipIconView2 == null) {
                k.Z("clipIconView");
                throw null;
            }
            ViewGroup.LayoutParams layoutParams2 = clipIconView2.getLayoutParams();
            k.k(layoutParams2, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams");
            FrameLayout.LayoutParams layoutParams3 = (FrameLayout.LayoutParams) layoutParams2;
            layoutParams3.width = marginLayoutParams.width;
            layoutParams3.height = marginLayoutParams.height;
            ClipIconView clipIconView3 = this.clipIconView;
            if (clipIconView3 == null) {
                k.Z("clipIconView");
                throw null;
            }
            clipIconView3.setLayoutParams(layoutParams3);
        }
        setOriginalDrawableBackground(animatableIconView.currentDrawable());
        invalidate();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void setIsAdaptiveAnim(boolean z2) {
        this.isAdaptiveAnim = z2;
    }

    private final void setOriginalDrawableBackground(Drawable drawable) {
        if (this.isOpening) {
            return;
        }
        View view = this.btvDrawable;
        if (view != null) {
            view.setBackground(drawable);
        } else {
            k.Z("btvDrawable");
            throw null;
        }
    }

    private final void updatePosition(RectF rectF, FrameLayout.LayoutParams layoutParams) {
        RectF rectF2 = this.positionOut;
        if (rectF2 != null) {
            rectF2.set(rectF);
        }
        layoutParams.topMargin = tm.a.m0(rectF.top);
        layoutParams.setMarginStart(tm.a.m0(rectF.left));
        int i6 = layoutParams.leftMargin;
        int i10 = layoutParams.topMargin;
        layout(i6, i10, layoutParams.width + i6, layoutParams.height + i10);
    }

    @Override // com.honeyspace.transition.floating.FloatingView
    public void fastFinish() {
        Runnable runnable = this.endRunnable;
        if (runnable != null) {
            runnable.run();
        }
        this.endRunnable = null;
    }

    public final Runnable getEndRunnable() {
        return this.endRunnable;
    }

    public final StateFlow<RectF> getFinalPosition() {
        return this.finalPosition;
    }

    public final boolean isAdaptiveAnim() {
        return this.isAdaptiveAnim;
    }

    public final boolean isFakeAdaptiveAnimAllowed() {
        return this.fakeAdaptiveAnimAllowed;
    }

    public final boolean isSuspended() {
        return this.isSuspended;
    }

    @Override // android.animation.Animator.AnimatorListener
    public void onAnimationCancel(Animator animator) {
        k.m(animator, "p0");
    }

    @Override // android.animation.Animator.AnimatorListener
    public void onAnimationEnd(Animator animator) {
        n nVar;
        k.m(animator, "p0");
        if (!(animator instanceof AnimatorSet) && !k.d(animator, this.animator)) {
            ClipIconView clipIconView = this.clipIconView;
            if (clipIconView != null) {
                clipIconView.endReveal();
                return;
            } else {
                k.Z("clipIconView");
                throw null;
            }
        }
        this.animator = null;
        Runnable runnable = this.endRunnable;
        if (runnable != null) {
            runnable.run();
            nVar = n.f17980a;
        } else {
            nVar = null;
        }
        if (nVar == null) {
            ClipIconView clipIconView2 = this.clipIconView;
            if (clipIconView2 != null) {
                clipIconView2.endReveal();
            } else {
                k.Z("clipIconView");
                throw null;
            }
        }
    }

    @Override // android.animation.Animator.AnimatorListener
    public void onAnimationRepeat(Animator animator) {
        k.m(animator, "p0");
    }

    @Override // android.animation.Animator.AnimatorListener
    public void onAnimationStart(Animator animator) {
        k.m(animator, "p0");
        this.animator = animator;
        setVisibility(0);
    }

    @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
    public void onGlobalLayout() {
    }

    public final void setEndRunnable(Runnable runnable) {
        this.endRunnable = runnable;
    }

    @Override // com.honeyspace.transition.floating.FloatingView
    public void setPositionOffsetY(float f10) {
    }

    public final void update(float f10, RectF rectF, float f11, float f12, float f13, boolean z2) {
        k.m(rectF, "rect");
        setAlpha(f10);
        ClipIconView clipIconView = this.clipIconView;
        if (clipIconView != null) {
            clipIconView.update(rectF, f11, f12, f13, z2, this);
        } else {
            k.Z("clipIconView");
            throw null;
        }
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public FloatingIconView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
        k.m(context, "context");
        k.m(attributeSet, "attrs");
        this.clipIconView = new ClipIconView(context, attributeSet, 0, 4, null);
        ImageView imageView = new ImageView(context, attributeSet);
        this.btvDrawable = imageView;
        addView(imageView);
        ClipIconView clipIconView = this.clipIconView;
        if (clipIconView != null) {
            addView(clipIconView);
            setWillNotDraw(false);
        } else {
            k.Z("clipIconView");
            throw null;
        }
    }
}

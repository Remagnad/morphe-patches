package com.android.systemui.animation;

import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Insets;
import android.graphics.Matrix;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.InsetDrawable;
import android.graphics.drawable.LayerDrawable;
import android.graphics.drawable.StateListDrawable;
import android.util.Log;
import android.view.GhostView;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewGroupOverlay;
import android.widget.FrameLayout;
import com.android.internal.jank.InteractionJankMonitor;
import com.samsung.android.sdk.cover.ScoverState;
import gi.k;
import java.util.LinkedList;
import kotlin.jvm.internal.f;
import mm.d;
import tm.a;

/* JADX INFO: loaded from: classes.dex */
public class GhostedViewLaunchAnimatorController implements ActivityLaunchAnimator.Controller {
    private static final int CORNER_RADIUS_BOTTOM_INDEX = 4;
    private static final int CORNER_RADIUS_TOP_INDEX = 0;
    public static final Companion Companion = new Companion(null);
    private final Drawable background;
    private WrappedDrawable backgroundDrawable;
    private final d backgroundInsets$delegate;
    private FrameLayout backgroundView;
    private final Integer cujType;
    private GhostView ghostView;
    private final Matrix ghostViewMatrix;
    private final View ghostedView;
    private final int[] ghostedViewLocation;
    private final LaunchAnimator.State ghostedViewState;
    private final float[] initialGhostViewMatrixValues;
    private InteractionJankMonitor interactionJankMonitor;
    private ViewGroup launchContainer;
    private final int[] launchContainerLocation;
    private int startBackgroundAlpha;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public final GradientDrawable findGradientDrawable(Drawable drawable) {
            k.m(drawable, "drawable");
            if (drawable instanceof GradientDrawable) {
                return (GradientDrawable) drawable;
            }
            if (drawable instanceof InsetDrawable) {
                Drawable drawable2 = ((InsetDrawable) drawable).getDrawable();
                if (drawable2 != null) {
                    return GhostedViewLaunchAnimatorController.Companion.findGradientDrawable(drawable2);
                }
                return null;
            }
            if (drawable instanceof LayerDrawable) {
                LayerDrawable layerDrawable = (LayerDrawable) drawable;
                int numberOfLayers = layerDrawable.getNumberOfLayers();
                for (int i6 = 0; i6 < numberOfLayers; i6++) {
                    Drawable drawable3 = layerDrawable.getDrawable(i6);
                    if (drawable3 instanceof GradientDrawable) {
                        return (GradientDrawable) drawable3;
                    }
                }
            }
            if (!(drawable instanceof StateListDrawable)) {
                return null;
            }
            Drawable current = ((StateListDrawable) drawable).getCurrent();
            k.l(current, "drawable.current");
            return findGradientDrawable(current);
        }
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public GhostedViewLaunchAnimatorController(View view) {
        this(view, null, null, 6, null);
        k.m(view, "ghostedView");
    }

    private static final Drawable _init_$findBackground(View view) {
        if (view.getBackground() != null) {
            return view.getBackground();
        }
        LinkedList linkedList = new LinkedList();
        linkedList.add(view);
        while (!linkedList.isEmpty()) {
            View view2 = (View) linkedList.removeFirst();
            if (view2.getBackground() != null) {
                return view2.getBackground();
            }
            if (view2 instanceof ViewGroup) {
                ViewGroup viewGroup = (ViewGroup) view2;
                int childCount = viewGroup.getChildCount();
                for (int i6 = 0; i6 < childCount; i6++) {
                    linkedList.add(viewGroup.getChildAt(i6));
                }
            }
        }
        return null;
    }

    private final Insets getBackgroundInsets() {
        return (Insets) this.backgroundInsets$delegate.getValue();
    }

    private final ViewGroupOverlay getLaunchContainerOverlay() {
        ViewGroupOverlay overlay = getLaunchContainer().getOverlay();
        k.l(overlay, "launchContainer.overlay");
        return overlay;
    }

    @Override // com.android.systemui.animation.LaunchAnimator.Controller
    public LaunchAnimator.State createAnimatorState() {
        LaunchAnimator.State state = new LaunchAnimator.State(0, 0, 0, 0, getCurrentTopCornerRadius(), getCurrentBottomCornerRadius(), 15, null);
        fillGhostedViewState(state);
        return state;
    }

    public final void fillGhostedViewState(LaunchAnimator.State state) {
        k.m(state, "state");
        this.ghostedView.getLocationOnScreen(this.ghostedViewLocation);
        Insets backgroundInsets = getBackgroundInsets();
        state.setTop(this.ghostedViewLocation[1] + backgroundInsets.top);
        state.setBottom((a.m0(this.ghostedView.getScaleY() * this.ghostedView.getHeight()) + this.ghostedViewLocation[1]) - backgroundInsets.bottom);
        state.setLeft(this.ghostedViewLocation[0] + backgroundInsets.left);
        state.setRight((a.m0(this.ghostedView.getScaleX() * this.ghostedView.getWidth()) + this.ghostedViewLocation[0]) - backgroundInsets.right);
    }

    public float getCurrentBottomCornerRadius() {
        GradientDrawable gradientDrawableFindGradientDrawable;
        Drawable drawable = this.background;
        if (drawable == null || (gradientDrawableFindGradientDrawable = Companion.findGradientDrawable(drawable)) == null) {
            return 0.0f;
        }
        float[] cornerRadii = gradientDrawableFindGradientDrawable.getCornerRadii();
        return this.ghostedView.getScaleX() * (cornerRadii != null ? cornerRadii[4] : gradientDrawableFindGradientDrawable.getCornerRadius());
    }

    public float getCurrentTopCornerRadius() {
        GradientDrawable gradientDrawableFindGradientDrawable;
        Drawable drawable = this.background;
        if (drawable == null || (gradientDrawableFindGradientDrawable = Companion.findGradientDrawable(drawable)) == null) {
            return 0.0f;
        }
        float[] cornerRadii = gradientDrawableFindGradientDrawable.getCornerRadii();
        return this.ghostedView.getScaleX() * (cornerRadii != null ? cornerRadii[0] : gradientDrawableFindGradientDrawable.getCornerRadius());
    }

    @Override // com.android.systemui.animation.LaunchAnimator.Controller
    public ViewGroup getLaunchContainer() {
        return this.launchContainer;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.android.systemui.animation.LaunchAnimator.Controller
    public void onLaunchAnimationEnd(boolean z2) {
        if (this.ghostView == null) {
            return;
        }
        Integer num = this.cujType;
        if (num != null) {
            this.interactionJankMonitor.end(num.intValue());
        }
        WrappedDrawable wrappedDrawable = this.backgroundDrawable;
        Drawable wrapped = wrappedDrawable != null ? wrappedDrawable.getWrapped() : null;
        if (wrapped != null) {
            wrapped.setAlpha(this.startBackgroundAlpha);
        }
        GhostView.removeGhost(this.ghostedView);
        getLaunchContainerOverlay().remove(this.backgroundView);
        View view = this.ghostedView;
        if (view instanceof LaunchableView) {
            ((LaunchableView) view).setShouldBlockVisibilityChanges(false);
            return;
        }
        view.setVisibility(4);
        this.ghostedView.setVisibility(0);
        this.ghostedView.invalidate();
    }

    @Override // com.android.systemui.animation.LaunchAnimator.Controller
    public void onLaunchAnimationProgress(LaunchAnimator.State state, float f10, float f11) {
        k.m(state, "state");
        GhostView ghostView = this.ghostView;
        if (ghostView == null) {
            return;
        }
        FrameLayout frameLayout = this.backgroundView;
        k.j(frameLayout);
        if (!state.getVisible() || !this.ghostedView.isAttachedToWindow()) {
            if (ghostView.getVisibility() == 0) {
                ghostView.setVisibility(4);
                this.ghostedView.setTransitionVisibility(4);
                frameLayout.setVisibility(4);
                return;
            }
            return;
        }
        if (ghostView.getVisibility() == 4) {
            ghostView.setVisibility(0);
            frameLayout.setVisibility(0);
        }
        fillGhostedViewState(this.ghostedViewState);
        int left = state.getLeft() - this.ghostedViewState.getLeft();
        int right = state.getRight() - this.ghostedViewState.getRight();
        int top = state.getTop() - this.ghostedViewState.getTop();
        int bottom = state.getBottom() - this.ghostedViewState.getBottom();
        float fMin = Math.min(state.getWidth() / this.ghostedViewState.getWidth(), state.getHeight() / this.ghostedViewState.getHeight());
        if (this.ghostedView.getParent() instanceof ViewGroup) {
            GhostView.calculateMatrix(this.ghostedView, getLaunchContainer(), this.ghostViewMatrix);
        }
        getLaunchContainer().getLocationOnScreen(this.launchContainerLocation);
        this.ghostViewMatrix.postScale(fMin, fMin, this.ghostedViewState.getCenterX() - this.launchContainerLocation[0], this.ghostedViewState.getCenterY() - this.launchContainerLocation[1]);
        this.ghostViewMatrix.postTranslate((left + right) / 2.0f, (top + bottom) / 2.0f);
        ghostView.setAnimationMatrix(this.ghostViewMatrix);
        Insets backgroundInsets = getBackgroundInsets();
        int top2 = state.getTop() - backgroundInsets.top;
        int left2 = state.getLeft() - backgroundInsets.left;
        int right2 = state.getRight() + backgroundInsets.right;
        int bottom2 = state.getBottom() + backgroundInsets.bottom;
        frameLayout.setTop(top2 - this.launchContainerLocation[1]);
        frameLayout.setBottom(bottom2 - this.launchContainerLocation[1]);
        frameLayout.setLeft(left2 - this.launchContainerLocation[0]);
        frameLayout.setRight(right2 - this.launchContainerLocation[0]);
        WrappedDrawable wrappedDrawable = this.backgroundDrawable;
        k.j(wrappedDrawable);
        Drawable wrapped = wrappedDrawable.getWrapped();
        if (wrapped != null) {
            setBackgroundCornerRadius(wrapped, state.getTopCornerRadius(), state.getBottomCornerRadius());
        }
    }

    @Override // com.android.systemui.animation.LaunchAnimator.Controller
    public void onLaunchAnimationStart(boolean z2) {
        Matrix animationMatrix;
        if (!(this.ghostedView.getParent() instanceof ViewGroup)) {
            Log.w("GhostedViewLaunchAnimatorController", "Skipping animation as ghostedView is not attached to a ViewGroup");
            return;
        }
        this.backgroundView = new FrameLayout(getLaunchContainer().getContext());
        getLaunchContainerOverlay().add(this.backgroundView);
        Drawable drawable = this.background;
        this.startBackgroundAlpha = drawable != null ? drawable.getAlpha() : ScoverState.TYPE_NFC_SMART_COVER;
        WrappedDrawable wrappedDrawable = new WrappedDrawable(this.background);
        this.backgroundDrawable = wrappedDrawable;
        FrameLayout frameLayout = this.backgroundView;
        if (frameLayout != null) {
            frameLayout.setBackground(wrappedDrawable);
        }
        KeyEvent.Callback callback = this.ghostedView;
        LaunchableView launchableView = callback instanceof LaunchableView ? (LaunchableView) callback : null;
        if (launchableView != null) {
            launchableView.setShouldBlockVisibilityChanges(true);
        }
        GhostView ghostViewAddGhost = GhostView.addGhost(this.ghostedView, getLaunchContainer());
        this.ghostView = ghostViewAddGhost;
        if (ghostViewAddGhost == null || (animationMatrix = ghostViewAddGhost.getAnimationMatrix()) == null) {
            animationMatrix = Matrix.IDENTITY_MATRIX;
        }
        animationMatrix.getValues(this.initialGhostViewMatrixValues);
        Integer num = this.cujType;
        if (num != null) {
            this.interactionJankMonitor.begin(this.ghostedView, num.intValue());
        }
    }

    public void setBackgroundCornerRadius(Drawable drawable, float f10, float f11) {
        k.m(drawable, "background");
        WrappedDrawable wrappedDrawable = this.backgroundDrawable;
        if (wrappedDrawable != null) {
            wrappedDrawable.setBackgroundRadius(f10, f11);
        }
    }

    @Override // com.android.systemui.animation.LaunchAnimator.Controller
    public void setLaunchContainer(ViewGroup viewGroup) {
        k.m(viewGroup, "<set-?>");
        this.launchContainer = viewGroup;
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public GhostedViewLaunchAnimatorController(View view, Integer num) {
        this(view, num, null, 4, null);
        k.m(view, "ghostedView");
    }

    public static final class WrappedDrawable extends Drawable {
        private float[] cornerRadii;
        private int currentAlpha = ScoverState.TYPE_NFC_SMART_COVER;
        private Rect previousBounds = new Rect();
        private float[] previousCornerRadii;
        private final Drawable wrapped;

        public WrappedDrawable(Drawable drawable) {
            this.wrapped = drawable;
            float[] fArr = new float[8];
            for (int i6 = 0; i6 < 8; i6++) {
                fArr[i6] = -1.0f;
            }
            this.cornerRadii = fArr;
            this.previousCornerRadii = new float[8];
        }

        private final void applyBackgroundRadii() {
            Drawable drawable;
            if (this.cornerRadii[0] < 0.0f || (drawable = this.wrapped) == null) {
                return;
            }
            savePreviousBackgroundRadii(drawable);
            applyBackgroundRadii(this.wrapped, this.cornerRadii);
        }

        private final void restoreBackgroundRadii() {
            Drawable drawable;
            if (this.cornerRadii[0] < 0.0f || (drawable = this.wrapped) == null) {
                return;
            }
            applyBackgroundRadii(drawable, this.previousCornerRadii);
        }

        private final void savePreviousBackgroundRadii(Drawable drawable) {
            GradientDrawable gradientDrawableFindGradientDrawable = GhostedViewLaunchAnimatorController.Companion.findGradientDrawable(drawable);
            if (gradientDrawableFindGradientDrawable == null) {
                return;
            }
            float[] cornerRadii = gradientDrawableFindGradientDrawable.getCornerRadii();
            if (cornerRadii == null) {
                float cornerRadius = gradientDrawableFindGradientDrawable.getCornerRadius();
                updateRadii(this.previousCornerRadii, cornerRadius, cornerRadius);
            } else {
                float[] fArr = this.previousCornerRadii;
                int length = cornerRadii.length;
                k.m(fArr, "destination");
                System.arraycopy(cornerRadii, 0, fArr, 0, length - 0);
            }
        }

        private final void updateRadii(float[] fArr, float f10, float f11) {
            fArr[0] = f10;
            fArr[1] = f10;
            fArr[2] = f10;
            fArr[3] = f10;
            fArr[4] = f11;
            fArr[5] = f11;
            fArr[6] = f11;
            fArr[7] = f11;
        }

        @Override // android.graphics.drawable.Drawable
        public void draw(Canvas canvas) {
            k.m(canvas, "canvas");
            Drawable drawable = this.wrapped;
            if (drawable == null) {
                return;
            }
            drawable.copyBounds(this.previousBounds);
            drawable.setAlpha(this.currentAlpha);
            drawable.setBounds(getBounds());
            applyBackgroundRadii();
            drawable.draw(canvas);
            drawable.setAlpha(0);
            drawable.setBounds(this.previousBounds);
            restoreBackgroundRadii();
        }

        @Override // android.graphics.drawable.Drawable
        public int getAlpha() {
            return this.currentAlpha;
        }

        @Override // android.graphics.drawable.Drawable
        public int getOpacity() {
            Drawable drawable = this.wrapped;
            if (drawable == null) {
                return -2;
            }
            int alpha = drawable.getAlpha();
            drawable.setAlpha(this.currentAlpha);
            int opacity = drawable.getOpacity();
            drawable.setAlpha(alpha);
            return opacity;
        }

        public final Drawable getWrapped() {
            return this.wrapped;
        }

        @Override // android.graphics.drawable.Drawable
        public void setAlpha(int i6) {
            if (i6 != this.currentAlpha) {
                this.currentAlpha = i6;
                invalidateSelf();
            }
        }

        public final void setBackgroundRadius(float f10, float f11) {
            updateRadii(this.cornerRadii, f10, f11);
            invalidateSelf();
        }

        @Override // android.graphics.drawable.Drawable
        public void setColorFilter(ColorFilter colorFilter) {
            Drawable drawable = this.wrapped;
            if (drawable == null) {
                return;
            }
            drawable.setColorFilter(colorFilter);
        }

        private final void applyBackgroundRadii(Drawable drawable, float[] fArr) {
            if (drawable instanceof GradientDrawable) {
                ((GradientDrawable) drawable).setCornerRadii(fArr);
                return;
            }
            if (drawable instanceof InsetDrawable) {
                Drawable drawable2 = ((InsetDrawable) drawable).getDrawable();
                if (drawable2 != null) {
                    applyBackgroundRadii(drawable2, fArr);
                    return;
                }
                return;
            }
            if (drawable instanceof LayerDrawable) {
                LayerDrawable layerDrawable = (LayerDrawable) drawable;
                int numberOfLayers = layerDrawable.getNumberOfLayers();
                for (int i6 = 0; i6 < numberOfLayers; i6++) {
                    Drawable drawable3 = layerDrawable.getDrawable(i6);
                    GradientDrawable gradientDrawable = drawable3 instanceof GradientDrawable ? (GradientDrawable) drawable3 : null;
                    if (gradientDrawable != null) {
                        gradientDrawable.setCornerRadii(fArr);
                    }
                }
            }
        }
    }

    public GhostedViewLaunchAnimatorController(View view, Integer num, InteractionJankMonitor interactionJankMonitor) {
        k.m(view, "ghostedView");
        k.m(interactionJankMonitor, "interactionJankMonitor");
        this.ghostedView = view;
        this.cujType = num;
        this.interactionJankMonitor = interactionJankMonitor;
        View rootView = view.getRootView();
        k.k(rootView, "null cannot be cast to non-null type android.view.ViewGroup");
        this.launchContainer = (ViewGroup) rootView;
        this.launchContainerLocation = new int[2];
        float[] fArr = new float[9];
        for (int i6 = 0; i6 < 9; i6++) {
            fArr[i6] = 0.0f;
        }
        this.initialGhostViewMatrixValues = fArr;
        this.ghostViewMatrix = new Matrix();
        this.backgroundInsets$delegate = k.G(new GhostedViewLaunchAnimatorController$backgroundInsets$2(this));
        this.startBackgroundAlpha = ScoverState.TYPE_NFC_SMART_COVER;
        this.ghostedViewLocation = new int[2];
        this.ghostedViewState = new LaunchAnimator.State(0, 0, 0, 0, 0.0f, 0.0f, 63, null);
        View view2 = this.ghostedView;
        if (view2 instanceof LaunchableView) {
            this.background = _init_$findBackground(view2);
            return;
        }
        throw new IllegalArgumentException("A GhostedViewLaunchAnimatorController was created from a View that does not implement LaunchableView. This can lead to subtle bugs where the visibility of the View we are launching from is not what we expected.");
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public /* synthetic */ GhostedViewLaunchAnimatorController(View view, Integer num, InteractionJankMonitor interactionJankMonitor, int i6, f fVar) {
        num = (i6 & 2) != 0 ? null : num;
        if ((i6 & 4) != 0) {
            interactionJankMonitor = InteractionJankMonitor.getInstance();
            k.l(interactionJankMonitor, "getInstance()");
        }
        this(view, num, interactionJankMonitor);
    }
}

package com.android.systemui.shared.animation;

import android.graphics.Point;
import android.view.View;
import android.view.WindowManager;
import com.android.systemui.unfold.UnfoldTransitionProgressProvider;
import gi.k;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.List;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class UnfoldMoveFromCenterAnimator implements UnfoldTransitionProgressProvider.TransitionProgressListener {
    private final AlphaProvider alphaProvider;
    private final List<AnimatedView> animatedViews;
    private boolean isVerticalFold;
    private float lastAnimationProgress;
    private final Point screenSize;
    private final TranslationApplier translationApplier;
    private final ViewCenterProvider viewCenterProvider;
    private final WindowManager windowManager;

    public interface AlphaProvider {
        float getAlpha(float f10);
    }

    public interface TranslationApplier {

        public static final class DefaultImpls {
            public static void apply(TranslationApplier translationApplier, View view, float f10, float f11) {
                k.m(view, "view");
                view.setTranslationX(f10);
                view.setTranslationY(f11);
            }
        }

        void apply(View view, float f10, float f11);
    }

    public interface ViewCenterProvider {

        public static final class DefaultImpls {
            public static void getViewCenter(ViewCenterProvider viewCenterProvider, View view, Point point) {
                k.m(view, "view");
                k.m(point, "outPoint");
                int[] iArr = new int[2];
                view.getLocationOnScreen(iArr);
                int i6 = iArr[0];
                int i10 = iArr[1];
                point.x = (view.getWidth() / 2) + i6;
                point.y = (view.getHeight() / 2) + i10;
            }
        }

        void getViewCenter(View view, Point point);
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public UnfoldMoveFromCenterAnimator(WindowManager windowManager) {
        this(windowManager, null, null, null, 14, null);
        k.m(windowManager, "windowManager");
    }

    private final void applyAlpha(AnimatedView animatedView, float f10) {
        View view;
        if (this.alphaProvider == null || (view = animatedView.getView().get()) == null) {
            return;
        }
        view.setAlpha(this.alphaProvider.getAlpha(f10));
    }

    private final void applyTransition(AnimatedView animatedView, float f10) {
        View view = animatedView.getView().get();
        if (view != null) {
            float f11 = 1 - f10;
            this.translationApplier.apply(view, animatedView.getStartTranslationX() * f11, animatedView.getStartTranslationY() * f11);
        }
    }

    private final AnimatedView createAnimatedView(View view) {
        return updateAnimatedView(new AnimatedView(new WeakReference(view), 0.0f, 0.0f, 6, null), view);
    }

    private final AnimatedView updateAnimatedView(AnimatedView animatedView, View view) {
        Point point = new Point();
        this.viewCenterProvider.getViewCenter(view, point);
        int i6 = point.x;
        int i10 = point.y;
        if (this.isVerticalFold) {
            animatedView.setStartTranslationX(((this.screenSize.x / 2) - i6) * 0.08f);
            animatedView.setStartTranslationY(0.0f);
        } else {
            int i11 = (this.screenSize.y / 2) - i10;
            animatedView.setStartTranslationX(0.0f);
            animatedView.setStartTranslationY(i11 * 0.08f);
        }
        return animatedView;
    }

    public static /* synthetic */ void updateDisplayProperties$default(UnfoldMoveFromCenterAnimator unfoldMoveFromCenterAnimator, int i6, int i10, Object obj) {
        if ((i10 & 1) != 0) {
            i6 = unfoldMoveFromCenterAnimator.windowManager.getDefaultDisplay().getRotation();
        }
        unfoldMoveFromCenterAnimator.updateDisplayProperties(i6);
    }

    public final void clearRegisteredViews() {
        onTransitionProgress(1.0f);
        this.animatedViews.clear();
    }

    @Override // com.android.systemui.unfold.UnfoldTransitionProgressProvider.TransitionProgressListener
    public void onTransitionProgress(float f10) {
        for (AnimatedView animatedView : this.animatedViews) {
            applyTransition(animatedView, f10);
            applyAlpha(animatedView, f10);
        }
        this.lastAnimationProgress = f10;
    }

    public final void registerViewForAnimation(View view) {
        k.m(view, "view");
        this.animatedViews.add(createAnimatedView(view));
    }

    public final void updateDisplayProperties() {
        updateDisplayProperties$default(this, 0, 1, null);
    }

    public final void updateViewPositions() {
        for (AnimatedView animatedView : this.animatedViews) {
            View view = animatedView.getView().get();
            if (view != null) {
                updateAnimatedView(animatedView, view);
            }
        }
        onTransitionProgress(this.lastAnimationProgress);
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public UnfoldMoveFromCenterAnimator(WindowManager windowManager, TranslationApplier translationApplier) {
        this(windowManager, translationApplier, null, null, 12, null);
        k.m(windowManager, "windowManager");
        k.m(translationApplier, "translationApplier");
    }

    public final void updateDisplayProperties(int i6) {
        this.windowManager.getDefaultDisplay().getSize(this.screenSize);
        this.isVerticalFold = i6 == 0 || i6 == 2;
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public UnfoldMoveFromCenterAnimator(WindowManager windowManager, TranslationApplier translationApplier, ViewCenterProvider viewCenterProvider) {
        this(windowManager, translationApplier, viewCenterProvider, null, 8, null);
        k.m(windowManager, "windowManager");
        k.m(translationApplier, "translationApplier");
        k.m(viewCenterProvider, "viewCenterProvider");
    }

    public static final class AnimatedView {
        private float startTranslationX;
        private float startTranslationY;
        private final WeakReference<View> view;

        public AnimatedView(WeakReference<View> weakReference, float f10, float f11) {
            k.m(weakReference, "view");
            this.view = weakReference;
            this.startTranslationX = f10;
            this.startTranslationY = f11;
        }

        public final float getStartTranslationX() {
            return this.startTranslationX;
        }

        public final float getStartTranslationY() {
            return this.startTranslationY;
        }

        public final WeakReference<View> getView() {
            return this.view;
        }

        public final void setStartTranslationX(float f10) {
            this.startTranslationX = f10;
        }

        public final void setStartTranslationY(float f10) {
            this.startTranslationY = f10;
        }

        public /* synthetic */ AnimatedView(WeakReference weakReference, float f10, float f11, int i6, f fVar) {
            this(weakReference, (i6 & 2) != 0 ? 0.0f : f10, (i6 & 4) != 0 ? 0.0f : f11);
        }
    }

    public UnfoldMoveFromCenterAnimator(WindowManager windowManager, TranslationApplier translationApplier, ViewCenterProvider viewCenterProvider, AlphaProvider alphaProvider) {
        k.m(windowManager, "windowManager");
        k.m(translationApplier, "translationApplier");
        k.m(viewCenterProvider, "viewCenterProvider");
        this.windowManager = windowManager;
        this.translationApplier = translationApplier;
        this.viewCenterProvider = viewCenterProvider;
        this.alphaProvider = alphaProvider;
        this.screenSize = new Point();
        this.animatedViews = new ArrayList();
        this.lastAnimationProgress = 1.0f;
    }

    public /* synthetic */ UnfoldMoveFromCenterAnimator(WindowManager windowManager, TranslationApplier translationApplier, ViewCenterProvider viewCenterProvider, AlphaProvider alphaProvider, int i6, f fVar) {
        this(windowManager, (i6 & 2) != 0 ? new TranslationApplier() { // from class: com.android.systemui.shared.animation.UnfoldMoveFromCenterAnimator.1
            @Override // com.android.systemui.shared.animation.UnfoldMoveFromCenterAnimator.TranslationApplier
            public void apply(View view, float f10, float f11) {
                TranslationApplier.DefaultImpls.apply(this, view, f10, f11);
            }
        } : translationApplier, (i6 & 4) != 0 ? new ViewCenterProvider() { // from class: com.android.systemui.shared.animation.UnfoldMoveFromCenterAnimator.2
            @Override // com.android.systemui.shared.animation.UnfoldMoveFromCenterAnimator.ViewCenterProvider
            public void getViewCenter(View view, Point point) {
                ViewCenterProvider.DefaultImpls.getViewCenter(this, view, point);
            }
        } : viewCenterProvider, (i6 & 8) != 0 ? null : alphaProvider);
    }
}

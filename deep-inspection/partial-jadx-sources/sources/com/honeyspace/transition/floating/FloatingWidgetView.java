package com.honeyspace.transition.floating;

import android.animation.Animator;
import android.content.Context;
import android.graphics.Matrix;
import android.graphics.RectF;
import android.util.AttributeSet;
import android.util.Size;
import android.view.GhostView;
import android.view.KeyEvent;
import android.view.RemoteAnimationTarget;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.widget.FrameLayout;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.transition.AnimatableWidgetView;
import com.honeyspace.transition.R;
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

/* JADX INFO: loaded from: classes.dex */
public final class FloatingWidgetView extends FrameLayout implements Animator.AnimatorListener, ViewTreeObserver.OnGlobalLayoutListener, FloatingView, LogTag {
    private static final float INVALID_VALUE = -1.0f;
    private final MutableStateFlow<RectF> _finalPosition;
    private boolean appTargetIsTranslucent;
    private View appWidgetView;
    private final RectF backgroundOffset;
    private RectF backgroundPosition;
    private Runnable endRunnable;
    private Runnable fastFinishRunnable;
    private final StateFlow<RectF> finalPosition;
    private GhostView foregroundOverlayView;
    private FloatingWidgetBackgroundView fwBackgroundView;
    private float iconOffsetY;
    private Runnable onTargetChangeRunnable;
    private final String tag;
    private View widgetBackgroundView;
    public static final Companion Companion = new Companion(null);
    private static final Matrix tmpMatrix = new Matrix();
    private static final d viewCache$delegate = k.G(FloatingWidgetView$Companion$viewCache$2.INSTANCE);

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final float getDescendantCoordRelativeToAncestor(View view, View view2, float[] fArr, boolean z2) {
            float scaleX = 1.0f;
            View view3 = view;
            while (view3 != view2 && view3 != null) {
                if (view3 != view) {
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
            if (k.d(view3, view2)) {
                return scaleX;
            }
            return -1.0f;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final ViewCache getViewCache() {
            return (ViewCache) FloatingWidgetView.viewCache$delegate.getValue();
        }

        private final void offsetPoints(float[] fArr, float f10, float f11) {
            for (int i6 = 0; i6 < fArr.length; i6 += 2) {
                fArr[i6] = fArr[i6] + f10;
                int i10 = i6 + 1;
                fArr[i10] = fArr[i10] + f11;
            }
        }

        public final int getDefaultBackgroundColor(Context context, RemoteAnimationTarget remoteAnimationTarget) {
            if (remoteAnimationTarget == null || remoteAnimationTarget.taskInfo.taskDescription == null) {
                return -65536;
            }
            return remoteAnimationTarget.taskInfo.taskDescription.getBackgroundColor();
        }

        public final FloatingWidgetView getFloatingWidgetView(View view, RectF rectF, View view2, Size size, float f10, boolean z2, int i6) {
            k.m(view, "originalView");
            k.m(rectF, "widgetBackgroundPosition");
            k.m(view2, ParserConstants.ATTR_SCREEN);
            k.m(size, "windowSize");
            ViewGroup viewGroup = (ViewGroup) view2;
            ViewCache viewCache = getViewCache();
            int i10 = R.layout.floating_widget_view;
            Context context = view.getContext();
            k.l(context, "originalView.context");
            FloatingWidgetView floatingWidgetView = (FloatingWidgetView) ViewCache.getView$default(viewCache, i10, ContextExtensionKt.getHomeContext(context), viewGroup, false, 8, null);
            floatingWidgetView.recycle();
            floatingWidgetView.init(viewGroup, view, rectF, size, f10, z2, i6);
            viewGroup.addView(floatingWidgetView);
            floatingWidgetView.setAlpha(0.0f);
            BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(floatingWidgetView), null, null, new FloatingWidgetView$Companion$getFloatingWidgetView$1(floatingWidgetView, rectF, view, viewGroup, null), 3, null);
            return floatingWidgetView;
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public FloatingWidgetView(Context context, AttributeSet attributeSet, int i6) {
        super(context, attributeSet, i6);
        k.m(context, "context");
        k.m(attributeSet, "attrs");
        this.tag = "FloatingWidgetView";
        this.backgroundOffset = new RectF();
        MutableStateFlow<RectF> MutableStateFlow = StateFlowKt.MutableStateFlow(new RectF());
        this._finalPosition = MutableStateFlow;
        this.finalPosition = FlowKt.asStateFlow(MutableStateFlow);
    }

    private final float calcScaledDiff(float f10, View view, View view2) {
        return ((view.getHeight() - view2.getHeight()) / 2.0f) - ((((int) (view.getHeight() * f10)) - ((int) (view2.getHeight() * f10))) / 2.0f);
    }

    private final void finish(ViewGroup viewGroup) {
        LogTagBuildersKt.info(this, "finish - appWidgetView:" + this.appWidgetView);
        View view = this.appWidgetView;
        if (view != null) {
            view.setAlpha(1.0f);
        }
        View view2 = this.appWidgetView;
        if (view2 != null) {
            view2.setVisibility(0);
        }
        GhostView.removeGhost(this.appWidgetView);
        viewGroup.removeView(this);
        FloatingWidgetBackgroundView floatingWidgetBackgroundView = this.fwBackgroundView;
        if (floatingWidgetBackgroundView == null) {
            k.Z("fwBackgroundView");
            throw null;
        }
        floatingWidgetBackgroundView.finish();
        KeyEvent.Callback callback = this.appWidgetView;
        if (callback != null && (callback instanceof AnimatableWidgetView)) {
            ((AnimatableWidgetView) callback).endDeferringUpdates();
        }
        recycle();
        Companion.getViewCache().recycleView(R.layout.floating_widget_view, this);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    public final boolean getRelativePositionOrNot(View view, View view2, View view3, RectF rectF) {
        AnimatableWidgetView animatableWidgetView = view instanceof AnimatableWidgetView ? (AnimatableWidgetView) view : null;
        float scaleToResize = animatableWidgetView != null ? animatableWidgetView.getScaleToResize() : 1.0f;
        float[] fArr = {0.0f, 0.0f, view2.getWidth() * scaleToResize, view2.getHeight() * scaleToResize};
        float fCalcScaledDiff = calcScaledDiff(scaleToResize, view, view2);
        float descendantCoordRelativeToAncestor = Companion.getDescendantCoordRelativeToAncestor(view2, view3, fArr, true);
        rectF.set(Float.min(fArr[0], fArr[2]), Float.min(fArr[1], fArr[3]) - fCalcScaledDiff, Float.max(fArr[0], fArr[2]), Float.max(fArr[1], fArr[3] - fCalcScaledDiff));
        return !(descendantCoordRelativeToAncestor == -1.0f);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:14:0x0043  */
    /* JADX WARN: Multi-variable type inference failed */
    public final void init(ViewGroup viewGroup, View view, RectF rectF, Size size, float f10, boolean z2, int i6) {
        LogTagBuildersKt.info(this, "init - appWidgetView:" + view);
        this.appWidgetView = view;
        if (view != 0) {
            if (view instanceof AnimatableWidgetView) {
                ((AnimatableWidgetView) view).beginDeferringUpdates();
            }
            this.backgroundPosition = rectF;
            this.appTargetIsTranslucent = z2;
            this.endRunnable = new e(22, this, viewGroup);
            View viewFindBackground = ((AnimatableWidgetView) view).findBackground();
            this.widgetBackgroundView = viewFindBackground;
            if (viewFindBackground == null) {
                this.widgetBackgroundView = view;
            } else {
                if (viewFindBackground.getWidth() == 0) {
                    this.widgetBackgroundView = view;
                }
            }
            View view2 = this.widgetBackgroundView;
            if (view2 != null) {
                getRelativePositionOrNot(view, view2, viewGroup, rectF);
                getRelativePositionOrNot(view, view2, view, this.backgroundOffset);
                if (this.appTargetIsTranslucent) {
                    return;
                }
                FloatingWidgetBackgroundView floatingWidgetBackgroundView = this.fwBackgroundView;
                if (floatingWidgetBackgroundView == null) {
                    k.Z("fwBackgroundView");
                    throw null;
                }
                floatingWidgetBackgroundView.init(view, view2, f10, i6);
                layout(0, 0, size.getWidth(), size.getHeight());
                this.foregroundOverlayView = GhostView.addGhost(view, this);
                positionViews();
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void init$lambda$2$lambda$0(FloatingWidgetView floatingWidgetView, ViewGroup viewGroup) {
        k.m(floatingWidgetView, "this$0");
        k.m(viewGroup, "$parent");
        floatingWidgetView.finish(viewGroup);
    }

    private final boolean isUninitialized() {
        return this.foregroundOverlayView == null;
    }

    private final void positionViews() {
        ViewGroup.LayoutParams layoutParams = getLayoutParams();
        k.k(layoutParams, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams");
        FrameLayout.LayoutParams layoutParams2 = (FrameLayout.LayoutParams) layoutParams;
        layoutParams2.setMargins(0, 0, 0, 0);
        setLayoutParams(layoutParams2);
        FloatingWidgetBackgroundView floatingWidgetBackgroundView = this.fwBackgroundView;
        if (floatingWidgetBackgroundView == null) {
            k.Z("fwBackgroundView");
            throw null;
        }
        RectF rectF = this.backgroundPosition;
        k.j(rectF);
        floatingWidgetBackgroundView.setTranslationX(rectF.left);
        FloatingWidgetBackgroundView floatingWidgetBackgroundView2 = this.fwBackgroundView;
        if (floatingWidgetBackgroundView2 == null) {
            k.Z("fwBackgroundView");
            throw null;
        }
        RectF rectF2 = this.backgroundPosition;
        k.j(rectF2);
        floatingWidgetBackgroundView2.setTranslationY(rectF2.top + this.iconOffsetY);
        FloatingWidgetBackgroundView floatingWidgetBackgroundView3 = this.fwBackgroundView;
        if (floatingWidgetBackgroundView3 == null) {
            k.Z("fwBackgroundView");
            throw null;
        }
        ViewGroup.LayoutParams layoutParams3 = floatingWidgetBackgroundView3.getLayoutParams();
        k.k(layoutParams3, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams");
        FrameLayout.LayoutParams layoutParams4 = (FrameLayout.LayoutParams) layoutParams3;
        layoutParams4.leftMargin = 0;
        layoutParams4.topMargin = 0;
        RectF rectF3 = this.backgroundPosition;
        k.j(rectF3);
        layoutParams4.width = (int) rectF3.width();
        RectF rectF4 = this.backgroundPosition;
        k.j(rectF4);
        layoutParams4.height = (int) rectF4.height();
        FloatingWidgetBackgroundView floatingWidgetBackgroundView4 = this.fwBackgroundView;
        if (floatingWidgetBackgroundView4 == null) {
            k.Z("fwBackgroundView");
            throw null;
        }
        floatingWidgetBackgroundView4.setLayoutParams(layoutParams4);
        if (this.foregroundOverlayView != null) {
            Matrix matrix = tmpMatrix;
            matrix.reset();
            RectF rectF5 = this.backgroundPosition;
            k.j(rectF5);
            float fWidth = rectF5.width();
            View view = this.widgetBackgroundView;
            k.j(view);
            float width = view.getWidth();
            KeyEvent.Callback callback = this.appWidgetView;
            AnimatableWidgetView animatableWidgetView = callback instanceof AnimatableWidgetView ? (AnimatableWidgetView) callback : null;
            float scaleToResize = fWidth / (width * (animatableWidgetView != null ? animatableWidgetView.getScaleToResize() : 1.0f));
            float f10 = -this.backgroundOffset.left;
            View view2 = this.appWidgetView;
            float left = f10 - (view2 != null ? view2.getLeft() : 0);
            float f11 = -this.backgroundOffset.top;
            View view3 = this.appWidgetView;
            matrix.setTranslate(left, f11 - (view3 != null ? view3.getTop() : 0));
            matrix.postScale(scaleToResize, scaleToResize);
            RectF rectF6 = this.backgroundPosition;
            k.j(rectF6);
            float f12 = rectF6.left;
            RectF rectF7 = this.backgroundPosition;
            k.j(rectF7);
            matrix.postTranslate(f12, rectF7.top + this.iconOffsetY);
            GhostView ghostView = this.foregroundOverlayView;
            k.j(ghostView);
            ghostView.setMatrix(matrix);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void recycle() {
        this.iconOffsetY = 0.0f;
        this.endRunnable = null;
        this.fastFinishRunnable = null;
        this.onTargetChangeRunnable = null;
        this.backgroundPosition = null;
        this.appWidgetView = null;
        this.foregroundOverlayView = null;
        this.widgetBackgroundView = null;
        FloatingWidgetBackgroundView floatingWidgetBackgroundView = this.fwBackgroundView;
        if (floatingWidgetBackgroundView != null) {
            floatingWidgetBackgroundView.recycle();
        } else {
            k.Z("fwBackgroundView");
            throw null;
        }
    }

    @Override // com.honeyspace.transition.floating.FloatingView
    public void fastFinish() {
        LogTagBuildersKt.info(this, "fastFinishRunnable-" + this.fastFinishRunnable + ", endRunnable-" + this.endRunnable);
        if (isUninitialized()) {
            return;
        }
        Runnable runnable = this.fastFinishRunnable;
        if (runnable != null) {
            runnable.run();
        }
        Runnable runnable2 = this.endRunnable;
        this.endRunnable = null;
        if (runnable2 != null) {
            runnable2.run();
        }
    }

    public final StateFlow<RectF> getFinalPosition() {
        return this.finalPosition;
    }

    public final float getInitialCornerRadius() {
        FloatingWidgetBackgroundView floatingWidgetBackgroundView = this.fwBackgroundView;
        if (floatingWidgetBackgroundView != null) {
            return floatingWidgetBackgroundView.getMaximumRadius();
        }
        k.Z("fwBackgroundView");
        throw null;
    }

    @Override // android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    @Override // android.animation.Animator.AnimatorListener
    public void onAnimationCancel(Animator animator) {
        k.m(animator, "animator");
    }

    @Override // android.animation.Animator.AnimatorListener
    public void onAnimationEnd(Animator animator) {
        k.m(animator, "animator");
        LogTagBuildersKt.info(this, "end fwv anim - " + this.endRunnable);
        Runnable runnable = this.endRunnable;
        this.endRunnable = null;
        if (runnable != null) {
            runnable.run();
        }
    }

    @Override // android.animation.Animator.AnimatorListener
    public void onAnimationRepeat(Animator animator) {
        k.m(animator, "animator");
    }

    @Override // android.animation.Animator.AnimatorListener
    public void onAnimationStart(Animator animator) {
        k.m(animator, "animator");
        LogTagBuildersKt.info(this, "start fwv anim");
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onAttachedToWindow() {
        super.onAttachedToWindow();
        getViewTreeObserver().addOnGlobalLayoutListener(this);
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onDetachedFromWindow() {
        getViewTreeObserver().removeOnGlobalLayoutListener(this);
        super.onDetachedFromWindow();
    }

    @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
    public void onGlobalLayout() {
        if (isUninitialized()) {
            return;
        }
        positionViews();
        Runnable runnable = this.onTargetChangeRunnable;
        if (runnable != null) {
            runnable.run();
        }
    }

    public final void setFastFinishRunnable(Runnable runnable) {
        this.fastFinishRunnable = runnable;
    }

    public final void setOnTargetChangeListener(Runnable runnable) {
        this.onTargetChangeRunnable = runnable;
    }

    @Override // com.honeyspace.transition.floating.FloatingView
    public void setPositionOffsetY(float f10) {
        this.iconOffsetY = f10;
        onGlobalLayout();
    }

    public final void update(RectF rectF, float f10, float f11, float f12, float f13) {
        if (isUninitialized() || this.appTargetIsTranslucent) {
            return;
        }
        setAlpha(f10);
        FloatingWidgetBackgroundView floatingWidgetBackgroundView = this.fwBackgroundView;
        if (floatingWidgetBackgroundView == null) {
            k.Z("fwBackgroundView");
            throw null;
        }
        floatingWidgetBackgroundView.update(f13, f12);
        View view = this.appWidgetView;
        if (view != null) {
            view.setAlpha(f11);
        }
        this.backgroundPosition = rectF;
        positionViews();
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public FloatingWidgetView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
        k.m(context, "context");
        k.m(attributeSet, "attrs");
        FloatingWidgetBackgroundView floatingWidgetBackgroundView = new FloatingWidgetBackgroundView(context, attributeSet, 0);
        this.fwBackgroundView = floatingWidgetBackgroundView;
        addView(floatingWidgetBackgroundView);
        setWillNotDraw(false);
    }
}

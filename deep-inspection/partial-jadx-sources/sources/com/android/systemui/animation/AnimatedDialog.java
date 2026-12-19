package com.android.systemui.animation;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.app.Dialog;
import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Insets;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.os.Looper;
import android.util.Log;
import android.util.MathUtils;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.ViewRootImpl;
import android.view.Window;
import android.view.WindowInsets;
import android.view.WindowManager;
import android.widget.FrameLayout;
import com.android.internal.jank.InteractionJankMonitor;
import com.android.systemui.surfaceeffects.turbulencenoise.TurbulenceNoiseAnimationConfig;
import com.android.systemui.util.DialogKt;
import gi.k;
import java.util.concurrent.Executor;
import kotlin.jvm.internal.f;
import mm.d;
import mm.n;
import o4.a;
import um.c;

/* JADX INFO: loaded from: classes.dex */
final class AnimatedDialog {
    private final AnimatedBoundsLayoutListener backgroundLayoutListener;
    private final DialogLaunchAnimator.Callback callback;
    private final DialogLaunchAnimator.Controller controller;
    private final d decorView$delegate;
    private View.OnLayoutChangeListener decorViewLayoutListener;
    private final Dialog dialog;
    private ViewGroup dialogContentWithBackground;
    private boolean dismissRequested;
    private boolean exitAnimationDisabled;
    private final AnimationFeatureFlags featureFlags;
    private final boolean forceDisableSynchronization;
    private boolean hasInstrumentedJank;
    private final InteractionJankMonitor interactionJankMonitor;
    private boolean isDismissing;
    private boolean isLaunching;
    private boolean isOriginalDialogViewLaidOut;
    private boolean isSourceDrawnInDialog;
    private final LaunchAnimator launchAnimator;
    private final c onDialogDismissed;
    private int originalDialogBackgroundColor;
    private final AnimatedDialog parentAnimatedDialog;

    public static final class AnimatedBoundsLayoutListener implements View.OnLayoutChangeListener {
        private static final long ANIMATION_DURATION = 500;
        public static final Companion Companion = new Companion(null);
        private ValueAnimator currentAnimator;
        private Rect lastBounds;

        public static final class Companion {
            private Companion() {
            }

            public /* synthetic */ Companion(f fVar) {
                this();
            }
        }

        @Override // android.view.View.OnLayoutChangeListener
        public void onLayoutChange(final View view, final int i6, final int i10, final int i11, final int i12, int i13, int i14, int i15, int i16) {
            k.m(view, "view");
            if (i6 == i13 && i10 == i14) {
                if (i11 == i15 && i12 == i16) {
                    Rect rect = this.lastBounds;
                    if (rect != null) {
                        view.setLeft(rect.left);
                        view.setTop(rect.top);
                        view.setRight(rect.right);
                        view.setBottom(rect.bottom);
                        return;
                    }
                    return;
                }
            }
            if (this.lastBounds == null) {
                this.lastBounds = new Rect(i13, i14, i15, i16);
            }
            final Rect rect2 = this.lastBounds;
            k.j(rect2);
            final int i17 = rect2.left;
            final int i18 = rect2.top;
            final int i19 = rect2.right;
            final int i20 = rect2.bottom;
            ValueAnimator valueAnimator = this.currentAnimator;
            if (valueAnimator != null) {
                valueAnimator.cancel();
            }
            this.currentAnimator = null;
            ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
            valueAnimatorOfFloat.setDuration(500L);
            valueAnimatorOfFloat.setInterpolator(a.f18546b);
            valueAnimatorOfFloat.addListener(new AnimatorListenerAdapter() { // from class: com.android.systemui.animation.AnimatedDialog$AnimatedBoundsLayoutListener$onLayoutChange$animator$1$1
                @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                public void onAnimationEnd(Animator animator) {
                    k.m(animator, "animation");
                    this.this$0.currentAnimator = null;
                }
            });
            valueAnimatorOfFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.android.systemui.animation.AnimatedDialog$AnimatedBoundsLayoutListener$onLayoutChange$animator$1$2
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public final void onAnimationUpdate(ValueAnimator valueAnimator2) {
                    float animatedFraction = valueAnimator2.getAnimatedFraction();
                    rect2.left = tm.a.m0(MathUtils.lerp(i17, i6, animatedFraction));
                    rect2.top = tm.a.m0(MathUtils.lerp(i18, i10, animatedFraction));
                    rect2.right = tm.a.m0(MathUtils.lerp(i19, i11, animatedFraction));
                    rect2.bottom = tm.a.m0(MathUtils.lerp(i20, i12, animatedFraction));
                    view.setLeft(rect2.left);
                    view.setTop(rect2.top);
                    view.setRight(rect2.right);
                    view.setBottom(rect2.bottom);
                }
            });
            this.currentAnimator = valueAnimatorOfFloat;
            valueAnimatorOfFloat.start();
        }
    }

    /* JADX INFO: renamed from: com.android.systemui.animation.AnimatedDialog$hideDialogIntoView$1, reason: invalid class name */
    public static final class AnonymousClass1 extends kotlin.jvm.internal.k implements um.a {
        public AnonymousClass1() {
            super(0);
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m41invoke();
            return n.f17980a;
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m41invoke() {
            AnimatedDialog.this.getDialog().getWindow().clearFlags(2);
        }
    }

    /* JADX INFO: renamed from: com.android.systemui.animation.AnimatedDialog$hideDialogIntoView$2, reason: invalid class name */
    public static final class AnonymousClass2 extends kotlin.jvm.internal.k implements um.a {
        final /* synthetic */ c $onAnimationFinished;

        /* JADX INFO: renamed from: com.android.systemui.animation.AnimatedDialog$hideDialogIntoView$2$1, reason: invalid class name */
        public static final class AnonymousClass1 extends kotlin.jvm.internal.k implements um.a {
            final /* synthetic */ c $onAnimationFinished;
            final /* synthetic */ AnimatedDialog this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass1(c cVar, AnimatedDialog animatedDialog) {
                super(0);
                this.$onAnimationFinished = cVar;
                this.this$0 = animatedDialog;
            }

            @Override // um.a
            /* JADX INFO: renamed from: invoke */
            public /* bridge */ /* synthetic */ Object mo181invoke() {
                m43invoke();
                return n.f17980a;
            }

            /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
            public final void m43invoke() {
                this.$onAnimationFinished.invoke(Boolean.TRUE);
                this.this$0.onDialogDismissed.invoke(this.this$0);
            }
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass2(c cVar) {
            super(0);
            this.$onAnimationFinished = cVar;
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m42invoke();
            return n.f17980a;
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m42invoke() {
            ViewGroup dialogContentWithBackground = AnimatedDialog.this.getDialogContentWithBackground();
            k.j(dialogContentWithBackground);
            dialogContentWithBackground.setVisibility(4);
            if (AnimatedDialog.this.backgroundLayoutListener != null) {
                dialogContentWithBackground.removeOnLayoutChangeListener(AnimatedDialog.this.backgroundLayoutListener);
            }
            AnimatedDialog.this.getController().stopDrawingInOverlay();
            AnimatedDialog animatedDialog = AnimatedDialog.this;
            animatedDialog.synchronizeNextDraw(new AnonymousClass1(this.$onAnimationFinished, animatedDialog));
        }
    }

    /* JADX INFO: renamed from: com.android.systemui.animation.AnimatedDialog$maybeStartLaunchAnimation$1, reason: invalid class name and case insensitive filesystem */
    public static final class C01061 extends kotlin.jvm.internal.k implements um.a {
        public C01061() {
            super(0);
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m44invoke();
            return n.f17980a;
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m44invoke() {
            AnimatedDialog.this.isLaunching = false;
            if (AnimatedDialog.this.dismissRequested) {
                AnimatedDialog.this.getDialog().dismiss();
            }
            if (AnimatedDialog.this.backgroundLayoutListener != null) {
                ViewGroup dialogContentWithBackground = AnimatedDialog.this.getDialogContentWithBackground();
                k.j(dialogContentWithBackground);
                dialogContentWithBackground.addOnLayoutChangeListener(AnimatedDialog.this.backgroundLayoutListener);
            }
            if (AnimatedDialog.this.hasInstrumentedJank) {
                InteractionJankMonitor interactionJankMonitor = AnimatedDialog.this.interactionJankMonitor;
                DialogCuj cuj = AnimatedDialog.this.getController().getCuj();
                k.j(cuj);
                interactionJankMonitor.end(cuj.getCujType());
            }
        }
    }

    /* JADX INFO: renamed from: com.android.systemui.animation.AnimatedDialog$moveSourceDrawingToDialog$2, reason: invalid class name and case insensitive filesystem */
    public static final class C01082 extends kotlin.jvm.internal.k implements um.a {
        public C01082() {
            super(0);
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m45invoke();
            return n.f17980a;
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m45invoke() {
            AnimatedDialog.this.isSourceDrawnInDialog = true;
            AnimatedDialog.this.maybeStartLaunchAnimation();
        }
    }

    /* JADX INFO: renamed from: com.android.systemui.animation.AnimatedDialog$onDialogDismissed$2, reason: invalid class name and case insensitive filesystem */
    public static final class C01102 extends kotlin.jvm.internal.k implements c {
        public C01102() {
            super(1);
        }

        @Override // um.c
        public /* bridge */ /* synthetic */ Object invoke(Object obj) {
            invoke(((Boolean) obj).booleanValue());
            return n.f17980a;
        }

        public final void invoke(boolean z2) {
            if (z2) {
                AnimatedDialog.this.getDialog().hide();
            }
            AnimatedDialog.this.getDialog().setDismissOverride(null);
            AnimatedDialog.this.getDialog().dismiss();
        }
    }

    /* JADX INFO: renamed from: com.android.systemui.animation.AnimatedDialog$startAnimation$1, reason: invalid class name and case insensitive filesystem */
    public static final class C01131 extends kotlin.jvm.internal.k implements um.a {
        public static final C01131 INSTANCE = new C01131();

        public C01131() {
            super(0);
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m46invoke() {
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m46invoke();
            return n.f17980a;
        }
    }

    /* JADX INFO: renamed from: com.android.systemui.animation.AnimatedDialog$startAnimation$2, reason: invalid class name and case insensitive filesystem */
    public static final class C01142 extends kotlin.jvm.internal.k implements um.a {
        public static final C01142 INSTANCE = new C01142();

        public C01142() {
            super(0);
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m47invoke() {
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m47invoke();
            return n.f17980a;
        }
    }

    public AnimatedDialog(LaunchAnimator launchAnimator, DialogLaunchAnimator.Callback callback, InteractionJankMonitor interactionJankMonitor, DialogLaunchAnimator.Controller controller, c cVar, Dialog dialog, boolean z2, AnimatedDialog animatedDialog, boolean z3, AnimationFeatureFlags animationFeatureFlags) {
        k.m(launchAnimator, "launchAnimator");
        k.m(callback, "callback");
        k.m(interactionJankMonitor, "interactionJankMonitor");
        k.m(controller, "controller");
        k.m(cVar, "onDialogDismissed");
        k.m(dialog, "dialog");
        k.m(animationFeatureFlags, "featureFlags");
        this.launchAnimator = launchAnimator;
        this.callback = callback;
        this.interactionJankMonitor = interactionJankMonitor;
        this.controller = controller;
        this.onDialogDismissed = cVar;
        this.dialog = dialog;
        this.parentAnimatedDialog = animatedDialog;
        this.forceDisableSynchronization = z3;
        this.featureFlags = animationFeatureFlags;
        this.decorView$delegate = k.G(new AnimatedDialog$decorView$2(this));
        this.originalDialogBackgroundColor = TurbulenceNoiseAnimationConfig.DEFAULT_BACKGROUND_COLOR;
        this.isLaunching = true;
        this.backgroundLayoutListener = z2 ? new AnimatedBoundsLayoutListener() : null;
    }

    private final ViewGroup findFirstViewGroupWithBackground(View view) {
        if (!(view instanceof ViewGroup)) {
            return null;
        }
        ViewGroup viewGroup = (ViewGroup) view;
        if (viewGroup.getBackground() != null) {
            return viewGroup;
        }
        int childCount = viewGroup.getChildCount();
        for (int i6 = 0; i6 < childCount; i6++) {
            View childAt = viewGroup.getChildAt(i6);
            k.l(childAt, "view.getChildAt(i)");
            ViewGroup viewGroupFindFirstViewGroupWithBackground = findFirstViewGroupWithBackground(childAt);
            if (viewGroupFindFirstViewGroupWithBackground != null) {
                return viewGroupFindFirstViewGroupWithBackground;
            }
        }
        return null;
    }

    private final ViewGroup getDecorView() {
        return (ViewGroup) this.decorView$delegate.getValue();
    }

    private final void hideDialogIntoView(c cVar) {
        if (this.decorViewLayoutListener != null) {
            getDecorView().removeOnLayoutChangeListener(this.decorViewLayoutListener);
        }
        if (shouldAnimateDialogIntoSource()) {
            startAnimation(false, new AnonymousClass1(), new AnonymousClass2(cVar));
            return;
        }
        Log.i("DialogLaunchAnimator", "Skipping animation of dialog into the source");
        this.controller.onExitAnimationCancelled();
        cVar.invoke(Boolean.FALSE);
        this.onDialogDismissed.invoke(this);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void maybeStartLaunchAnimation() {
        if (this.isSourceDrawnInDialog && this.isOriginalDialogViewLaidOut) {
            this.dialog.getWindow().addFlags(2);
            startAnimation$default(this, true, null, new C01061(), 2, null);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void moveSourceDrawingToDialog() {
        if (getDecorView().getViewRootImpl() == null) {
            getDecorView().post(new Runnable() { // from class: com.android.systemui.animation.AnimatedDialog.moveSourceDrawingToDialog.1
                @Override // java.lang.Runnable
                public final void run() {
                    AnimatedDialog.this.moveSourceDrawingToDialog();
                }
            });
        } else {
            this.controller.startDrawingInOverlayOf(getDecorView());
            synchronizeNextDraw(new C01082());
        }
    }

    private final boolean shouldAnimateDialogIntoSource() {
        if (this.exitAnimationDisabled || !this.dialog.isShowing() || this.callback.isDreaming()) {
            return false;
        }
        return this.controller.shouldAnimateExit();
    }

    private final void startAnimation(boolean z2, final um.a aVar, final um.a aVar2) {
        final LaunchAnimator.Controller ghostedViewLaunchAnimatorController;
        LaunchAnimator.Controller controllerCreateExitController;
        if (z2) {
            ghostedViewLaunchAnimatorController = this.controller.createLaunchController();
        } else {
            ViewGroup viewGroup = this.dialogContentWithBackground;
            k.j(viewGroup);
            ghostedViewLaunchAnimatorController = new GhostedViewLaunchAnimatorController(viewGroup, null, null, 6, null);
        }
        if (z2) {
            ViewGroup viewGroup2 = this.dialogContentWithBackground;
            k.j(viewGroup2);
            controllerCreateExitController = new GhostedViewLaunchAnimatorController(viewGroup2, null, null, 6, null);
        } else {
            controllerCreateExitController = this.controller.createExitController();
        }
        final LaunchAnimator.Controller controller = controllerCreateExitController;
        ghostedViewLaunchAnimatorController.setLaunchContainer(getDecorView());
        controller.setLaunchContainer(getDecorView());
        final LaunchAnimator.State stateCreateAnimatorState = controller.createAnimatorState();
        LaunchAnimator.startAnimation$default(this.launchAnimator, new LaunchAnimator.Controller() { // from class: com.android.systemui.animation.AnimatedDialog$startAnimation$controller$1
            @Override // com.android.systemui.animation.LaunchAnimator.Controller
            public LaunchAnimator.State createAnimatorState() {
                return ghostedViewLaunchAnimatorController.createAnimatorState();
            }

            @Override // com.android.systemui.animation.LaunchAnimator.Controller
            public ViewGroup getLaunchContainer() {
                return ghostedViewLaunchAnimatorController.getLaunchContainer();
            }

            @Override // com.android.systemui.animation.LaunchAnimator.Controller
            public void onLaunchAnimationEnd(final boolean z3) {
                Executor mainExecutor = this.getDialog().getContext().getMainExecutor();
                final LaunchAnimator.Controller controller2 = ghostedViewLaunchAnimatorController;
                final LaunchAnimator.Controller controller3 = controller;
                final um.a aVar3 = aVar2;
                mainExecutor.execute(new Runnable() { // from class: com.android.systemui.animation.AnimatedDialog$startAnimation$controller$1$onLaunchAnimationEnd$1
                    @Override // java.lang.Runnable
                    public final void run() {
                        controller2.onLaunchAnimationEnd(z3);
                        controller3.onLaunchAnimationEnd(z3);
                        aVar3.mo181invoke();
                    }
                });
            }

            @Override // com.android.systemui.animation.LaunchAnimator.Controller
            public void onLaunchAnimationProgress(LaunchAnimator.State state, float f10, float f11) {
                k.m(state, "state");
                ghostedViewLaunchAnimatorController.onLaunchAnimationProgress(state, f10, f11);
                state.setVisible(!state.getVisible());
                controller.onLaunchAnimationProgress(state, f10, f11);
                LaunchAnimator.Controller controller2 = controller;
                if (controller2 instanceof GhostedViewLaunchAnimatorController) {
                    ((GhostedViewLaunchAnimatorController) controller2).fillGhostedViewState(stateCreateAnimatorState);
                }
            }

            @Override // com.android.systemui.animation.LaunchAnimator.Controller
            public void onLaunchAnimationStart(boolean z3) {
                aVar.mo181invoke();
                ghostedViewLaunchAnimatorController.onLaunchAnimationStart(z3);
                controller.onLaunchAnimationStart(z3);
            }

            @Override // com.android.systemui.animation.LaunchAnimator.Controller
            public void setLaunchContainer(ViewGroup viewGroup3) {
                k.m(viewGroup3, "value");
                ghostedViewLaunchAnimatorController.setLaunchContainer(viewGroup3);
                controller.setLaunchContainer(viewGroup3);
            }
        }, stateCreateAnimatorState, this.originalDialogBackgroundColor, false, false, 24, null);
    }

    public static /* synthetic */ void startAnimation$default(AnimatedDialog animatedDialog, boolean z2, um.a aVar, um.a aVar2, int i6, Object obj) {
        if ((i6 & 2) != 0) {
            aVar = C01131.INSTANCE;
        }
        if ((i6 & 4) != 0) {
            aVar2 = C01142.INSTANCE;
        }
        animatedDialog.startAnimation(z2, aVar, aVar2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void synchronizeNextDraw(um.a aVar) {
        ViewRootImpl viewRoot = this.controller.getViewRoot();
        View view = viewRoot != null ? viewRoot.getView() : null;
        if (this.forceDisableSynchronization || view == null) {
            aVar.mo181invoke();
            return;
        }
        ViewRootSync.INSTANCE.synchronizeNextDraw(view, getDecorView(), aVar);
        getDecorView().invalidate();
        view.invalidate();
    }

    public final DialogLaunchAnimator.Controller getController() {
        return this.controller;
    }

    public final Dialog getDialog() {
        return this.dialog;
    }

    public final ViewGroup getDialogContentWithBackground() {
        return this.dialogContentWithBackground;
    }

    public final boolean getExitAnimationDisabled() {
        return this.exitAnimationDisabled;
    }

    public final void onDialogDismissed() {
        if (!k.d(Looper.myLooper(), Looper.getMainLooper())) {
            this.dialog.getContext().getMainExecutor().execute(new Runnable() { // from class: com.android.systemui.animation.AnimatedDialog.onDialogDismissed.1
                @Override // java.lang.Runnable
                public final void run() {
                    AnimatedDialog.this.onDialogDismissed();
                }
            });
            return;
        }
        if (this.isLaunching) {
            this.dismissRequested = true;
        } else {
            if (this.isDismissing) {
                return;
            }
            this.isDismissing = true;
            hideDialogIntoView(new C01102());
        }
    }

    public final void prepareForStackDismiss() {
        AnimatedDialog animatedDialog = this.parentAnimatedDialog;
        if (animatedDialog == null) {
            return;
        }
        animatedDialog.exitAnimationDisabled = true;
        animatedDialog.dialog.hide();
        this.parentAnimatedDialog.prepareForStackDismiss();
        this.parentAnimatedDialog.dialog.dismiss();
    }

    public final void setDialogContentWithBackground(ViewGroup viewGroup) {
        this.dialogContentWithBackground = viewGroup;
    }

    public final void setExitAnimationDisabled(boolean z2) {
        this.exitAnimationDisabled = z2;
    }

    public final void start() {
        final ViewGroup viewGroup;
        ColorStateList color;
        InteractionJankMonitor.Configuration.Builder builderJankConfigurationBuilder;
        DialogCuj cuj = this.controller.getCuj();
        if (cuj != null && (builderJankConfigurationBuilder = this.controller.jankConfigurationBuilder()) != null) {
            if (cuj.getTag() != null) {
                builderJankConfigurationBuilder.setTag(cuj.getTag());
            }
            this.interactionJankMonitor.begin(builderJankConfigurationBuilder);
            this.hasInstrumentedJank = true;
        }
        this.dialog.create();
        final Window window = this.dialog.getWindow();
        k.j(window);
        if (window.getAttributes().width == -1 && window.getAttributes().height == -1) {
            int childCount = getDecorView().getChildCount();
            int i6 = 0;
            ViewGroup viewGroupFindFirstViewGroupWithBackground = null;
            while (i6 < childCount) {
                View childAt = getDecorView().getChildAt(i6);
                k.l(childAt, "decorView.getChildAt(i)");
                viewGroupFindFirstViewGroupWithBackground = findFirstViewGroupWithBackground(childAt);
                if (viewGroupFindFirstViewGroupWithBackground != null) {
                    break;
                }
                i6++;
                viewGroupFindFirstViewGroupWithBackground = viewGroupFindFirstViewGroupWithBackground;
            }
            if (viewGroupFindFirstViewGroupWithBackground == null) {
                throw new IllegalStateException("Unable to find ViewGroup with background".toString());
            }
            boolean z2 = viewGroupFindFirstViewGroupWithBackground instanceof LaunchableView;
            viewGroup = viewGroupFindFirstViewGroupWithBackground;
            if (!z2) {
                throw new IllegalStateException("The animated ViewGroup with background must implement LaunchableView".toString());
            }
        } else {
            FrameLayout frameLayout = new FrameLayout(this.dialog.getContext());
            getDecorView().addView(frameLayout, 0, new FrameLayout.LayoutParams(-1, -1));
            Context context = this.dialog.getContext();
            k.l(context, "dialog.context");
            final LaunchableFrameLayout launchableFrameLayout = new LaunchableFrameLayout(context);
            launchableFrameLayout.setBackground(getDecorView().getBackground());
            window.setBackgroundDrawableResource(android.R.color.transparent);
            frameLayout.setOnClickListener(new View.OnClickListener() { // from class: com.android.systemui.animation.AnimatedDialog$start$dialogContentWithBackground$1
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    this.this$0.getDialog().dismiss();
                }
            });
            launchableFrameLayout.setClickable(true);
            frameLayout.setImportantForAccessibility(2);
            launchableFrameLayout.setImportantForAccessibility(2);
            frameLayout.addView(launchableFrameLayout, new FrameLayout.LayoutParams(window.getAttributes().width, window.getAttributes().height, window.getAttributes().gravity));
            int childCount2 = getDecorView().getChildCount();
            for (int i10 = 1; i10 < childCount2; i10++) {
                View childAt2 = getDecorView().getChildAt(1);
                getDecorView().removeViewAt(1);
                launchableFrameLayout.addView(childAt2);
            }
            window.setLayout(-1, -1);
            this.decorViewLayoutListener = new View.OnLayoutChangeListener() { // from class: com.android.systemui.animation.AnimatedDialog$start$dialogContentWithBackground$2
                @Override // android.view.View.OnLayoutChangeListener
                public final void onLayoutChange(View view, int i11, int i12, int i13, int i14, int i15, int i16, int i17, int i18) {
                    if (window.getAttributes().width == -1 && window.getAttributes().height == -1) {
                        return;
                    }
                    ViewGroup.LayoutParams layoutParams = launchableFrameLayout.getLayoutParams();
                    layoutParams.width = window.getAttributes().width;
                    layoutParams.height = window.getAttributes().height;
                    launchableFrameLayout.setLayoutParams(layoutParams);
                    window.setLayout(-1, -1);
                }
            };
            getDecorView().addOnLayoutChangeListener(this.decorViewLayoutListener);
            viewGroup = launchableFrameLayout;
        }
        this.dialogContentWithBackground = viewGroup;
        viewGroup.setTag(R.id.tag_dialog_background, Boolean.TRUE);
        Drawable background = viewGroup.getBackground();
        GhostedViewLaunchAnimatorController.Companion companion = GhostedViewLaunchAnimatorController.Companion;
        k.l(background, "background");
        GradientDrawable gradientDrawableFindGradientDrawable = companion.findGradientDrawable(background);
        this.originalDialogBackgroundColor = (gradientDrawableFindGradientDrawable == null || (color = gradientDrawableFindGradientDrawable.getColor()) == null) ? TurbulenceNoiseAnimationConfig.DEFAULT_BACKGROUND_COLOR : color.getDefaultColor();
        ((LaunchableView) viewGroup).setShouldBlockVisibilityChanges(true);
        viewGroup.setTransitionVisibility(4);
        WindowManager.LayoutParams attributes = window.getAttributes();
        attributes.windowAnimations = R.style.Animation_LaunchAnimation;
        attributes.layoutInDisplayCutoutMode = 3;
        final boolean z3 = (attributes.getFitInsetsTypes() & WindowInsets.Type.navigationBars()) != 0;
        attributes.setFitInsetsTypes(attributes.getFitInsetsTypes() & (~WindowInsets.Type.navigationBars()));
        window.setAttributes(window.getAttributes());
        window.setDecorFitsSystemWindows(false);
        ViewParent parent = viewGroup.getParent();
        k.k(parent, "null cannot be cast to non-null type android.view.ViewGroup");
        ((ViewGroup) parent).setOnApplyWindowInsetsListener(new View.OnApplyWindowInsetsListener() { // from class: com.android.systemui.animation.AnimatedDialog.start.1
            @Override // android.view.View.OnApplyWindowInsetsListener
            public final WindowInsets onApplyWindowInsets(View view, WindowInsets windowInsets) {
                Insets insets = windowInsets.getInsets(z3 ? WindowInsets.Type.displayCutout() | WindowInsets.Type.navigationBars() : WindowInsets.Type.displayCutout());
                view.setPadding(insets.left, insets.top, insets.right, insets.bottom);
                return WindowInsets.CONSUMED;
            }
        });
        viewGroup.addOnLayoutChangeListener(new View.OnLayoutChangeListener() { // from class: com.android.systemui.animation.AnimatedDialog.start.2
            @Override // android.view.View.OnLayoutChangeListener
            public void onLayoutChange(View view, int i11, int i12, int i13, int i14, int i15, int i16, int i17, int i18) {
                k.m(view, "v");
                ((ViewGroup) viewGroup).removeOnLayoutChangeListener(this);
                this.isOriginalDialogViewLaidOut = true;
                this.maybeStartLaunchAnimation();
            }
        });
        window.clearFlags(2);
        this.dialog.setDismissOverride(new Runnable() { // from class: com.android.systemui.animation.AnimatedDialog.start.3
            @Override // java.lang.Runnable
            public final void run() {
                AnimatedDialog.this.onDialogDismissed();
            }
        });
        if (this.featureFlags.isPredictiveBackQsDialogAnim()) {
            DialogKt.registerAnimationOnBackInvoked$default(this.dialog, viewGroup, null, 2, null);
        }
        this.dialog.show();
        moveSourceDrawingToDialog();
    }

    public /* synthetic */ AnimatedDialog(LaunchAnimator launchAnimator, DialogLaunchAnimator.Callback callback, InteractionJankMonitor interactionJankMonitor, DialogLaunchAnimator.Controller controller, c cVar, Dialog dialog, boolean z2, AnimatedDialog animatedDialog, boolean z3, AnimationFeatureFlags animationFeatureFlags, int i6, f fVar) {
        this(launchAnimator, callback, interactionJankMonitor, controller, cVar, dialog, z2, (i6 & 128) != 0 ? null : animatedDialog, z3, animationFeatureFlags);
    }
}

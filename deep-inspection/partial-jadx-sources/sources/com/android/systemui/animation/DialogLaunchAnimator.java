package com.android.systemui.animation;

import android.app.Dialog;
import android.os.Looper;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewRootImpl;
import com.android.internal.jank.InteractionJankMonitor;
import com.honeyspace.common.log.SALoggingUtils;
import gi.k;
import java.util.Collection;
import java.util.HashSet;
import java.util.Iterator;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class DialogLaunchAnimator {

    @Deprecated
    private static final LaunchAnimator.Interpolators INTERPOLATORS;
    private final Callback callback;
    private final AnimationFeatureFlags featureFlags;
    private final InteractionJankMonitor interactionJankMonitor;
    private final boolean isForTesting;
    private final LaunchAnimator launchAnimator;
    private final HashSet<AnimatedDialog> openedDialogs;
    private static final Companion Companion = new Companion(null);

    @Deprecated
    private static final LaunchAnimator.Timings TIMINGS = ActivityLaunchAnimator.TIMINGS;

    public interface Callback {
        boolean isDreaming();

        boolean isShowingAlternateAuthOnUnlock();

        boolean isUnlocked();
    }

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    public interface Controller {
        public static final Companion Companion = Companion.$$INSTANCE;

        public static final class Companion {
            static final /* synthetic */ Companion $$INSTANCE = new Companion();

            private Companion() {
            }

            public static /* synthetic */ Controller fromView$default(Companion companion, View view, DialogCuj dialogCuj, int i6, Object obj) {
                if ((i6 & 2) != 0) {
                    dialogCuj = null;
                }
                return companion.fromView(view, dialogCuj);
            }

            public final Controller fromView(View view, DialogCuj dialogCuj) {
                k.m(view, SALoggingUtils.SA_SOURCE);
                if (!(view instanceof LaunchableView)) {
                    throw new IllegalArgumentException("A DialogLaunchAnimator.Controller was created from a View that does not implement LaunchableView. This can lead to subtle bugs where the visibility of the View we are launching from is not what we expected.");
                }
                if (view.getParent() instanceof ViewGroup) {
                    return new ViewDialogLaunchAnimatorController(view, dialogCuj);
                }
                Log.e("DialogLaunchAnimator", "Skipping animation as view " + view + " is not attached to a ViewGroup", new Exception());
                return null;
            }
        }

        LaunchAnimator.Controller createExitController();

        LaunchAnimator.Controller createLaunchController();

        DialogCuj getCuj();

        Object getSourceIdentity();

        ViewRootImpl getViewRoot();

        InteractionJankMonitor.Configuration.Builder jankConfigurationBuilder();

        void onExitAnimationCancelled();

        boolean shouldAnimateExit();

        void startDrawingInOverlayOf(ViewGroup viewGroup);

        void stopDrawingInOverlay();
    }

    static {
        ActivityLaunchAnimator.Companion companion = ActivityLaunchAnimator.Companion;
        INTERPOLATORS = LaunchAnimator.Interpolators.copy$default(companion.getINTERPOLATORS(), null, companion.getINTERPOLATORS().getPositionInterpolator(), null, null, 13, null);
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public DialogLaunchAnimator(Callback callback, InteractionJankMonitor interactionJankMonitor, AnimationFeatureFlags animationFeatureFlags) {
        this(callback, interactionJankMonitor, animationFeatureFlags, null, false, 24, null);
        k.m(callback, "callback");
        k.m(interactionJankMonitor, "interactionJankMonitor");
        k.m(animationFeatureFlags, "featureFlags");
    }

    public static /* synthetic */ ActivityLaunchAnimator.Controller createActivityLaunchController$default(DialogLaunchAnimator dialogLaunchAnimator, View view, Integer num, int i6, Object obj) {
        if ((i6 & 2) != 0) {
            num = null;
        }
        return dialogLaunchAnimator.createActivityLaunchController(view, num);
    }

    public static /* synthetic */ void show$default(DialogLaunchAnimator dialogLaunchAnimator, Dialog dialog, Controller controller, boolean z2, int i6, Object obj) {
        if ((i6 & 4) != 0) {
            z2 = false;
        }
        dialogLaunchAnimator.show(dialog, controller, z2);
    }

    public static /* synthetic */ void showFromDialog$default(DialogLaunchAnimator dialogLaunchAnimator, Dialog dialog, Dialog dialog2, DialogCuj dialogCuj, boolean z2, int i6, Object obj) {
        if ((i6 & 4) != 0) {
            dialogCuj = null;
        }
        if ((i6 & 8) != 0) {
            z2 = false;
        }
        dialogLaunchAnimator.showFromDialog(dialog, dialog2, dialogCuj, z2);
    }

    public static /* synthetic */ void showFromView$default(DialogLaunchAnimator dialogLaunchAnimator, Dialog dialog, View view, DialogCuj dialogCuj, boolean z2, int i6, Object obj) {
        if ((i6 & 4) != 0) {
            dialogCuj = null;
        }
        if ((i6 & 8) != 0) {
            z2 = false;
        }
        dialogLaunchAnimator.showFromView(dialog, view, dialogCuj, z2);
    }

    public final ActivityLaunchAnimator.Controller createActivityLaunchController(Dialog dialog) {
        k.m(dialog, "dialog");
        return createActivityLaunchController$default(this, dialog, (Integer) null, 2, (Object) null);
    }

    public final void disableAllCurrentDialogsExitAnimations() {
        Iterator<T> it = this.openedDialogs.iterator();
        while (it.hasNext()) {
            ((AnimatedDialog) it.next()).setExitAnimationDisabled(true);
        }
    }

    public final void dismissStack(Dialog dialog) {
        Object next;
        k.m(dialog, "dialog");
        Iterator<T> it = this.openedDialogs.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!k.d(((AnimatedDialog) next).getDialog(), dialog));
        AnimatedDialog animatedDialog = (AnimatedDialog) next;
        if (animatedDialog != null) {
            animatedDialog.prepareForStackDismiss();
        }
        dialog.dismiss();
    }

    public final void show(Dialog dialog, Controller controller) {
        k.m(dialog, "dialog");
        k.m(controller, "controller");
        show$default(this, dialog, controller, false, 4, null);
    }

    public final void showFromDialog(Dialog dialog, Dialog dialog2, DialogCuj dialogCuj, boolean z2) {
        Object next;
        k.m(dialog, "dialog");
        k.m(dialog2, "animateFrom");
        Iterator<T> it = this.openedDialogs.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!k.d(((AnimatedDialog) next).getDialog(), dialog2));
        AnimatedDialog animatedDialog = (AnimatedDialog) next;
        ViewGroup dialogContentWithBackground = animatedDialog != null ? animatedDialog.getDialogContentWithBackground() : null;
        if (dialogContentWithBackground != null) {
            showFromView(dialog, dialogContentWithBackground, dialogCuj, z2);
            return;
        }
        Log.w("DialogLaunchAnimator", "Showing dialog " + dialog + " normally as the dialog it is shown from was not shown using DialogLaunchAnimator");
        dialog.show();
    }

    public final void showFromView(Dialog dialog, View view) {
        k.m(dialog, "dialog");
        k.m(view, "view");
        showFromView$default(this, dialog, view, null, false, 12, null);
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public DialogLaunchAnimator(Callback callback, InteractionJankMonitor interactionJankMonitor, AnimationFeatureFlags animationFeatureFlags, LaunchAnimator launchAnimator) {
        this(callback, interactionJankMonitor, animationFeatureFlags, launchAnimator, false, 16, null);
        k.m(callback, "callback");
        k.m(interactionJankMonitor, "interactionJankMonitor");
        k.m(animationFeatureFlags, "featureFlags");
        k.m(launchAnimator, "launchAnimator");
    }

    public static /* synthetic */ ActivityLaunchAnimator.Controller createActivityLaunchController$default(DialogLaunchAnimator dialogLaunchAnimator, Dialog dialog, Integer num, int i6, Object obj) {
        if ((i6 & 2) != 0) {
            num = null;
        }
        return dialogLaunchAnimator.createActivityLaunchController(dialog, num);
    }

    public final ActivityLaunchAnimator.Controller createActivityLaunchController(View view) {
        k.m(view, "view");
        return createActivityLaunchController$default(this, view, (Integer) null, 2, (Object) null);
    }

    public final void show(Dialog dialog, Controller controller, boolean z2) {
        Object next;
        ViewGroup dialogContentWithBackground;
        Controller controllerFromView;
        k.m(dialog, "dialog");
        k.m(controller, "controller");
        if (!k.d(Looper.myLooper(), Looper.getMainLooper())) {
            throw new IllegalStateException("showFromView must be called from the main thread and dialog must be created in the main thread");
        }
        Iterator<T> it = this.openedDialogs.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!k.d(((AnimatedDialog) next).getDialog().getWindow().getDecorView().getViewRootImpl(), controller.getViewRoot()));
        AnimatedDialog animatedDialog = (AnimatedDialog) next;
        Controller controller2 = (animatedDialog == null || (dialogContentWithBackground = animatedDialog.getDialogContentWithBackground()) == null || (controllerFromView = Controller.Companion.fromView(dialogContentWithBackground, controller.getCuj())) == null) ? controller : controllerFromView;
        HashSet<AnimatedDialog> hashSet = this.openedDialogs;
        boolean z3 = false;
        if (!(hashSet instanceof Collection) || !hashSet.isEmpty()) {
            Iterator<T> it2 = hashSet.iterator();
            while (it2.hasNext()) {
                if (k.d(((AnimatedDialog) it2.next()).getController().getSourceIdentity(), controller2.getSourceIdentity())) {
                    z3 = true;
                    break;
                }
            }
        }
        if (z3) {
            Log.e("DialogLaunchAnimator", "Not running dialog launch animation from source as it is already expanded into a dialog");
            dialog.show();
        } else {
            AnimatedDialog animatedDialog2 = new AnimatedDialog(this.launchAnimator, this.callback, this.interactionJankMonitor, controller2, new DialogLaunchAnimator$show$animatedDialog$1(this), dialog, z2, animatedDialog, this.isForTesting, this.featureFlags);
            this.openedDialogs.add(animatedDialog2);
            animatedDialog2.start();
        }
    }

    public final void showFromView(Dialog dialog, View view, DialogCuj dialogCuj) {
        k.m(dialog, "dialog");
        k.m(view, "view");
        showFromView$default(this, dialog, view, dialogCuj, false, 8, null);
    }

    public DialogLaunchAnimator(Callback callback, InteractionJankMonitor interactionJankMonitor, AnimationFeatureFlags animationFeatureFlags, LaunchAnimator launchAnimator, boolean z2) {
        k.m(callback, "callback");
        k.m(interactionJankMonitor, "interactionJankMonitor");
        k.m(animationFeatureFlags, "featureFlags");
        k.m(launchAnimator, "launchAnimator");
        this.callback = callback;
        this.interactionJankMonitor = interactionJankMonitor;
        this.featureFlags = animationFeatureFlags;
        this.launchAnimator = launchAnimator;
        this.isForTesting = z2;
        this.openedDialogs = new HashSet<>();
    }

    public static /* synthetic */ ActivityLaunchAnimator.Controller createActivityLaunchController$default(DialogLaunchAnimator dialogLaunchAnimator, AnimatedDialog animatedDialog, Integer num, int i6, Object obj) {
        if ((i6 & 2) != 0) {
            num = null;
        }
        return dialogLaunchAnimator.createActivityLaunchController(animatedDialog, num);
    }

    public final ActivityLaunchAnimator.Controller createActivityLaunchController(View view, Integer num) {
        Object next;
        k.m(view, "view");
        Iterator<T> it = this.openedDialogs.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!k.d(((AnimatedDialog) next).getDialog().getWindow().getDecorView().getViewRootImpl(), view.getViewRootImpl()));
        AnimatedDialog animatedDialog = (AnimatedDialog) next;
        if (animatedDialog == null) {
            return null;
        }
        return createActivityLaunchController(animatedDialog, num);
    }

    public final void showFromView(Dialog dialog, View view, DialogCuj dialogCuj, boolean z2) {
        k.m(dialog, "dialog");
        k.m(view, "view");
        Controller controllerFromView = Controller.Companion.fromView(view, dialogCuj);
        if (controllerFromView == null) {
            dialog.show();
        } else {
            show(dialog, controllerFromView, z2);
        }
    }

    public final ActivityLaunchAnimator.Controller createActivityLaunchController(Dialog dialog, Integer num) {
        Object next;
        k.m(dialog, "dialog");
        Iterator<T> it = this.openedDialogs.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!k.d(((AnimatedDialog) next).getDialog(), dialog));
        AnimatedDialog animatedDialog = (AnimatedDialog) next;
        if (animatedDialog == null) {
            return null;
        }
        return createActivityLaunchController(animatedDialog, num);
    }

    public /* synthetic */ DialogLaunchAnimator(Callback callback, InteractionJankMonitor interactionJankMonitor, AnimationFeatureFlags animationFeatureFlags, LaunchAnimator launchAnimator, boolean z2, int i6, f fVar) {
        this(callback, interactionJankMonitor, animationFeatureFlags, (i6 & 8) != 0 ? new LaunchAnimator(TIMINGS, INTERPOLATORS) : launchAnimator, (i6 & 16) != 0 ? false : z2);
    }

    private final ActivityLaunchAnimator.Controller createActivityLaunchController(AnimatedDialog animatedDialog, Integer num) {
        ViewGroup dialogContentWithBackground;
        ActivityLaunchAnimator.Controller controllerFromView;
        animatedDialog.setExitAnimationDisabled(true);
        Dialog dialog = animatedDialog.getDialog();
        if (!dialog.isShowing() || (!(this.callback.isUnlocked() || this.callback.isShowingAlternateAuthOnUnlock()) || (dialogContentWithBackground = animatedDialog.getDialogContentWithBackground()) == null || (controllerFromView = ActivityLaunchAnimator.Controller.Companion.fromView(dialogContentWithBackground, num)) == null)) {
            return null;
        }
        return new ActivityLaunchAnimator.Controller(dialog, animatedDialog) { // from class: com.android.systemui.animation.DialogLaunchAnimator.createActivityLaunchController.1
            private final /* synthetic */ ActivityLaunchAnimator.Controller $$delegate_0;
            final /* synthetic */ AnimatedDialog $animatedDialog;
            final /* synthetic */ Dialog $dialog;
            private final boolean isDialogLaunch = true;

            {
                this.$dialog = dialog;
                this.$animatedDialog = animatedDialog;
                this.$$delegate_0 = this.$controller;
            }

            private final void disableDialogDismiss() {
                this.$dialog.setDismissOverride(new Runnable() { // from class: com.android.systemui.animation.DialogLaunchAnimator$createActivityLaunchController$1$disableDialogDismiss$1
                    @Override // java.lang.Runnable
                    public final void run() {
                    }
                });
            }

            private final void enableDialogDismiss() {
                Dialog dialog2 = this.$dialog;
                final AnimatedDialog animatedDialog2 = this.$animatedDialog;
                dialog2.setDismissOverride(new Runnable() { // from class: com.android.systemui.animation.DialogLaunchAnimator$createActivityLaunchController$1$enableDialogDismiss$1
                    @Override // java.lang.Runnable
                    public final void run() {
                        animatedDialog2.onDialogDismissed();
                    }
                });
            }

            @Override // com.android.systemui.animation.LaunchAnimator.Controller
            public LaunchAnimator.State createAnimatorState() {
                return this.$$delegate_0.createAnimatorState();
            }

            @Override // com.android.systemui.animation.LaunchAnimator.Controller
            public ViewGroup getLaunchContainer() {
                return this.$$delegate_0.getLaunchContainer();
            }

            @Override // com.android.systemui.animation.LaunchAnimator.Controller
            public View getOpeningWindowSyncView() {
                return this.$$delegate_0.getOpeningWindowSyncView();
            }

            @Override // com.android.systemui.animation.ActivityLaunchAnimator.Controller
            public boolean isBelowAnimatingWindow() {
                return this.$$delegate_0.isBelowAnimatingWindow();
            }

            @Override // com.android.systemui.animation.ActivityLaunchAnimator.Controller
            public boolean isDialogLaunch() {
                return this.isDialogLaunch;
            }

            @Override // com.android.systemui.animation.ActivityLaunchAnimator.Controller
            public void onIntentStarted(boolean z2) {
                this.$controller.onIntentStarted(z2);
                if (z2) {
                    return;
                }
                this.$dialog.dismiss();
            }

            @Override // com.android.systemui.animation.ActivityLaunchAnimator.Controller
            public void onLaunchAnimationCancelled(Boolean bool) {
                ActivityLaunchAnimator.Controller.onLaunchAnimationCancelled$default(this.$controller, null, 1, null);
                enableDialogDismiss();
                this.$dialog.dismiss();
            }

            @Override // com.android.systemui.animation.LaunchAnimator.Controller
            public void onLaunchAnimationEnd(boolean z2) {
                this.$controller.onLaunchAnimationEnd(z2);
                this.$dialog.hide();
                enableDialogDismiss();
                this.$dialog.dismiss();
            }

            @Override // com.android.systemui.animation.LaunchAnimator.Controller
            public void onLaunchAnimationProgress(LaunchAnimator.State state, float f10, float f11) {
                k.m(state, "state");
                this.$$delegate_0.onLaunchAnimationProgress(state, f10, f11);
            }

            @Override // com.android.systemui.animation.LaunchAnimator.Controller
            public void onLaunchAnimationStart(boolean z2) {
                this.$controller.onLaunchAnimationStart(z2);
                disableDialogDismiss();
                this.$animatedDialog.prepareForStackDismiss();
                this.$dialog.getWindow().clearFlags(2);
            }

            @Override // com.android.systemui.animation.LaunchAnimator.Controller
            public void setLaunchContainer(ViewGroup viewGroup) {
                k.m(viewGroup, "<set-?>");
                this.$$delegate_0.setLaunchContainer(viewGroup);
            }
        };
    }
}

package com.android.systemui.animation;

import android.view.View;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public interface Expandable {
    public static final Companion Companion = Companion.$$INSTANCE;

    public static final class Companion {
        static final /* synthetic */ Companion $$INSTANCE = new Companion();

        private Companion() {
        }

        public final Expandable fromView(final View view) {
            k.m(view, "view");
            return new Expandable() { // from class: com.android.systemui.animation.Expandable$Companion$fromView$1
                @Override // com.android.systemui.animation.Expandable
                public ActivityLaunchAnimator.Controller activityLaunchController(Integer num) {
                    return ActivityLaunchAnimator.Controller.Companion.fromView(view, num);
                }

                @Override // com.android.systemui.animation.Expandable
                public DialogLaunchAnimator.Controller dialogLaunchController(DialogCuj dialogCuj) {
                    return DialogLaunchAnimator.Controller.Companion.fromView(view, dialogCuj);
                }
            };
        }
    }

    static /* synthetic */ ActivityLaunchAnimator.Controller activityLaunchController$default(Expandable expandable, Integer num, int i6, Object obj) {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: activityLaunchController");
        }
        if ((i6 & 1) != 0) {
            num = null;
        }
        return expandable.activityLaunchController(num);
    }

    static /* synthetic */ DialogLaunchAnimator.Controller dialogLaunchController$default(Expandable expandable, DialogCuj dialogCuj, int i6, Object obj) {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: dialogLaunchController");
        }
        if ((i6 & 1) != 0) {
            dialogCuj = null;
        }
        return expandable.dialogLaunchController(dialogCuj);
    }

    static Expandable fromView(View view) {
        return Companion.fromView(view);
    }

    ActivityLaunchAnimator.Controller activityLaunchController(Integer num);

    DialogLaunchAnimator.Controller dialogLaunchController(DialogCuj dialogCuj);
}

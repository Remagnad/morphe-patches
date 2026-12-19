package com.android.systemui.unfold;

import com.android.systemui.unfold.util.CallbackController;

/* JADX INFO: loaded from: classes.dex */
public interface UnfoldTransitionProgressProvider extends CallbackController<TransitionProgressListener> {

    public interface TransitionProgressListener {
        default void onTransitionFinished() {
        }

        default void onTransitionFinishing() {
        }

        default void onTransitionProgress(float f10) {
        }

        default void onTransitionStarted() {
        }
    }

    void destroy();
}

package com.android.systemui.unfold.updates;

import com.android.systemui.unfold.util.CallbackController;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;

/* JADX INFO: loaded from: classes.dex */
public interface FoldStateProvider extends CallbackController<FoldUpdatesListener> {

    @Retention(RetentionPolicy.SOURCE)
    public @interface FoldUpdate {
    }

    public interface FoldUpdatesListener {
        default void onFoldUpdate(int i6) {
        }

        default void onHingeAngleUpdate(float f10) {
        }

        default void onUnfoldedScreenAvailable() {
        }
    }

    boolean isFinishedOpening();

    void start();

    void stop();
}

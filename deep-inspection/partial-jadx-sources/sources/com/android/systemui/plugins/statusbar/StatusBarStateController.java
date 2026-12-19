package com.android.systemui.plugins.statusbar;

import com.android.systemui.plugins.annotations.DependsOn;
import com.android.systemui.plugins.annotations.ProvidesInterface;

/* JADX INFO: loaded from: classes.dex */
@ProvidesInterface(version = 1)
@DependsOn(target = StateListener.class)
public interface StatusBarStateController {
    public static final int VERSION = 1;

    @ProvidesInterface(version = 1)
    public interface StateListener {
        public static final int VERSION = 1;

        default void onDozeAmountChanged(float f10, float f11) {
        }

        default void onDozingChanged(boolean z2) {
        }

        default void onDreamingChanged(boolean z2) {
        }

        default void onExpandedChanged(boolean z2) {
        }

        default void onFullscreenStateChanged(boolean z2) {
        }

        default void onPulsingChanged(boolean z2) {
        }

        default void onStateChanged(int i6) {
        }

        default void onStatePostChange() {
        }

        default void onStatePreChange(int i6, int i10) {
        }

        default void onUpcomingStateChanged(int i6) {
        }
    }

    void addCallback(StateListener stateListener);

    float getDozeAmount();

    int getState();

    boolean isDozing();

    boolean isDreaming();

    boolean isExpanded();

    boolean isPulsing();

    void removeCallback(StateListener stateListener);
}

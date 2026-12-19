package com.android.systemui.unfold.updates.screen;

import com.android.systemui.unfold.util.CallbackController;

/* JADX INFO: loaded from: classes.dex */
public interface ScreenStatusProvider extends CallbackController<ScreenListener> {

    public interface ScreenListener {
        void markScreenAsTurnedOn();

        void onScreenTurnedOn();

        void onScreenTurningOff();

        void onScreenTurningOn();
    }
}

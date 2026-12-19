package com.android.systemui.flags;

/* JADX INFO: loaded from: classes.dex */
public interface FlagListenable {

    public interface FlagEvent {
        String getFlagName();

        void requestNoRestart();
    }

    public interface Listener {
        void onFlagChanged(FlagEvent flagEvent);
    }

    void addListener(Flag<?> flag, Listener listener);

    void removeListener(Listener listener);
}

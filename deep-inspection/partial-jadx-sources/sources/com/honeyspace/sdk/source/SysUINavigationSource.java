package com.honeyspace.sdk.source;

import kotlinx.coroutines.flow.Flow;

/* JADX INFO: loaded from: classes.dex */
public interface SysUINavigationSource {

    public enum Mode {
        THREE_BUTTON,
        TWO_BUTTONS,
        NO_BUTTON,
        S_GESTURE
    }

    Flow<Mode> getNaviMode();
}

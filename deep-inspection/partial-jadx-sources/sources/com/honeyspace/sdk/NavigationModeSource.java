package com.honeyspace.sdk;

import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes.dex */
public interface NavigationModeSource {
    StateFlow<NaviMode> getMode();

    void updateNaviMode();
}

package com.samsung.android.rubin.sdk.module.inferenceengine.refreshing.event;

import java.util.List;
import uh.a;

/* JADX INFO: loaded from: classes2.dex */
public final class RefreshingEventModuleKt {
    private static final List<Class<? extends RefreshingEventModule>> refreshingEventModules = a.P(V16RefreshingEventModule.class, V24RefreshingEventModule.class);

    public static final List<Class<? extends RefreshingEventModule>> getRefreshingEventModules() {
        return refreshingEventModules;
    }
}

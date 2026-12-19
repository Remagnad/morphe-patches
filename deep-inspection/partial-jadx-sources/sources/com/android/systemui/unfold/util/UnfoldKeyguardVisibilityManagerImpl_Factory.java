package com.android.systemui.unfold.util;

import dagger.internal.Factory;

/* JADX INFO: loaded from: classes.dex */
public final class UnfoldKeyguardVisibilityManagerImpl_Factory implements Factory<UnfoldKeyguardVisibilityManagerImpl> {

    public static final class InstanceHolder {
        private static final UnfoldKeyguardVisibilityManagerImpl_Factory INSTANCE = new UnfoldKeyguardVisibilityManagerImpl_Factory();

        private InstanceHolder() {
        }
    }

    public static UnfoldKeyguardVisibilityManagerImpl_Factory create() {
        return InstanceHolder.INSTANCE;
    }

    public static UnfoldKeyguardVisibilityManagerImpl newInstance() {
        return new UnfoldKeyguardVisibilityManagerImpl();
    }

    @Override // javax.inject.Provider
    public UnfoldKeyguardVisibilityManagerImpl get() {
        return newInstance();
    }
}

package com.android.systemui.unfold.config;

import dagger.internal.Factory;

/* JADX INFO: loaded from: classes.dex */
public final class ResourceUnfoldTransitionConfig_Factory implements Factory<ResourceUnfoldTransitionConfig> {

    public static final class InstanceHolder {
        private static final ResourceUnfoldTransitionConfig_Factory INSTANCE = new ResourceUnfoldTransitionConfig_Factory();

        private InstanceHolder() {
        }
    }

    public static ResourceUnfoldTransitionConfig_Factory create() {
        return InstanceHolder.INSTANCE;
    }

    public static ResourceUnfoldTransitionConfig newInstance() {
        return new ResourceUnfoldTransitionConfig();
    }

    @Override // javax.inject.Provider
    public ResourceUnfoldTransitionConfig get() {
        return newInstance();
    }
}

package com.android.systemui.unfold;

import com.android.systemui.unfold.util.UnfoldKeyguardVisibilityManager;
import com.android.systemui.unfold.util.UnfoldKeyguardVisibilityManagerImpl;
import dagger.internal.Factory;
import dagger.internal.Preconditions;
import javax.inject.Provider;

/* JADX INFO: loaded from: classes.dex */
public final class UnfoldSharedModule_UnfoldKeyguardVisibilityManagerFactory implements Factory<UnfoldKeyguardVisibilityManager> {
    private final Provider<UnfoldKeyguardVisibilityManagerImpl> implProvider;
    private final UnfoldSharedModule module;

    public UnfoldSharedModule_UnfoldKeyguardVisibilityManagerFactory(UnfoldSharedModule unfoldSharedModule, Provider<UnfoldKeyguardVisibilityManagerImpl> provider) {
        this.module = unfoldSharedModule;
        this.implProvider = provider;
    }

    public static UnfoldSharedModule_UnfoldKeyguardVisibilityManagerFactory create(UnfoldSharedModule unfoldSharedModule, Provider<UnfoldKeyguardVisibilityManagerImpl> provider) {
        return new UnfoldSharedModule_UnfoldKeyguardVisibilityManagerFactory(unfoldSharedModule, provider);
    }

    public static UnfoldKeyguardVisibilityManager unfoldKeyguardVisibilityManager(UnfoldSharedModule unfoldSharedModule, UnfoldKeyguardVisibilityManagerImpl unfoldKeyguardVisibilityManagerImpl) {
        return (UnfoldKeyguardVisibilityManager) Preconditions.checkNotNullFromProvides(unfoldSharedModule.unfoldKeyguardVisibilityManager(unfoldKeyguardVisibilityManagerImpl));
    }

    @Override // javax.inject.Provider
    public UnfoldKeyguardVisibilityManager get() {
        return unfoldKeyguardVisibilityManager(this.module, this.implProvider.get());
    }
}

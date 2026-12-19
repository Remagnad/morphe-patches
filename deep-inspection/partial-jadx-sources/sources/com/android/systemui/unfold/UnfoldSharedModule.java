package com.android.systemui.unfold;

import com.android.systemui.unfold.updates.DeviceFoldStateProvider;
import com.android.systemui.unfold.updates.FoldStateProvider;
import com.android.systemui.unfold.util.UnfoldKeyguardVisibilityManager;
import com.android.systemui.unfold.util.UnfoldKeyguardVisibilityManagerImpl;
import com.android.systemui.unfold.util.UnfoldKeyguardVisibilityProvider;
import dagger.Module;
import dagger.Provides;
import gi.k;
import javax.inject.Singleton;

/* JADX INFO: loaded from: classes.dex */
@Module(includes = {UnfoldSharedInternalModule.class})
public final class UnfoldSharedModule {
    @Provides
    @Singleton
    public final FoldStateProvider provideFoldStateProvider(DeviceFoldStateProvider deviceFoldStateProvider) {
        k.m(deviceFoldStateProvider, "deviceFoldStateProvider");
        return deviceFoldStateProvider;
    }

    @Provides
    @Singleton
    public final UnfoldKeyguardVisibilityManager unfoldKeyguardVisibilityManager(UnfoldKeyguardVisibilityManagerImpl unfoldKeyguardVisibilityManagerImpl) {
        k.m(unfoldKeyguardVisibilityManagerImpl, "impl");
        return unfoldKeyguardVisibilityManagerImpl;
    }

    @Provides
    @Singleton
    public final UnfoldKeyguardVisibilityProvider unfoldKeyguardVisibilityProvider(UnfoldKeyguardVisibilityManagerImpl unfoldKeyguardVisibilityManagerImpl) {
        k.m(unfoldKeyguardVisibilityManagerImpl, "impl");
        return unfoldKeyguardVisibilityManagerImpl;
    }
}

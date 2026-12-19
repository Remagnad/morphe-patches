package com.honeyspace.gesture.recentsanimation;

import android.content.Context;
import com.honeyspace.common.boost.DvfsManager;
import com.honeyspace.common.utils.UserUnlockSource;
import com.honeyspace.gesture.datasource.PipSource;
import com.honeyspace.gesture.inputconsumer.InputConsumerProxy;
import com.honeyspace.gesture.usecase.TopTaskUseCase;
import com.honeyspace.gesture.utils.RoleComponentObserver;
import com.honeyspace.sdk.BackgroundUtils;
import com.honeyspace.transition.anim.WallpaperAnimator;
import dagger.internal.Factory;
import javax.inject.Provider;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class RecentsAnimationManager_Factory implements Factory<RecentsAnimationManager> {
    private final Provider<BackgroundUtils> backgroundUtilsProvider;
    private final Provider<Context> contextProvider;
    private final Provider<CoroutineDispatcher> defaultDispatcherProvider;
    private final Provider<DvfsManager> dvfsManagerProvider;
    private final Provider<InputConsumerProxy> inputConsumerProxyProvider;
    private final Provider<CoroutineDispatcher> mainDispatcherProvider;
    private final Provider<com.android.wm.shell.pip.d> pipProvider;
    private final Provider<PipSource> pipSourceProvider;
    private final Provider<RoleComponentObserver> roleComponentObserverProvider;
    private final Provider<CoroutineScope> scopeProvider;
    private final Provider<TopTaskUseCase> topTaskUseCaseProvider;
    private final Provider<CoroutineDispatcher> transitionDispatcherProvider;
    private final Provider<UserUnlockSource> userUnlockSourceProvider;
    private final Provider<WallpaperAnimator> wallpaperAnimatorProvider;

    public RecentsAnimationManager_Factory(Provider<CoroutineScope> provider, Provider<Context> provider2, Provider<CoroutineDispatcher> provider3, Provider<CoroutineDispatcher> provider4, Provider<CoroutineDispatcher> provider5, Provider<TopTaskUseCase> provider6, Provider<PipSource> provider7, Provider<DvfsManager> provider8, Provider<UserUnlockSource> provider9, Provider<WallpaperAnimator> provider10, Provider<InputConsumerProxy> provider11, Provider<BackgroundUtils> provider12, Provider<RoleComponentObserver> provider13, Provider<com.android.wm.shell.pip.d> provider14) {
        this.scopeProvider = provider;
        this.contextProvider = provider2;
        this.transitionDispatcherProvider = provider3;
        this.mainDispatcherProvider = provider4;
        this.defaultDispatcherProvider = provider5;
        this.topTaskUseCaseProvider = provider6;
        this.pipSourceProvider = provider7;
        this.dvfsManagerProvider = provider8;
        this.userUnlockSourceProvider = provider9;
        this.wallpaperAnimatorProvider = provider10;
        this.inputConsumerProxyProvider = provider11;
        this.backgroundUtilsProvider = provider12;
        this.roleComponentObserverProvider = provider13;
        this.pipProvider = provider14;
    }

    public static RecentsAnimationManager_Factory create(Provider<CoroutineScope> provider, Provider<Context> provider2, Provider<CoroutineDispatcher> provider3, Provider<CoroutineDispatcher> provider4, Provider<CoroutineDispatcher> provider5, Provider<TopTaskUseCase> provider6, Provider<PipSource> provider7, Provider<DvfsManager> provider8, Provider<UserUnlockSource> provider9, Provider<WallpaperAnimator> provider10, Provider<InputConsumerProxy> provider11, Provider<BackgroundUtils> provider12, Provider<RoleComponentObserver> provider13, Provider<com.android.wm.shell.pip.d> provider14) {
        return new RecentsAnimationManager_Factory(provider, provider2, provider3, provider4, provider5, provider6, provider7, provider8, provider9, provider10, provider11, provider12, provider13, provider14);
    }

    public static RecentsAnimationManager newInstance(CoroutineScope coroutineScope, Context context, CoroutineDispatcher coroutineDispatcher, CoroutineDispatcher coroutineDispatcher2, CoroutineDispatcher coroutineDispatcher3, TopTaskUseCase topTaskUseCase, PipSource pipSource, DvfsManager dvfsManager, UserUnlockSource userUnlockSource, WallpaperAnimator wallpaperAnimator, InputConsumerProxy inputConsumerProxy, BackgroundUtils backgroundUtils) {
        return new RecentsAnimationManager(coroutineScope, context, coroutineDispatcher, coroutineDispatcher2, coroutineDispatcher3, topTaskUseCase, pipSource, dvfsManager, userUnlockSource, wallpaperAnimator, inputConsumerProxy, backgroundUtils);
    }

    @Override // javax.inject.Provider
    public RecentsAnimationManager get() {
        RecentsAnimationManager recentsAnimationManagerNewInstance = newInstance(this.scopeProvider.get(), this.contextProvider.get(), this.transitionDispatcherProvider.get(), this.mainDispatcherProvider.get(), this.defaultDispatcherProvider.get(), this.topTaskUseCaseProvider.get(), this.pipSourceProvider.get(), this.dvfsManagerProvider.get(), this.userUnlockSourceProvider.get(), this.wallpaperAnimatorProvider.get(), this.inputConsumerProxyProvider.get(), this.backgroundUtilsProvider.get());
        RecentsAnimationManager_MembersInjector.injectRoleComponentObserverProvider(recentsAnimationManagerNewInstance, this.roleComponentObserverProvider);
        RecentsAnimationManager_MembersInjector.injectPip(recentsAnimationManagerNewInstance, this.pipProvider.get());
        return recentsAnimationManagerNewInstance;
    }
}

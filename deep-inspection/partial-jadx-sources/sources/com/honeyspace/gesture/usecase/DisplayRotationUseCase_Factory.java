package com.honeyspace.gesture.usecase;

import android.content.Context;
import com.honeyspace.common.utils.UserUnlockSource;
import com.honeyspace.gesture.repository.display.DisplayRepository;
import dagger.internal.Factory;
import javax.inject.Provider;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class DisplayRotationUseCase_Factory implements Factory<DisplayRotationUseCase> {
    private final Provider<Context> contextProvider;
    private final Provider<DisplayRepository> displayRepositoryProvider;
    private final Provider<CoroutineScope> scopeProvider;
    private final Provider<UserUnlockSource> userUnlockSourceProvider;

    public DisplayRotationUseCase_Factory(Provider<Context> provider, Provider<CoroutineScope> provider2, Provider<UserUnlockSource> provider3, Provider<DisplayRepository> provider4) {
        this.contextProvider = provider;
        this.scopeProvider = provider2;
        this.userUnlockSourceProvider = provider3;
        this.displayRepositoryProvider = provider4;
    }

    public static DisplayRotationUseCase_Factory create(Provider<Context> provider, Provider<CoroutineScope> provider2, Provider<UserUnlockSource> provider3, Provider<DisplayRepository> provider4) {
        return new DisplayRotationUseCase_Factory(provider, provider2, provider3, provider4);
    }

    public static DisplayRotationUseCase newInstance(Context context, CoroutineScope coroutineScope, UserUnlockSource userUnlockSource, DisplayRepository displayRepository) {
        return new DisplayRotationUseCase(context, coroutineScope, userUnlockSource, displayRepository);
    }

    @Override // javax.inject.Provider
    public DisplayRotationUseCase get() {
        return newInstance(this.contextProvider.get(), this.scopeProvider.get(), this.userUnlockSourceProvider.get(), this.displayRepositoryProvider.get());
    }
}

package com.honeyspace.gesture.usecase;

import com.honeyspace.gesture.repository.display.DisplayRepository;
import com.honeyspace.gesture.repository.navigation.NavigationRepository;
import com.honeyspace.gesture.repository.taskchanger.TaskChangerRepository;
import dagger.internal.Factory;
import javax.inject.Provider;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class DeviceStateUseCase_Factory implements Factory<DeviceStateUseCase> {
    private final Provider<DisplayRepository> displayRepositoryProvider;
    private final Provider<NavigationRepository> navigationRepositoryProvider;
    private final Provider<CoroutineScope> scopeProvider;
    private final Provider<TaskChangerRepository> taskChangerRepositoryProvider;

    public DeviceStateUseCase_Factory(Provider<CoroutineScope> provider, Provider<NavigationRepository> provider2, Provider<DisplayRepository> provider3, Provider<TaskChangerRepository> provider4) {
        this.scopeProvider = provider;
        this.navigationRepositoryProvider = provider2;
        this.displayRepositoryProvider = provider3;
        this.taskChangerRepositoryProvider = provider4;
    }

    public static DeviceStateUseCase_Factory create(Provider<CoroutineScope> provider, Provider<NavigationRepository> provider2, Provider<DisplayRepository> provider3, Provider<TaskChangerRepository> provider4) {
        return new DeviceStateUseCase_Factory(provider, provider2, provider3, provider4);
    }

    public static DeviceStateUseCase newInstance(CoroutineScope coroutineScope, NavigationRepository navigationRepository, DisplayRepository displayRepository, TaskChangerRepository taskChangerRepository) {
        return new DeviceStateUseCase(coroutineScope, navigationRepository, displayRepository, taskChangerRepository);
    }

    @Override // javax.inject.Provider
    public DeviceStateUseCase get() {
        return newInstance(this.scopeProvider.get(), this.navigationRepositoryProvider.get(), this.displayRepositoryProvider.get(), this.taskChangerRepositoryProvider.get());
    }
}

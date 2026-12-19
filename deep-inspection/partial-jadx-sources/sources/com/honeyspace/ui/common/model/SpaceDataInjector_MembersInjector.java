package com.honeyspace.ui.common.model;

import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneySpaceComponent;
import dagger.MembersInjector;
import javax.inject.Provider;

/* JADX INFO: loaded from: classes2.dex */
public final class SpaceDataInjector_MembersInjector implements MembersInjector<SpaceDataInjector> {
    private final Provider<HoneyGeneratedComponentManager<HoneySpaceComponent>> generatedComponentManagerProvider;

    public SpaceDataInjector_MembersInjector(Provider<HoneyGeneratedComponentManager<HoneySpaceComponent>> provider) {
        this.generatedComponentManagerProvider = provider;
    }

    public static MembersInjector<SpaceDataInjector> create(Provider<HoneyGeneratedComponentManager<HoneySpaceComponent>> provider) {
        return new SpaceDataInjector_MembersInjector(provider);
    }

    public static void injectGeneratedComponentManager(SpaceDataInjector spaceDataInjector, HoneyGeneratedComponentManager<HoneySpaceComponent> honeyGeneratedComponentManager) {
        spaceDataInjector.generatedComponentManager = honeyGeneratedComponentManager;
    }

    @Override // dagger.MembersInjector
    public void injectMembers(SpaceDataInjector spaceDataInjector) {
        injectGeneratedComponentManager(spaceDataInjector, this.generatedComponentManagerProvider.get());
    }
}

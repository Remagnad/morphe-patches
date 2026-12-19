package com.honeyspace.ui.common.entity;

import androidx.lifecycle.ViewModelProvider;
import dagger.Binds;
import dagger.Module;

/* JADX INFO: loaded from: classes2.dex */
@Module
public interface ViewModelFactoryModule {
    @Binds
    ViewModelProvider.Factory bindHoneyViewModelFactory(HoneyViewModelFactory honeyViewModelFactory);
}

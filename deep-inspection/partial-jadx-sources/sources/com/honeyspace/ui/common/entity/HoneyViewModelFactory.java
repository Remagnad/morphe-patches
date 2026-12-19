package com.honeyspace.ui.common.entity;

import android.support.v4.media.e;
import androidx.lifecycle.ViewModel;
import androidx.lifecycle.ViewModelProvider;
import com.honeyspace.common.di.HoneySpaceScoped;
import gi.k;
import java.util.Map;
import javax.inject.Inject;
import javax.inject.Provider;

/* JADX INFO: loaded from: classes2.dex */
@HoneySpaceScoped
public final class HoneyViewModelFactory implements ViewModelProvider.Factory {
    private final Map<String, Provider<ViewModel>> viewModelMap;

    @Inject
    public HoneyViewModelFactory(Map<String, Provider<ViewModel>> map) {
        k.m(map, "viewModelMap");
        this.viewModelMap = map;
    }

    @Override // androidx.lifecycle.ViewModelProvider.Factory
    public <T extends ViewModel> T create(Class<T> cls) {
        k.m(cls, "modelClass");
        Provider<ViewModel> provider = this.viewModelMap.get(cls.getName());
        if (provider == null) {
            throw new IllegalStateException(e.r("'", cls.getName(), "' is not found Cannot resolve ViewModel, You need to check HILT multi-binding.").toString());
        }
        ViewModel viewModel = provider.get();
        k.k(viewModel, "null cannot be cast to non-null type T of com.honeyspace.ui.common.entity.HoneyViewModelFactory.create");
        return (T) viewModel;
    }
}

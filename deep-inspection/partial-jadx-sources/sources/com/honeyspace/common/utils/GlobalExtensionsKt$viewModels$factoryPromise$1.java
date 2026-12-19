package com.honeyspace.common.utils;

import androidx.lifecycle.HasDefaultViewModelProviderFactory;
import androidx.lifecycle.ViewModelProvider;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes.dex */
public final class GlobalExtensionsKt$viewModels$factoryPromise$1 extends k implements um.a {

    /* JADX INFO: Incorrect field signature: TT; */
    final /* synthetic */ HasDefaultViewModelProviderFactory $this_viewModels;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Incorrect types in method signature: (TT;)V */
    public GlobalExtensionsKt$viewModels$factoryPromise$1(HasDefaultViewModelProviderFactory hasDefaultViewModelProviderFactory) {
        super(0);
        this.$this_viewModels = hasDefaultViewModelProviderFactory;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final ViewModelProvider.Factory mo181invoke() {
        ViewModelProvider.Factory defaultViewModelProviderFactory = this.$this_viewModels.getDefaultViewModelProviderFactory();
        gi.k.l(defaultViewModelProviderFactory, "defaultViewModelProviderFactory");
        return defaultViewModelProviderFactory;
    }
}

package com.honeyspace.ui.common.entity;

import androidx.lifecycle.ViewModelProvider;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class HoneyPotKt$spaceRetainedViewModels$factoryPromise$1 extends k implements a {
    final /* synthetic */ HoneyPot $this_spaceRetainedViewModels;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public HoneyPotKt$spaceRetainedViewModels$factoryPromise$1(HoneyPot honeyPot) {
        super(0);
        this.$this_spaceRetainedViewModels = honeyPot;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final ViewModelProvider.Factory mo181invoke() {
        return this.$this_spaceRetainedViewModels.getViewModelFactory();
    }
}

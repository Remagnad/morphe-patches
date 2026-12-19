package com.honeyspace.ui.common.entity;

import androidx.lifecycle.ViewModelStore;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class HoneyPotKt$screenRetainedViewModels$storePromise$1 extends k implements a {
    final /* synthetic */ HoneyPot $this_screenRetainedViewModels;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public HoneyPotKt$screenRetainedViewModels$storePromise$1(HoneyPot honeyPot) {
        super(0);
        this.$this_screenRetainedViewModels = honeyPot;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final ViewModelStore mo181invoke() {
        ViewModelStore viewModelStore;
        Object root = this.$this_screenRetainedViewModels.getRoot();
        HoneyUIComponent honeyUIComponent = root instanceof HoneyUIComponent ? (HoneyUIComponent) root : null;
        return (honeyUIComponent == null || (viewModelStore = honeyUIComponent.getViewModelStore()) == null) ? this.$this_screenRetainedViewModels.getSpaceViewModelStoreOwner().getViewModelStore() : viewModelStore;
    }
}

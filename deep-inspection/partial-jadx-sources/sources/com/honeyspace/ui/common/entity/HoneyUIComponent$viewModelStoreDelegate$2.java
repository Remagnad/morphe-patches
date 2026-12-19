package com.honeyspace.ui.common.entity;

import androidx.fragment.app.y;
import androidx.lifecycle.ViewModelStore;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class HoneyUIComponent$viewModelStoreDelegate$2 extends k implements a {
    final /* synthetic */ HoneyUIComponent this$0;

    public /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[ViewModelRetainPolicy.values().length];
            try {
                iArr[ViewModelRetainPolicy.HONEY_POT.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[ViewModelRetainPolicy.HONEY_SCREEN.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                iArr[ViewModelRetainPolicy.HONEY_POT_PARENT.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                iArr[ViewModelRetainPolicy.HONEY_SPACE.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            $EnumSwitchMapping$0 = iArr;
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public HoneyUIComponent$viewModelStoreDelegate$2(HoneyUIComponent honeyUIComponent) {
        super(0);
        this.this$0 = honeyUIComponent;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final ViewModelStore mo181invoke() {
        ViewModelStore viewModelStore;
        int i6 = WhenMappings.$EnumSwitchMapping$0[this.this$0.retainViewModel.ordinal()];
        if (i6 == 1) {
            return this.this$0.createViewModelStore();
        }
        if (i6 == 2) {
            viewModelStore = this.this$0.getHoneyScreen()._viewModelStore;
            if (viewModelStore == null) {
                return this.this$0.createViewModelStore();
            }
        } else {
            if (i6 != 3) {
                if (i6 == 4) {
                    return this.this$0.getSpaceViewModelStoreOwner().getViewModelStore();
                }
                throw new y();
            }
            HoneyUIComponent honeyUIComponent = this.this$0;
            if (honeyUIComponent.viewModelStoreParent == null) {
                return honeyUIComponent.createViewModelStore();
            }
            viewModelStore = honeyUIComponent.getViewModelStoreParent()._viewModelStore;
            if (viewModelStore == null) {
                return this.this$0.createViewModelStore();
            }
        }
        return viewModelStore;
    }
}

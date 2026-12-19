package com.honeyspace.ui.common.entity;

import androidx.lifecycle.HasDefaultViewModelProviderFactory;
import androidx.lifecycle.Lifecycle;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.LifecycleRegistry;
import androidx.lifecycle.ViewModelProvider;
import androidx.lifecycle.ViewModelStore;
import androidx.lifecycle.ViewModelStoreOwner;
import com.honeyspace.sdk.Honey;
import com.honeyspace.ui.common.trace.TraceUtils;
import javax.inject.Inject;
import kotlin.jvm.internal.k;
import mm.d;
import mm.n;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public abstract class HoneyUIComponent implements LifecycleOwner, HasDefaultViewModelProviderFactory, ViewModelStoreOwner {
    private ViewModelStore _viewModelStore;
    private LifecycleRegistry lifecycleRegistry;
    private final ViewModelRetainPolicy retainViewModel;

    @Inject
    public HoneyViewModelStoreOwner spaceViewModelStoreOwner;

    @Inject
    public ViewModelProvider.Factory viewModelFactory;
    private final d viewModelStoreDelegate$delegate;
    public HoneyUIComponent viewModelStoreParent;

    /* JADX INFO: renamed from: com.honeyspace.ui.common.entity.HoneyUIComponent$onDestroy$1, reason: invalid class name */
    public static final class AnonymousClass1 extends k implements a {
        public AnonymousClass1() {
            super(0);
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public final n mo181invoke() {
            ViewModelStore viewModelStore = HoneyUIComponent.this._viewModelStore;
            if (viewModelStore == null) {
                return null;
            }
            viewModelStore.clear();
            return n.f17980a;
        }
    }

    public HoneyUIComponent(ViewModelRetainPolicy viewModelRetainPolicy) {
        gi.k.m(viewModelRetainPolicy, "retainViewModel");
        this.retainViewModel = viewModelRetainPolicy;
        this.viewModelStoreDelegate$delegate = gi.k.G(new HoneyUIComponent$viewModelStoreDelegate$2(this));
        LifecycleRegistry lifecycleRegistry = new LifecycleRegistry(this);
        this.lifecycleRegistry = lifecycleRegistry;
        lifecycleRegistry.handleLifecycleEvent(Lifecycle.Event.ON_CREATE);
        this.lifecycleRegistry.handleLifecycleEvent(Lifecycle.Event.ON_RESUME);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final ViewModelStore createViewModelStore() {
        ViewModelStore viewModelStore = new ViewModelStore();
        this._viewModelStore = viewModelStore;
        return viewModelStore;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    public final HoneyUIComponent getHoneyScreen() {
        Object root = ((Honey) this).getRoot();
        gi.k.k(root, "null cannot be cast to non-null type com.honeyspace.ui.common.entity.HoneyUIComponent");
        return (HoneyUIComponent) root;
    }

    private final ViewModelStore getViewModelStoreDelegate() {
        return (ViewModelStore) this.viewModelStoreDelegate$delegate.getValue();
    }

    @Override // androidx.lifecycle.HasDefaultViewModelProviderFactory
    public ViewModelProvider.Factory getDefaultViewModelProviderFactory() {
        return getViewModelFactory();
    }

    public final HoneyViewModelStoreOwner getSpaceViewModelStoreOwner() {
        HoneyViewModelStoreOwner honeyViewModelStoreOwner = this.spaceViewModelStoreOwner;
        if (honeyViewModelStoreOwner != null) {
            return honeyViewModelStoreOwner;
        }
        gi.k.Z("spaceViewModelStoreOwner");
        throw null;
    }

    public final ViewModelProvider.Factory getViewModelFactory() {
        ViewModelProvider.Factory factory = this.viewModelFactory;
        if (factory != null) {
            return factory;
        }
        gi.k.Z("viewModelFactory");
        throw null;
    }

    @Override // androidx.lifecycle.ViewModelStoreOwner
    public ViewModelStore getViewModelStore() {
        return getViewModelStoreDelegate();
    }

    public final HoneyUIComponent getViewModelStoreParent() {
        HoneyUIComponent honeyUIComponent = this.viewModelStoreParent;
        if (honeyUIComponent != null) {
            return honeyUIComponent;
        }
        gi.k.Z("viewModelStoreParent");
        throw null;
    }

    public void onDestroy() {
        this.lifecycleRegistry.handleLifecycleEvent(Lifecycle.Event.ON_DESTROY);
        TraceUtils.INSTANCE.setTag("viewModelStore clear", new AnonymousClass1());
    }

    public final void setSpaceViewModelStoreOwner(HoneyViewModelStoreOwner honeyViewModelStoreOwner) {
        gi.k.m(honeyViewModelStoreOwner, "<set-?>");
        this.spaceViewModelStoreOwner = honeyViewModelStoreOwner;
    }

    public final void setViewModelFactory(ViewModelProvider.Factory factory) {
        gi.k.m(factory, "<set-?>");
        this.viewModelFactory = factory;
    }

    public final void setViewModelStoreParent(HoneyUIComponent honeyUIComponent) {
        gi.k.m(honeyUIComponent, "<set-?>");
        this.viewModelStoreParent = honeyUIComponent;
    }

    @Override // androidx.lifecycle.LifecycleOwner
    public LifecycleRegistry getLifecycle() {
        return this.lifecycleRegistry;
    }
}

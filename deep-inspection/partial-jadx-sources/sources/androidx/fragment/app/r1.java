package androidx.fragment.app;

import android.app.Application;
import android.content.Context;
import android.content.ContextWrapper;
import androidx.lifecycle.HasDefaultViewModelProviderFactory;
import androidx.lifecycle.Lifecycle;
import androidx.lifecycle.LifecycleRegistry;
import androidx.lifecycle.SavedStateHandleSupport;
import androidx.lifecycle.SavedStateViewModelFactory;
import androidx.lifecycle.ViewModelProvider;
import androidx.lifecycle.ViewModelStore;
import androidx.lifecycle.ViewModelStoreOwner;
import androidx.lifecycle.viewmodel.CreationExtras;
import androidx.lifecycle.viewmodel.MutableCreationExtras;

/* JADX INFO: loaded from: classes.dex */
public final class r1 implements HasDefaultViewModelProviderFactory, h3.f, ViewModelStoreOwner {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Fragment f2194e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ViewModelStore f2195h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public ViewModelProvider.Factory f2196i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public LifecycleRegistry f2197j = null;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public h3.e f2198k = null;

    public r1(Fragment fragment, ViewModelStore viewModelStore) {
        this.f2194e = fragment;
        this.f2195h = viewModelStore;
    }

    public final void a(Lifecycle.Event event) {
        this.f2197j.handleLifecycleEvent(event);
    }

    public final void b() {
        if (this.f2197j == null) {
            this.f2197j = new LifecycleRegistry(this);
            h3.e eVar = new h3.e(this);
            this.f2198k = eVar;
            eVar.a();
        }
    }

    @Override // androidx.lifecycle.HasDefaultViewModelProviderFactory
    public final CreationExtras getDefaultViewModelCreationExtras() {
        Application application;
        Fragment fragment = this.f2194e;
        Context applicationContext = fragment.requireContext().getApplicationContext();
        while (true) {
            if (!(applicationContext instanceof ContextWrapper)) {
                application = null;
                break;
            }
            if (applicationContext instanceof Application) {
                application = (Application) applicationContext;
                break;
            }
            applicationContext = ((ContextWrapper) applicationContext).getBaseContext();
        }
        MutableCreationExtras mutableCreationExtras = new MutableCreationExtras();
        if (application != null) {
            mutableCreationExtras.set(ViewModelProvider.AndroidViewModelFactory.APPLICATION_KEY, application);
        }
        mutableCreationExtras.set(SavedStateHandleSupport.SAVED_STATE_REGISTRY_OWNER_KEY, fragment);
        mutableCreationExtras.set(SavedStateHandleSupport.VIEW_MODEL_STORE_OWNER_KEY, this);
        if (fragment.getArguments() != null) {
            mutableCreationExtras.set(SavedStateHandleSupport.DEFAULT_ARGS_KEY, fragment.getArguments());
        }
        return mutableCreationExtras;
    }

    @Override // androidx.lifecycle.HasDefaultViewModelProviderFactory
    public final ViewModelProvider.Factory getDefaultViewModelProviderFactory() {
        Application application;
        Fragment fragment = this.f2194e;
        ViewModelProvider.Factory defaultViewModelProviderFactory = fragment.getDefaultViewModelProviderFactory();
        if (!defaultViewModelProviderFactory.equals(fragment.mDefaultFactory)) {
            this.f2196i = defaultViewModelProviderFactory;
            return defaultViewModelProviderFactory;
        }
        if (this.f2196i == null) {
            Context applicationContext = fragment.requireContext().getApplicationContext();
            while (true) {
                if (!(applicationContext instanceof ContextWrapper)) {
                    application = null;
                    break;
                }
                if (applicationContext instanceof Application) {
                    application = (Application) applicationContext;
                    break;
                }
                applicationContext = ((ContextWrapper) applicationContext).getBaseContext();
            }
            this.f2196i = new SavedStateViewModelFactory(application, fragment, fragment.getArguments());
        }
        return this.f2196i;
    }

    @Override // androidx.lifecycle.LifecycleOwner
    public final Lifecycle getLifecycle() {
        b();
        return this.f2197j;
    }

    @Override // h3.f
    public final h3.d getSavedStateRegistry() {
        b();
        return this.f2198k.f12649b;
    }

    @Override // androidx.lifecycle.ViewModelStoreOwner
    public final ViewModelStore getViewModelStore() {
        b();
        return this.f2195h;
    }
}

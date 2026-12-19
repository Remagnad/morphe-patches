package hl;

import androidx.lifecycle.ViewModelProvider;
import dagger.hilt.android.internal.lifecycle.DefaultViewModelFactories;
import dagger.hilt.android.internal.managers.ActivityComponentManager;
import dagger.hilt.internal.GeneratedComponentManager;
import dagger.hilt.internal.GeneratedComponentManagerHolder;
import f.r;

/* JADX INFO: loaded from: classes2.dex */
public abstract class i extends androidx.appcompat.app.a implements GeneratedComponentManagerHolder {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public volatile ActivityComponentManager f13944e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Object f13945h = new Object();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f13946i = false;

    public i() {
        addOnContextAvailableListener(new r(this, 20));
    }

    @Override // dagger.hilt.internal.GeneratedComponentManagerHolder
    public final GeneratedComponentManager componentManager() {
        if (this.f13944e == null) {
            synchronized (this.f13945h) {
                if (this.f13944e == null) {
                    this.f13944e = new ActivityComponentManager(this);
                }
            }
        }
        return this.f13944e;
    }

    @Override // dagger.hilt.internal.GeneratedComponentManager
    public final Object generatedComponent() {
        if (this.f13944e == null) {
            synchronized (this.f13945h) {
                if (this.f13944e == null) {
                    this.f13944e = new ActivityComponentManager(this);
                }
            }
        }
        return this.f13944e.generatedComponent();
    }

    @Override // androidx.activity.i, androidx.lifecycle.HasDefaultViewModelProviderFactory
    public final ViewModelProvider.Factory getDefaultViewModelProviderFactory() {
        return DefaultViewModelFactories.getActivityFactory(this, super.getDefaultViewModelProviderFactory());
    }
}

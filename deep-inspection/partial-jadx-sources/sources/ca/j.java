package ca;

import androidx.lifecycle.ViewModelProvider;
import dagger.hilt.android.internal.lifecycle.DefaultViewModelFactories;
import dagger.hilt.android.internal.managers.ActivityComponentManager;
import dagger.hilt.internal.GeneratedComponentManager;
import dagger.hilt.internal.GeneratedComponentManagerHolder;

/* JADX INFO: loaded from: classes.dex */
public abstract class j extends androidx.appcompat.app.a implements GeneratedComponentManagerHolder {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public volatile ActivityComponentManager f4319e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Object f4320h = new Object();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f4321i = false;

    public j() {
        addOnContextAvailableListener(new f.r(this, 13));
    }

    @Override // dagger.hilt.internal.GeneratedComponentManagerHolder
    public final GeneratedComponentManager componentManager() {
        if (this.f4319e == null) {
            synchronized (this.f4320h) {
                if (this.f4319e == null) {
                    this.f4319e = new ActivityComponentManager(this);
                }
            }
        }
        return this.f4319e;
    }

    @Override // dagger.hilt.internal.GeneratedComponentManager
    public final Object generatedComponent() {
        if (this.f4319e == null) {
            synchronized (this.f4320h) {
                if (this.f4319e == null) {
                    this.f4319e = new ActivityComponentManager(this);
                }
            }
        }
        return this.f4319e.generatedComponent();
    }

    @Override // androidx.activity.i, androidx.lifecycle.HasDefaultViewModelProviderFactory
    public final ViewModelProvider.Factory getDefaultViewModelProviderFactory() {
        return DefaultViewModelFactories.getActivityFactory(this, super.getDefaultViewModelProviderFactory());
    }
}
